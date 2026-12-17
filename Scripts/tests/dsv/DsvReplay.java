import com.chimeragaming.pixelnavigator.games.castlevaniadsv.DsvCoordinates;
import com.chimeragaming.pixelnavigator.games.castlevaniadsv.DsvEntities;
import com.chimeragaming.pixelnavigator.games.castlevaniadsv.DsvObjects;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import kotlin.Pair;

public final class DsvReplay {
    public static final class Memory {
        final byte[] ram, rom, iwram = new byte[32768];
        boolean disconnected, shortRead;
        int batches;
        Memory(String root, boolean harmony) throws Exception {
            ram = Files.readAllBytes(Paths.get(root, harmony ? "harmony-active.bin" : "aria-active.bin"));
            rom = Files.readAllBytes(Paths.get(root, "mega", harmony
                    ? "Castlevania - Harmony of Dissonance.gba" : "Castlevania - Aria of Sorrow.gba"));
        }
        public Map<Long, byte[]> readBatch(List<Pair<Long, Integer>> requests, long timeout) {
            check(requests.size() == 8, "One batch must contain all coordinate, character and pickup reads");
            batches++;
            Map<Long, byte[]> result = new HashMap<>();
            for (Pair<Long, Integer> pair : requests) {
                if (disconnected) continue;
                boolean header = pair.first >= 0x08000000L;
                boolean internal = pair.first >= 0x03000000L && !header;
                int offset = (int)(pair.first - (header ? 0x08000000L : internal ? 0x03000000L : 0x02000000L));
                result.put(pair.first, Arrays.copyOfRange(header ? rom : internal ? iwram : ram, offset,
                        offset + pair.second - (shortRead ? 1 : 0)));
            }
            return result;
        }
        void i32(int at, int value) { for (int i = 0; i < 4; i++) ram[at + i] = (byte)(value >>> (8 * i)); }
        void fixed(int at, float value) { i32(at, Math.round(value * 65536f)); }
        void s16(int at, int value) { ram[at] = (byte)value; ram[at + 1] = (byte)(value >>> 8); }
    }
    static void check(boolean condition, String message) { if (!condition) throw new AssertionError(message); }
    static void near(float value, float expected) { check(Math.abs(value - expected) < 0.01f, value + " != " + expected); }
    public static void main(String[] args) throws Exception {
        for (boolean harmony : new boolean[]{false, true}) {
            Memory memory = new Memory(args[0], harmony);
            int mode = harmony ? 0x0c : 0x10, room = harmony ? 0x68 : 0x88;
            int player = harmony ? 0x460 : 0x524, camera = harmony ? 0xa446 : 0xa09a;
            DsvCoordinates.Frame original = DsvCoordinates.frame(memory, harmony);
            check(original != null, "Captured gameplay must register");
            check(memory.batches == 1, "Gameplay must use one batch");
            memory.ram[player + 24] = (byte)0xc0;
            DsvCoordinates.Frame facing = DsvCoordinates.frame(memory, harmony);
            check(facing.flipX && facing.flipY, "Both native facing flags must survive while stationary");
            memory.ram[player + 24] = 0;
            facing = DsvCoordinates.frame(memory, harmony);
            check(!facing.flipX && !facing.flipY, "Native facing must reset without moving");
            check(original.room == (harmony ? 0x0849d758L : 0x0851a624L), "Active room must match capture");
            near(original.x, harmony ? 42.534714f : 17.013062f);
            near(original.y, harmony ? 123.5f : 159f);
            int flags = harmony ? 0x330 : 0x360;
            memory.ram[flags + 2] = (byte)0x81;
            DsvCoordinates.Frame items = DsvCoordinates.frame(memory, harmony);
            check(items.collected(16) && items.collected(23), "Collection flags must use the correct bit order");
            check(!items.collected(17) && !items.collected(-1) && !items.collected(65535), "Uncollected and respawning items must remain");
            if (!harmony) {
                memory.ram[0xa1] = 0x11;
                check(DsvCoordinates.frame(memory, false).hardMode, "Hard mode pickups must match game mode");
                memory.ram[0x13266] = 1;
                check(DsvCoordinates.frame(memory, false).julius, "Julius mode must not show Soma-only items");
            } else {
                for (int character = 0; character <= 2; character++) {
                    memory.i32(0x184f8, character);
                    DsvCoordinates.Frame selected = DsvCoordinates.frame(memory, true);
                    check(selected != null && selected.character == character && !selected.julius,
                            "Harmony must track Juste, Simon and Maxim independently from Aria's Julius mode");
                }
                memory.i32(0x184f8, 3);
                check(DsvCoordinates.frame(memory, true) == null, "Invalid Harmony character must wait");
                memory.i32(0x184f8, 0x100);
                check(DsvCoordinates.frame(memory, true) == null, "Harmony character must use the complete native word");
                memory.i32(0x184f8, 0);
                memory.ram[0x314 + 5] = 2;
                check(DsvCoordinates.frame(memory, true).event(41), "Native gate flags must be read independently from item flags");
                check(!DsvCoordinates.frame(memory, true).event(42), "Other gate states must remain unchanged");
            }
            if (!harmony) {
                memory.i32(0x3cc, 0x0850ef9c);
                check(DsvCoordinates.frame(memory, false).room == original.room, "Pending room must not replace active room");
                for (int menu : new int[]{3, 6, 9}) {
                    memory.ram[0x64] = (byte)menu;
                    check(DsvCoordinates.frame(memory, false) == null, "Aria transitions, pause and shop must hide live tracking");
                }
                memory.ram[0x64] = 1;
                check(DsvCoordinates.frame(memory, false) != null, "Returning to Aria gameplay must resume tracking");
                memory.ram[0x37f] = 8;
                check(DsvCoordinates.frame(memory, false).bossDefeated(11), "Creaking Skull's native defeat flag must suppress its spawn marker");
                check(!DsvCoordinates.frame(memory, false).bossDefeated(10), "An undefeated boss must remain visible");
            }
            memory.fixed(player, 100); memory.fixed(player + 4, 120);
            memory.s16(camera, 768); memory.s16(camera + 4, 256);
            DsvCoordinates.Frame before = DsvCoordinates.frame(memory, harmony);
            near(before.x, 868); near(before.y, 376);
            memory.fixed(player, 68); memory.fixed(player + 4, 104);
            memory.s16(camera, 800); memory.s16(camera + 4, 272);
            DsvCoordinates.Frame after = DsvCoordinates.frame(memory, harmony);
            near(after.x, before.x); near(after.y, before.y);
            memory.i32(room, 0x084a0000);
            check(DsvCoordinates.frame(memory, harmony).room == 0x084a0000L, "Room changes must update immediately");
            memory.i32(room, 0x084a0001);
            check(DsvCoordinates.frame(memory, harmony) == null, "Unaligned room pointer must wait");
            memory.i32(room, 0x02000000);
            check(DsvCoordinates.frame(memory, harmony) == null, "RAM is not a room descriptor");
            memory.i32(room, (int)original.room);
            memory.ram[mode] = 1;
            check(DsvCoordinates.frame(memory, harmony) == null, "Title screen must hide position");
            memory.ram[mode] = (byte)(harmony ? 3 : 4); memory.ram[mode + 1] = 1;
            check(DsvCoordinates.frame(memory, harmony) == null, "Menus must hide position");
            memory.ram[mode + 1] = 0;
            check(DsvCoordinates.frame(memory, !harmony) == null, "Wrong game must not register");
            memory.rom[0xbc] = 1;
            check(DsvCoordinates.frame(memory, harmony) == null, "Unsupported ROM revision must wait");
            memory.rom[0xbc] = 0; memory.shortRead = true;
            check(DsvCoordinates.frame(memory, harmony) == null, "Partial reads must wait");
            memory.shortRead = false; memory.disconnected = true;
            check(DsvCoordinates.frame(memory, harmony) == null, "Disconnect must hide position");
            System.out.println((harmony ? "Harmony" : "Aria") + ": captured room, camera scrolling, transitions, menus, ROM validation and disconnect passed");
        }
        Map<Integer,Long> enemies = new HashMap<>();
        enemies.put(2,0x080c34f9L);
        byte[] entities = new byte[0x84 * 4];
        write(entities,0,0x080c34f9); write(entities,4,0x08010601); entities[0x36] = 2;
        write(entities,0x40,32 * 65536); write(entities,0x44,48 * 65536);
        write(entities,0x84,0x08043dd1); entities[0x84 + 0x36] = 1; entities[0x84 + 0x32] = 3;
        write(entities,0x84 * 2,0x08045ee1);
        entities[0x84 * 2 + 0x37] = 7;
        write(entities,0x84 * 3,0x080c34f9); entities[0x84 * 3 + 0x36] = 5;
        List<DsvEntities.Entity> actors = DsvEntities.parse(entities,false,256,128,enemies);
        check(actors.size() == 3, "Only verified enemies, pickups and candles must register");
        near(actors.get(0).x,288); near(actors.get(0).y,176);
        check(actors.get(0).enemy && actors.get(1).index == 3 && actors.get(2).candle, "Actor types must remain separate");
        check(actors.get(2).uniqueId == 7, "Aria candles must retain their ROM placement identity when off screen");
        entities[0x3e] = 2; write(entities,0x84,0);
        check(DsvEntities.parse(entities,false,256,128,enemies).size() == 1, "Defeated enemies and picked-up drops must disappear");
        entities[0x84 * 2 + 0x59] = 8;
        check(DsvEntities.parse(entities,false,256,128,enemies).isEmpty(), "Deleted Aria actors must disappear before their slots are cleared");
        byte[] aria = Files.readAllBytes(Paths.get(args[0], "aria-next.bin"));
        byte[] ariaSlots = Arrays.copyOfRange(aria, 0x4e4 + 0x1b * 0x84, 0x4e4 + 0xe0 * 0x84);
        List<DsvEntities.Entity> ariaCandles = DsvEntities.parse(ariaSlots, false, 0, 48, enemies);
        check(ariaCandles.stream().anyMatch(e -> e.candle && e.uniqueId == 4), "Captured Aria candle must match placement 4 in Castle Corridor");
        enemies.put(0x21,0x08095321L);
        byte[] bossRam = Files.readAllBytes(Paths.get(args[0], "aria-boss-current.bin"));
        byte[] bossSlots = Arrays.copyOfRange(bossRam, 0x4e4 + 0x1b * 0x84, 0x4e4 + 0xe0 * 0x84);
        List<DsvEntities.Entity> bosses = DsvEntities.parse(bossSlots,false,0,0,enemies);
        check(bosses.stream().filter(e -> e.enemy && e.subtype == 0x21).count() == 1,
                "The hidden skeletal boss controller must produce one marker, not one per body part");
        DsvEntities.Entity skull = bosses.stream().filter(e -> e.enemy && e.subtype == 0x21).findFirst().get();
        check(skull.hp == 240 && !skull.dead, "Captured Creaking Skull must expose its actual remaining HP");
        int skullAt = 3 * 0x84;
        bossSlots[skullAt + 0x34] = 120;
        check(DsvEntities.parse(bossSlots,false,0,0,enemies).stream().anyMatch(e -> e.subtype == 0x21 && e.hp == 120),
                "Boss damage must update HP immediately");
        bossSlots[skullAt + 0x3e] = 2;
        check(DsvEntities.parse(bossSlots,false,0,0,enemies).stream().anyMatch(e -> e.subtype == 0x21 && e.dead),
                "Defeated placed bosses must supply their removal identity");
        byte[] soul = new byte[0x84]; write(soul,0,0x080446d5); soul[0x36] = 6;
        check(DsvEntities.parse(soul,false,0,0,enemies).get(0).index == 1,
                "Dropped souls must use one-based catalog names rather than the native zero-based index");
        soul[0x59] = 8;
        check(DsvEntities.parse(soul,false,0,0,enemies).isEmpty(), "Collected soul drops must disappear");
        byte[] orb = new byte[0x84]; write(orb,0,0x080d61f5); write(orb,0x40,256 * 65536); write(orb,0x44,112 * 65536);
        DsvEntities.Entity reward = DsvEntities.parse(orb,false,0,0,enemies).get(0);
        check(!reward.enemy && reward.subtype == 0xfe, "The Creaking Skull recovery orb must register independently from souls and body parts");
        near(reward.x,256); near(reward.y,112);
        orb[0x58] = (byte)0xc0;
        reward = DsvEntities.parse(orb,false,0,0,enemies).get(0);
        check(reward.flipX && reward.flipY, "Aria actor facing must use both native sprite flags");
        orb[0x59] = 8;
        check(DsvEntities.parse(orb,false,0,0,enemies).isEmpty(), "Absorbed boss recovery orbs must disappear");
        byte[] matrix = {(byte)0xb5,0,0x4b,(byte)0xff,(byte)0xb5,0,(byte)0xb5,0,
                (byte)0xff,0x21,0,0,0x7d,0x5f,(byte)0xff,(byte)0xff};
        float[] fallen = DsvCoordinates.affineTransform(matrix,339,0);
        near(fallen[2],428.463f); near(fallen[5],137.553f);
        byte[] upright = new byte[16]; upright[1] = 1; upright[7] = 1;
        write(upright,8,-104448); write(upright,12,-16384);
        float[] initial = DsvCoordinates.affineTransform(upright,0,0);
        near(initial[0],1); near(initial[4],1); near(initial[2],408); near(initial[5],64);
        check(DsvCoordinates.affineTransform(new byte[16],0,0) == null, "Invalid transform must not draw a platform");
        byte[] platform = new byte[0x80 * 2];
        write(platform,0,0x08021d45); write(platform,4,0x08010601);
        platform[0x3e] = 0x1e; platform[0x67] = 2;
        write(platform,0x48,89 * 65536); write(platform,0x4c,112 * 65536);
        write(platform,0x80,0x08018f1d); platform[0x80 + 0x3f] = 5;
        List<DsvEntities.Entity> states = DsvEntities.parse(platform,true,339,0,enemies);
        check(states.size() == 2 && states.get(0).platform && states.get(0).drawing,
                "Intact platform must retain its native sprite");
        near(states.get(0).x,428); check(states.get(0).spriteFrame == 2, "Native sprite frame must be retained");
        check(states.get(1).uniqueId == 5, "Candle identity must not depend on camera position");
        write(platform,4,0); platform[10] = 0x63;
        states = DsvEntities.parse(platform,true,500,0,enemies);
        check(states.get(0).platform && !states.get(0).drawing && states.get(0).state == 0x63,
                "Restored fallen platform must use its affine layer without an upright sprite");
        check(states.get(1).uniqueId == 5, "Scrolling must keep the same stationary candle identity");
        byte[] bridge = Files.readAllBytes(Paths.get(args[0], "harmony-gate.bin"));
        byte[] bridgeSlots = Arrays.copyOfRange(bridge, 0x418 + 0x14 * 0x80, 0x418 + 0xf0 * 0x80);
        List<DsvEntities.Entity> drawbridges = DsvEntities.parse(bridgeSlots, true,1296,0,enemies);
        check(drawbridges.stream().anyMatch(e -> e.platform && e.subtype == 0x27 && e.state == 2),
                "Captured drawbridge must register as an affine object");
        float[] closedBridge = DsvObjects.unloadedAffine(0x27,true);
        byte[] bridgeInternal = Files.readAllBytes(Paths.get(args[0], "harmony-gate-iwram.bin"));
        float[] nativeBridge = DsvCoordinates.affineTransform(Arrays.copyOfRange(bridgeInternal,0x2b38,0x2b48),1296,0);
        for (int i = 0; i < 9; i++) near(closedBridge[i],nativeBridge[i]);
        near(closedBridge[0],0); near(closedBridge[1],-1);
        near(closedBridge[2] + 192*closedBridge[0] + 128*closedBridge[1],1440);
        near(closedBridge[5] + 192*closedBridge[3] + 128*closedBridge[4],144);
        float[] loweredBridge = DsvObjects.unloadedAffine(0x27,false);
        near(loweredBridge[0],1); near(loweredBridge[1],0);
        near(loweredBridge[2] + 192,1440); near(loweredBridge[5] + 128,144);
        byte[] gates = new byte[0x80];
        write(gates,0,0x0801d6cd); gates[0x3e] = 0x0d; gates[0x3f] = 4;
        write(gates,4,0x0801cf8d); write(gates,0x48,100 * 65536); write(gates,0x4c,80 * 65536);
        write(gates,0x14,24);
        DsvEntities.Entity gate = DsvEntities.parse(gates,true,0,0,enemies).get(0);
        gates[0x60] = (byte)0xc0;
        gate = DsvEntities.parse(gates,true,0,0,enemies).get(0);
        check(gate.flipX && gate.flipY, "Harmony actor facing must use both native sprite flags");
        check(gate.gate && !gate.enemy && !gate.platform, "Gates must not be classified as enemies or ramps");
        DsvObjects.Pose rising = DsvObjects.gate(0x0d,0,100,80,true,gate,0,0);
        near(rising.y,56); check(rising.clipped, "Half-open stone gate must use its native movement and clipping");
        check(DsvObjects.gate(0x14,6,100,80,true,null,0,0) == null, "Opened iron gates must disappear even when unloaded");
        near(DsvObjects.gate(0x0a,0,100,80,true,null,0,0).y,-16);
        near(DsvObjects.gate(0x0a,0,100,80,false,null,0,0).y,80);
        near(DsvObjects.gate(0x0d,0,100,80,false,gate,800,0).y,80);
        check(DsvObjects.gate(0x0d,0,100,80,true,gate,800,0) == null,
                "Stale off-screen gate actors must not override persistent open state");
        System.out.println("Live entities and captured platform rotation passed");
    }
    static void write(byte[] data, int at, int value) { for (int i = 0; i < 4; i++) data[at + i] = (byte)(value >>> (8 * i)); }
}
