import com.chimeragaming.pixelnavigator.games.castlevaniacotm.CotmEntities;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public final class CotmEntitiesReplay {
    private static void check(boolean value, String message) { if (!value) throw new AssertionError(message); }
    private static void write(byte[] bytes, int at, int value) {
        for (int i = 0; i < 4; i++) bytes[at + i] = (byte)(value >>> (i * 8));
    }
    public static void main(String[] args) throws Exception {
        CotmReplay.Memory memory = new CotmReplay.Memory(args[0]);
        Map<Integer, Integer> types = new HashMap<>(); types.put(0xde, 20); types.put(0x14f, 40);
        Map<Long, byte[]> snapshot = CotmEntities.snapshot(memory);
        check(snapshot != null, "Complete batched snapshot");
        check(memory.batches == 1, "All entity memory is batched once");
        List<CotmEntities.Entity> actors = CotmEntities.parse(snapshot, types);
        int axes=0, pillars=0, items=0, candles=0;
        boolean damaged=false;
        for (CotmEntities.Entity actor : actors) {
            if (actor.id == 20) { axes++; check(actor.hp == 55 || actor.hp == 23, "Real Axe Armor HP");
                if (actor.hp == 23) { damaged=true; check(Math.abs(actor.x-794.8125f)<.01, "World coordinates use fixed point"); }
            } else if (actor.id == 40) { pillars++; check(actor.hp == 10, "Real pillar HP"); }
            else if (actor.candle) { candles++; check(actor.x==880 && actor.y==63, "Candle uses its distinct record layout"); }
            else if (actor.type == 0x1e4) { items++; check(actor.x==48 && actor.y==111, "Max up coordinates"); }
            check(actor.placement >= 0x08000000L && actor.placement < 0x08800000L, "Placement identity points into ROM");
        }
        System.out.println("Actors: axes="+axes+" pillars="+pillars+" items="+items+" candles="+candles); check(axes==5 && pillars==3 && items==1 && candles==1 && damaged, "Captured enemies, candle and max up must all appear");
        byte[] pool=snapshot.get(0x02000000L);
        byte[] graphics=snapshot.get(0x03000000L);
        write(graphics,0xd6c+2,0x30);
        boolean flipped=false;
        for (CotmEntities.Entity actor : CotmEntities.parse(snapshot,types))
            if (actor.hp==23) flipped=actor.flipX && actor.flipY;
        check(flipped,"Native IWRAM graphics flags control both directions");
        write(graphics,0xc90+2,0x10);
        check(CotmEntities.playerFacing(snapshot,false),"Stationary Nathan reads native facing");
        write(graphics,0xc90+2,0);
        check(!CotmEntities.playerFacing(snapshot,true),"Stationary Nathan can turn right without moving");
        byte[] references=snapshot.get(0x02020bd8L);
        write(references,0,2); write(references,4,0x080d2094);
        check(!CotmEntities.consumed(snapshot).contains(0x080d2094L),"Camera unload retains distant spawn");
        write(references,0,6);
        check(CotmEntities.consumed(snapshot).contains(0x080d2094L),"Consumed placement stays hidden");
        write(pool,0x2c4+0x18,0);
        boolean death=false;
        for (CotmEntities.Entity actor : CotmEntities.parse(snapshot,types)) if (actor.id==20 && actor.hp==0) death=true;
        check(death,"Death state must reach overlay suppression");
        write(pool,0x50dc+0x3c,0x0203fff0);
        check(CotmEntities.parse(snapshot,types).size()==9,"Out-of-heap record must not masquerade as an enemy");
        // Exercise a native boss record in the same allocation path as regular actors.
        write(pool,0x50dc,0x174); write(pool,0x50dc+0x3c,0x020002c4);
        write(pool,0x2c4+0x1c,68); write(pool,0x2c4+0x18,412); types.put(0x174,68);
        boolean boss=false;
        for (CotmEntities.Entity actor : CotmEntities.parse(snapshot,types)) if (actor.id==68 && actor.hp==412) boss=true;
        check(boss,"Boss HP uses its live gameplay record");
        write(pool,0x50dc,0x1e3);
        boolean orb=false;
        for (CotmEntities.Entity actor : CotmEntities.parse(snapshot,types)) if (actor.type==0x1e3 && !actor.enemy) orb=true;
        check(orb,"Boss recovery orb is a pickup");
        write(pool,0x50dc,0x1e9);
        check(CotmEntities.parse(snapshot,types).size()==9,"Dialogue controllers are not items");
        byte[] globals=snapshot.get(0x02025368L);
        int flag=0xb3, at=12+flag/8;
        boolean before=CotmEntities.event(globals,flag);
        globals[at]^=1<<(flag&7);
        check(CotmEntities.event(globals,flag)!=before,"Boss flag uses native saved-event bit order");
        check(!CotmEntities.event(globals,-1),"Unset flag has no event");
        memory.disconnected=true;
        check(CotmEntities.snapshot(memory)==null,"Incomplete memory hides stale actors");
        System.out.println("PASS: captured actor identities, HP and damage, native pickup/candle positions, deaths, bad pointers, boss flags and one-batch reads");
    }
}
