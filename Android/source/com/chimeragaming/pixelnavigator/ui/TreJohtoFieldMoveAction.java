package com.chimeragaming.pixelnavigator.ui;

import com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient;
import android.os.SystemClock;

/** Selects a learned field move through the cartridge's own guarded Party menu. */
public final class TreJohtoFieldMoveAction {
    private static final long COUNT=0x0202516dL,PARTY=0x02025170L;
    private TreJohtoFieldMoveAction() {}

    private static final class Screen {
        final TreJohtoNativeMenuDetector.Kind kind;
        final int[] pixels;
        Screen(TreJohtoNativeMenuDetector.Kind kind,int[] pixels){this.kind=kind;this.pixels=pixels;}
    }

    private static long word(byte[] bytes,int at){
        return (bytes[at]&255L)|((bytes[at+1]&255L)<<8)|((bytes[at+2]&255L)<<16)|((bytes[at+3]&255L)<<24);
    }
    private static int half(byte[] bytes,int at){return (bytes[at]&255)|((bytes[at+1]&255)<<8);}
    private static void verifyMember(RetroArchMemoryClient client,PokemonRamReader.Mon mon,int moveId)throws Exception{
        if(mon==null||!mon.identityAvailable||mon.egg||mon.slot<0||mon.slot>=6||
                TreJohtoFieldMoves.moveId(mon,fieldLabel(mon,moveId))!=moveId)
            throw new IllegalStateException("That field move is no longer available.");
        byte[] battle=client.read(0x03003719L,1);
        if(battle==null||battle.length!=1||(battle[0]&2)!=0)
            throw new IllegalStateException("Field moves are unavailable during battle.");
        byte[] count=client.read(COUNT,1);
        if(count==null||count.length!=1||mon.slot>=(count[0]&255))
            throw new IllegalStateException("Party changed. Try again.");
        byte[] record=client.read(PARTY+mon.slot*100L,100);
        if(record==null||record.length!=100||word(record,0)!=mon.personality||
                word(record,4)!=mon.otId||record[84]!=(byte)mon.level||
                half(record,86)!=mon.hp||half(record,88)!=mon.maxHp)
            throw new IllegalStateException("Party changed. Try again.");
        GbaPokemonRecord.Details details=GbaPokemonRecord.decode(record,"STANDARD_ENCRYPTED",
                "pokemon_team_rocket_edition_dragonsden",mon.species);
        if(details==null||details.egg||!contains(details.moves,moveId))
            throw new IllegalStateException("That field move is no longer available.");
    }
    private static boolean contains(int[] values,int target){for(int value:values)if(value==target)return true;return false;}
    private static String fieldLabel(PokemonRamReader.Mon mon,int id){
        String[] choices=TreJohtoFieldMoves.partyChoices(mon,2);
        for(String label:choices)if(TreJohtoFieldMoves.moveId(mon,label)==id)return label;
        return "";
    }
    private static Screen capture(RetroArchMemoryClient client){
        long before=TreJohtoNativeMenuDetector.callback2(client);
        TreJohtoLiveFrame.Frame frame=TreJohtoLiveFrame.capture(client);
        long after=TreJohtoNativeMenuDetector.callback2(client);
        if(frame==null||before==0||before!=after)return null;
        int[] pixels=TreJohtoLiveFrame.renderArgb(frame);
        if(pixels==null)return null;
        return new Screen(TreJohtoNativeMenuDetector.detect(frame,after,pixels),pixels);
    }
    private static boolean popup(int[] pixels){
        int white=0,total=0;
        for(int y=104;y<130;y++)for(int x=152;x<233;x++){
            int color=pixels[y*240+x],r=color>>16&255,g=color>>8&255,b=color&255;
            if(r>=235&&g>=235&&b>=235)white++;
            total++;
        }
        return white*5>total*3;
    }
    private static boolean triangle(int[] pixels,int y){
        int errors=0;
        for(int dy=0;dy<9;dy++){
            int width=5-Math.abs(4-dy);
            for(int dx=0;dx<5;dx++){
                int color=pixels[(y+dy)*240+153+dx];
                boolean dark=(color>>16&255)<150&&(color>>8&255)<150&&(color&255)<150;
                if(dark!=(dx<width))errors++;
            }
        }
        return errors<=2;
    }
    private static int popupRow(int[] pixels,int rows){
        if(pixels==null||rows<3||rows>8||!popup(pixels))return -1;
        int found=-1;
        for(int row=0;row<rows;row++){
            int y=139-(rows-1-row)*16;
            if(triangle(pixels,y)){
                if(found>=0)return -1;
                found=row;
            }
        }
        return found;
    }
    private static Screen awaitParty(RetroArchMemoryClient client,int partyCount,boolean plain,long timeoutMs){
        long deadline=SystemClock.uptimeMillis()+timeoutMs;
        Screen seen=null;
        while(SystemClock.uptimeMillis()<deadline){
            Screen next=capture(client);
            if(next==null||next.kind!=TreJohtoNativeMenuDetector.Kind.PARTY)continue;
            if(plain&&TreJohtoTouchMapper.currentIndex(next.kind,next.pixels,partyCount)<0)continue;
            seen=next;
            break;
        }
        return seen;
    }
    private static int awaitCursor(RetroArchMemoryClient client,int partyCount,int previous){
        long deadline=SystemClock.uptimeMillis()+550;
        while(SystemClock.uptimeMillis()<deadline){
            Screen screen=awaitParty(client,partyCount,true,70);
            if(screen==null)continue;
            int cursor=TreJohtoTouchMapper.currentIndex(screen.kind,screen.pixels,partyCount);
            if(cursor>=0&&cursor!=previous)return cursor;
        }
        return -1;
    }
    private static int awaitPopup(RetroArchMemoryClient client,int rows,int previous){
        long deadline=SystemClock.uptimeMillis()+850;
        while(SystemClock.uptimeMillis()<deadline){
            Screen screen=awaitParty(client,1,false,70);
            if(screen==null)continue;
            int row=popupRow(screen.pixels,rows);
            if(row>=0&&row!=previous)return row;
        }
        return -1;
    }

    /** Invokes the native field command only after validating party identity and menu state. */
    public static String use(PokemonRamReader.Mon mon,int moveId)throws Exception{
        String label=fieldLabel(mon,moveId);
        if(label.isEmpty())throw new IllegalStateException("That field move is unavailable.");
        RetroArchMemoryClient client=new RetroArchMemoryClient();
        TreJohtoGameInput input=null;
        TreJohtoMenuLauncher launcher=null;
        boolean selected=false;
        try{
            verifyMember(client,mon,moveId);
            input=new TreJohtoGameInput();
            launcher=new TreJohtoMenuLauncher(input,client);
            if(!launcher.open(TreJohtoMenuLauncher.Target.PARTY))
                throw new IllegalStateException("Open the field before using "+label+".");
            int partyCount=client.read(COUNT,1)[0]&255;
            Screen screen=awaitParty(client,partyCount,false,1400);
            if(screen==null)throw new IllegalStateException("The game Party menu is unavailable.");
            int cursor=TreJohtoTouchMapper.currentIndex(screen.kind,screen.pixels,partyCount);
            if(cursor<0){
                // A manually opened native popup is canceled before choosing the
                // requested member. Opening the companion page never sends input.
                if(!popup(screen.pixels)||!input.press(TreJohtoGameInput.B))
                    throw new IllegalStateException("Close the in-game popup and try again.");
                screen=awaitParty(client,partyCount,true,1100);
                if(screen==null)throw new IllegalStateException("The game Party menu did not return.");
                cursor=TreJohtoTouchMapper.currentIndex(screen.kind,screen.pixels,partyCount);
            }
            for(int step=0;cursor!=mon.slot&&step<8;step++){
                int button=cursor==0?TreJohtoGameInput.RIGHT:mon.slot==0?
                        TreJohtoGameInput.LEFT:cursor<mon.slot?TreJohtoGameInput.DOWN:TreJohtoGameInput.UP;
                if(!input.press(button))throw new IllegalStateException("Party navigation was not accepted.");
                cursor=awaitCursor(client,partyCount,cursor);
                if(cursor<0)throw new IllegalStateException("Party cursor did not move.");
            }
            if(cursor!=mon.slot)throw new IllegalStateException("Party member could not be selected.");
            verifyMember(client,mon,moveId);
            String[] choices=TreJohtoFieldMoves.partyChoices(mon,partyCount);
            int target=-1;
            for(int i=0;i<choices.length;i++)if(choices[i].equals(label)){target=i;break;}
            if(target<0||!input.press(TreJohtoGameInput.A))
                throw new IllegalStateException("The field move menu did not open.");
            int row=awaitPopup(client,choices.length,-1);
            if(row<0)throw new IllegalStateException("The game field move menu did not appear.");
            for(int step=0;row!=target&&step<8;step++){
                if(!input.press(row<target?TreJohtoGameInput.DOWN:TreJohtoGameInput.UP))
                    throw new IllegalStateException("Field move navigation was not accepted.");
                row=awaitPopup(client,choices.length,row);
                if(row<0)throw new IllegalStateException("Field move cursor did not move.");
            }
            if(row!=target)throw new IllegalStateException("The field move could not be selected.");
            verifyMember(client,mon,moveId);
            if(!input.press(TreJohtoGameInput.A))
                throw new IllegalStateException("The game did not accept "+label+".");
            selected=true;
            return label+" selected in the game.";
        }finally{
            if(!selected&&launcher!=null&&launcher.isOwned())try{launcher.closeOwned();}catch(Exception ignored){}
            if(input!=null)try{input.close();}catch(Exception ignored){}
            try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}
        }
    }
}
