package com.chimeragaming.pixelnavigator.games.breathoffireiii;

import java.nio.file.*;
import java.util.*;
import kotlin.Pair;

public final class Bof3NativeStateTest {
    private static int assertions;
    private static void check(boolean value,String message){assertions++;if(!value)throw new AssertionError(message);}
    private static int half(byte[] b,int at){return(b[at]&255)|((b[at+1]&255)<<8);}
    private static void put(byte[] b,int at,int value){b[at]=(byte)value;b[at+1]=(byte)(value>>8);}
    public static final class Client {
        final byte[] ram;int calls;
        Client(byte[] ram){this.ram=ram;}
        public Map<Long,byte[]> readBatch(List<Pair<Long,Integer>> requests,long timeout) {
            calls++;Map<Long,byte[]> result=new HashMap<>();
            for(Pair<Long,Integer> request:requests) {
                int at=request.getFirst().intValue(),size=request.getSecond();
                result.put(request.getFirst(),Arrays.copyOfRange(ram,at,at+size));
            }
            return result;
        }
    }
    public static void main(String[] args)throws Exception {
        Path root=Paths.get(args[0]);byte[] active=Files.readAllBytes(root.resolve("active-battle/0-ram.bin"));
        Client client=new Client(active);
        Object live=Bof3NativeBattle.read(client);
        check(live!=null,"Captured battle must open BattleDex");check(client.calls==2,"Battle reads must use two sequential batches");
        List<Bof3NativeBattle.Member> party=Bof3NativeBattle.snapshot.members;
        check(party.size()==3,"Captured party size");
        check("Ryu".equals(party.get(0).name)&&"Teepo".equals(party.get(1).name)&&"Rei".equals(party.get(2).name),"Original party identities");
        int total=0;
        for(int i=0;i<6;i++)if((active[0x1eb630+i*280]&1)!=0)total+=half(active,0x1eb6a4+i*280+18);
        check(Bof3NativeBattle.snapshot.totalExperience==total,"XP must include the entire formation");
        byte[] six=active.clone();System.arraycopy(active,0x1eb630,six,0x1eb630+5*280,280);
        put(six,0x1eb6a4+5*280+18,31);put(six,0x14632c,7);
        Object sixth=Bof3NativeBattle.read(new Client(six));
        List<?> enemies=(List<?>)sixth.getClass().getMethod("getEnemies").invoke(sixth);
        check(enemies.size()==4&&Bof3NativeBattle.snapshot.totalExperience==total+38,"Sixth formation slot and earned XP pool");
        six[0x1eb630+5*280]=0;Bof3NativeBattle.read(new Client(six));
        check(Bof3NativeBattle.snapshot.totalExperience==total+7,"Disabled stale enemy slots must not count");
        byte[] actors=Arrays.copyOfRange(active,0x145e90,0x145e90+960);
        check(Bof3NativeBattle.party(actors,1).size()==1,"Solo must ignore stale extra actors");
        for(int id:new int[]{1,5}) {
            byte[] join=actors.clone();int stats=320+116;Arrays.fill(join,stats,stats+5,(byte)0);
            byte[] name=(id==1?"Nina":"Momo").getBytes("US-ASCII");System.arraycopy(name,0,join,stats,name.length);
            join[stats+5]=(byte)id;join[stats+6]=12;
            List<Bof3NativeBattle.Member> joined=Bof3NativeBattle.party(join,2);
            check(joined.size()==2&&joined.get(1).name.equals(id==1?"Nina":"Momo")&&joined.get(1).level==12,"Joined character name and level");
        }
        byte[] duplicate=actors.clone();System.arraycopy(actors,116,duplicate,320+116,7);
        check(Bof3NativeBattle.party(duplicate,2).size()==1,"Duplicate actor IDs must never make duplicate Ryu sprites");
        check(Bof3NativeBattle.experienceEach(11,3)==4&&Bof3NativeBattle.experienceEach(12,3)==4,"Native reward division rounds up");
        check(Bof3NativeBattle.experienceEach(12,1)==12&&Bof3NativeBattle.experienceEach(12,0)==0,"Solo and no eligible recipients");
        put(actors,320+0x80,0x4000);put(actors,640+0x128,0x400);
        Bof3NativeBattle.Snapshot eligible=new Bof3NativeBattle.Snapshot(actors,new byte[1120],Bof3NativeBattle.party(actors,3),8,Collections.emptyList());
        check(eligible.recipients==1,"KO and fled actors must be excluded from XP division");
        byte[] escaped=Files.readAllBytes(root.resolve("escaped/0-ram.bin"));
        check(half(escaped,0x1eb6a4+32)>0,"Post-flee fixture retains stale living enemies");
        Client field=new Client(escaped);check(Bof3NativeBattle.read(field)==null,"Flee must close BattleDex despite retained enemy HP");
        check(Bof3NativeBattle.snapshot==null&&field.calls==1,"Clear battle cache without extra reads in the field");
        check(Bof3FieldState.frame!=null&&Bof3FieldState.frame.area==8,"Restore current field area");
        byte[] rotated=Files.readAllBytes(root.resolve("camera-after.bin"));
        check(half(rotated,0x143b90)==6,"Captured R1 state must use native camera mode 6");
        check(Bof3NativeBattle.read(new Client(rotated))==null&&Bof3FieldState.frame!=null&&Bof3FieldState.frame.area==8,"R1 camera mode must retain the field and keep BattleDex closed");
        check(Arrays.equals(Bof3FieldState.frame.camera,Arrays.copyOfRange(rotated,0x1492e8,0x1492e8+18)),"Native R1 camera matrix must be sampled without resetting to the default view");
        check(Bof3FieldState.frame.clock==java.nio.ByteBuffer.wrap(rotated,0x143e6c,4).order(java.nio.ByteOrder.LITTLE_ENDIAN).getInt(),"Camera mode must retain the sampled palette clock");
        byte[] dialog=Files.readAllBytes(root.resolve("hidden-item-ram.bin"));
        check(Bof3NativeBattle.read(new Client(dialog))==null&&Bof3FieldState.frame.area==7,"Item/quest dialogue must retain field view");
        byte[] state=Arrays.copyOfRange(dialog,0x144fc4,0x144fc4+Bof3Items.STATE_SIZE);
        check(Bof3Items.claimed(515,state),"Captured Antidote furniture reward must be claimed");
        check(!Bof3Items.claimed(513,state)&&!Bof3Items.claimed(514,state),"Other furniture rewards must stay unclaimed");
        check(!Bof3Items.claimed(-1,state),"Repeatable items have no claimed bit");
        int gene=(0x145548-0x144fc4)*8+10;state[gene/8]|=1<<(gene&7);
        check(Bof3Items.claimed(gene,state),"Thorn collection must use gene ownership, not treasure bits");
        check(Bof3Guide.label(40).equals("SUGGESTED LEVEL 10-13"),"Tower suggested level");
        check(Bof3Guide.arena(16)==20&&Bof3Guide.arena(33)==29&&Bof3Guide.arena(152)==125,"Native overworld arena mapping");
        System.out.println("BOF3 captured-state checks passed: "+assertions);
    }
}
