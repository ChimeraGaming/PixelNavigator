package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.view.View;
import java.io.InputStream;
import java.io.ByteArrayOutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/** Read-only party and inventory inspection. Invalid or incomplete frames are rejected. */
/*
 * Contents
 * [01] Reader state and game layouts
 * [02] Memory access
 * [03] Party decoding
 * [04] Bag and extended game layouts
 * [05] Item and pocket tables
 * [06] Crystal inventory and binary decoding
 */
/* [01] Reader state and game layouts */
public final class PokemonRamReader {
    public static final class Mon {
        public int slot,species,level,hp,maxHp,attack,defense,speed,spAttack,spDefense,status;
        public String name,held="",detail="",ot="",abilityName="",abilityDescription="",metPlace="";
        public String crownRole="",crownRange="",crownEnergy="",crownMove="",crownMoveDescription="";
        public Bitmap sprite;
        public byte[] nativeRecord;
        public boolean shiny;
        public int experience,trainerId,dvs,caughtGender,nativeCoat=-1,nativeExtra=-1;
        public long personality,otId;
        public int heldItem,nature=-1,gender=-1,ability=-1,abilitySlot=-1,growthRate=-1,friendship,metLevel,metLocation,otGender,ball=-1;
        public int experienceAtLevel=-1,experienceNextLevel=-1,type1=-1,type2=-1;
        public boolean detailsAvailable,identityAvailable,egg,linkMode,nativeOwnTrainer;
        public final int[] moves=new int[4],pp=new int[4],ppUps=new int[4];
        public final String[] moveNames=new String[4];
        public final String[] moveTypes=new String[4];
        public final String[] contestTypes=new String[4];
        public final int[] maxPp=new int[4],ivs=new int[6],evs=new int[6];
    }
    public static final class Item {
        public final int id,quantity;
        public final String name;
        public final String description;
        Item(int id,int quantity,String name){this(id,quantity,name,"");}
        Item(int id,int quantity,String name,String description){this.id=id;this.quantity=quantity;this.name=name;this.description=description;}
    }
    public static final class Pocket {
        public final String name;
        public final List<Item> items=new ArrayList<>();
        Pocket(String name){this.name=name;}
    }
    private final View tracker;
    private final Context context;
    private final String game;
    private Object client,partyReader;
    private Boolean monomythPaletteEnabled;
    private Method read;
    private long descriptor,itemTable;
    private int itemStride;
    private String[] pocketNames=POCKETS;
    private boolean packedPockets,extendedInlineItems;
    private int inlineNameOffset,inlineNameLength,inlinePocketOffset,inlineDescriptionOffset;
    private byte[] header;
    private final Map<Integer,ItemInfo> itemInfo=new HashMap<>();
    private final Map<Integer,String> cloverDescriptions=new HashMap<>();
    private final Map<Integer,Bitmap> crystalSprites=new HashMap<>();
    private final Map<Long,Bitmap> gbaSprites=new HashMap<>();
    private final Map<Integer,byte[]> unboundSpecies=new HashMap<>(),unboundMoves=new HashMap<>();
    private final Map<Integer,byte[]> standardSpecies=new HashMap<>(),standardMoves=new HashMap<>();
    private final Map<Integer,byte[]> treSpecies=new HashMap<>();
    private final Map<Integer,byte[]> treMoveRows=new HashMap<>(),treContestRows=new HashMap<>();
    private byte[] treExperienceTable;
    private final Map<Integer,String> treMoveNames=new HashMap<>(),treAbilityNames=new HashMap<>(),treAbilityDescriptions=new HashMap<>();
    private final Map<Integer,String> treLocationNames=new HashMap<>();
    private final Map<Integer,byte[]> unboundExperience=new HashMap<>();
    private Boolean unboundTables,unboundMenuLayout;
    private Boolean rogueBagLayout;
    private Boolean dreamstoneLayout;
    private Boolean eliteReduxLayout;
    private Boolean crownBagLayout;
    private Boolean palimpsestBagLayout;
    private Boolean seaglassPartyLayout;
    private Boolean treGenderTable;
    private Boolean treTextTables;
    private Boolean treMoveTable,treContestTable,treLocationTable;
    private String[] roguePocketNames;
    private JSONObject crystalItems;
    private MonomythRamData monomyth;
    private MonomythRamData monomyth(){if(monomyth==null)monomyth=new MonomythRamData(this::bytes,this::batchBytes);return monomyth;}
    public int[] monomythRegisteredItems(){return monomyth().registeredItems();}
    private boolean female;
    public boolean isFemale(){return female;}
    public int cloverRegisteredItem()throws Exception{
        if(!game.equals("pokemon_clover"))return 0;
        long save=word(bytes(0x03005008L,4),0);
        if(save<0x02000000L||save+0x1e00>0x02040000L)throw new IllegalStateException("Waiting for Clover save data");
        byte[] layout=bytes(0x0203988cL,4);
        if(word(layout,0)!=save+0x1850)throw new IllegalStateException("Clover Bag layout changed");
        return half(bytes(save+0x296,2),0);
    }
    public boolean nativeUnboundSupported()throws Exception{
        if(!game.equals("pokemon_unbound")||!unboundTables())return false;
        if(unboundMenuLayout==null){
            byte[] label=bytes(0x08a36398L+29*17L,17),item=bytes(0x08876200L+86*44L,14);
            boolean english=Arrays.equals(label,new byte[]{(byte)189,(byte)224,(byte)217,(byte)213,(byte)230,0,(byte)188,(byte)227,(byte)216,(byte)237,(byte)255,(byte)255,(byte)255,(byte)255,(byte)255,(byte)255,(byte)255})
                &&Arrays.equals(item,new byte[]{(byte)204,(byte)217,(byte)228,(byte)217,(byte)224,(byte)255,0,0,0,0,0,0,0,0});
            boolean french=Arrays.equals(label,new byte[]{(byte)189,(byte)227,(byte)230,(byte)228,(byte)231,0,(byte)205,(byte)213,(byte)221,(byte)226,(byte)255,(byte)255,(byte)255,(byte)255,(byte)255,(byte)255,(byte)255})
                &&Arrays.equals(item,new byte[]{(byte)204,(byte)217,(byte)228,(byte)227,(byte)233,(byte)231,(byte)231,(byte)217,(byte)255,0,0,0,0,0});
            if(english||french)unboundMenuLayout=true;
        }return Boolean.TRUE.equals(unboundMenuLayout);
    }
    public int textboxFrame()throws Exception{return (Integer)tracker.getClass().getMethod("pokemonTextboxFrame").invoke(tracker);}
    private static final String[] POCKETS={"Items","Key Items","Poké Balls","TM / HM","Berries"};
    private static final String[] EMERALD_POCKETS={"Items","Poké Balls","TM / HM","Berries","Key Items"};
    public PokemonRamReader(Context context,View tracker,String game){this.context=context;this.tracker=tracker;this.game=game;}
    /* [02] Memory access */
    static Object field(Object object,String name)throws Exception {
        for(Class<?> type=object.getClass();type!=null;type=type.getSuperclass())try{Field f=type.getDeclaredField(name);f.setAccessible(true);return f.get(object);}catch(NoSuchFieldException missing){}
        throw new NoSuchFieldException(name);
    }
    private byte[] bytes(long address,int count)throws Exception {
        if(client==null){client=field(tracker,"client");read=client.getClass().getMethod("read",long.class,int.class);}
        byte[] data=(byte[])read.invoke(client,address,count);
        if(data==null||data.length!=count)throw new IllegalStateException("Incomplete memory frame");return data;
    }
    private byte[][] batchBytes(long[] addresses,int[] counts)throws Exception {
        if(client==null)bytes(MonomythTrackerConfig.SAVE1,8);
        Method method;
        try{method=client.getClass().getMethod("readBatch",List.class,long.class);}
        catch(NoSuchMethodException absent){byte[][] result=new byte[addresses.length][];for(int n=0;n<result.length;n++)result[n]=bytes(addresses[n],counts[n]);return result;}
        java.lang.reflect.Constructor<?> pair=Class.forName("kotlin.Pair").getConstructor(Object.class,Object.class);
        List<Object> requests=new ArrayList<>();for(int n=0;n<addresses.length;n++)requests.add(pair.newInstance(addresses[n],counts[n]));
        Map<?,?> result=(Map<?,?>)method.invoke(client,requests,250L);byte[][] data=new byte[addresses.length][];
        for(int n=0;n<data.length;n++){data[n]=result==null?null:(byte[])result.get(addresses[n]);if(data[n]==null||data[n].length!=counts[n])throw new IllegalStateException("Incomplete Monomyth frame");}return data;
    }
    private byte[] crystal()throws Exception {
        byte[] ram=(byte[])tracker.getClass().getMethod("pokemonRam").invoke(tracker);
        if(ram==null||ram.length!=4096)throw new IllegalStateException("Waiting for gameplay");female=(u(ram,0x472)&1)!=0;return ram;
    }
    /* [03] Party decoding */
    public List<Mon> party()throws Exception {
        try{return readParty();}catch(Exception unavailable){cloverSnapshot(null);throw unavailable;}
    }
    private List<Mon> readParty()throws Exception {
        if(game.equals("pokemon_crystal_awakening"))return crystalParty(crystal());
        if(game.equals("pokemon_crown"))return crownParty();
        if(game.equals("pokemon_elite_redux"))return eliteReduxParty();
        if(partyReader==null)partyReader=field(tracker,"partyReader");
        if(game.equals("pokemon_dreamstone_mysteries")){
            if(!dreamstoneLayout())throw new IllegalStateException("Game native party layout unavailable");
            return gbaParty(0x020320b5L,0x02032314L,100,false);
        }
        if(game.equals("pokemon_emerald_seaglass")){
            if(!seaglassPartyLayout())throw new IllegalStateException("Game native party layout unavailable");
            return gbaParty(0x02019c1dL,0x02019c20L,100,false);
        }
        long countAt=(Long)field(partyReader,"countAddress"),partyAt=(Long)field(partyReader,"partyAddress");
        int size=(Integer)field(partyReader,"slotSize");
        if(game.equals("pokemon_hearth"))return configuredSaveParty(size);
        if(game.equals("pokemon_lazarus")){
            try{return configuredSaveParty(size);}catch(Exception unavailable){
                Long resolved;try{resolved=(Long)field(tracker,"resolvedLazarusPartyAddress");}catch(Exception missing){throw unavailable;}if(resolved==null)throw unavailable;
                return gbaParty(countAt,resolved,size,true);
            }
        }
        try{return gbaParty(countAt,partyAt,size,false);}catch(Exception primary){
            Object config;try{config=field(tracker,"config");}catch(Exception unsupported){throw primary;}
            Long countOffset=(Long)config.getClass().getMethod("getPartySaveCountOffset").invoke(config),partyOffset=(Long)config.getClass().getMethod("getPartySaveOffset").invoke(config);
            if(countOffset==null||partyOffset==null)throw primary;long pointerAt=(Long)config.getClass().getMethod("getSaveBlockPointer").invoke(config),save=word(bytes(pointerAt,4),0);
            if(save<0x02000000L||save+partyOffset+size*6>0x02040000L)throw primary;
            List<Mon> result=gbaParty(save+countOffset,save+partyOffset,size,false);if(word(bytes(pointerAt,4),0)!=save)throw new IllegalStateException("Party save pointer changed");return result;
        }
    }
    private List<Mon> gbaParty(long countAt,long partyAt,int size,boolean lazarus)throws Exception{
        int count=lazarus?portraits().size():u(bytes(countAt,1),0);
        boolean rogue=game.equals("pokemon_emerald_rogue")&&size==104;
        if(count>6||(size!=84&&size!=96&&size!=100&&!rogue))throw new IllegalStateException("Invalid party layout");
        byte[] data=count==0?new byte[0]:bytes(partyAt,count*size);
        if(!lazarus&&u(bytes(countAt,1),0)!=count)throw new IllegalStateException("Party changed during read");
        MonomythRamData.PartyContext nativeContext=null;
        if(game.equals("pokemon_monomyth")){
            nativeContext=monomyth().partyContext();monomythPaletteEnabled=nativeContext.palettes;
            MonomythPortrait.remember(tracker,monomythPaletteEnabled);
        }
        if(!game.equals("pokemon_monomyth"))try{gbaHeader();}catch(Exception unavailable){}
        Object decoder=lazarus?tracker:partyReader;Method inspect=decoder.getClass().getDeclaredMethod(lazarus?"inspectLazarusPartyRecord":"inspect",byte[].class);inspect.setAccessible(true);
        List<?> portraits;try{portraits=portraits();}catch(Exception unavailable){portraits=Collections.emptyList();}List<Mon> result=new ArrayList<>();
        List<Object> decodedParty=game.equals("pokemon_clover")?new ArrayList<>():null;
        for(int slot=0;slot<count;slot++){
            byte[] record=Arrays.copyOfRange(data,slot*size,(slot+1)*size);
            Object decoded=inspect.invoke(decoder,(Object)record);if(decoded==null)throw new IllegalStateException("Invalid party record");
            Mon mon=new Mon();mon.slot=slot;mon.species=(Integer)decoded.getClass().getMethod("getSpeciesId").invoke(decoded);
            if(game.equals("pokemon_monomyth"))mon.nativeRecord=record.clone();
            mon.name=GbaPokemonText.nickname(record);int tail=rogue?80:size-20;
            mon.status=(int)word(record,tail);mon.level=u(record,tail+4);mon.hp=half(record,tail+6);mon.maxHp=half(record,tail+8);
            mon.attack=half(record,tail+10);mon.defense=half(record,tail+12);mon.speed=half(record,tail+14);mon.spAttack=half(record,tail+16);mon.spDefense=half(record,tail+18);
            mon.shiny=(Boolean)decoded.getClass().getMethod("isShiny").invoke(decoded);
            String format=lazarus?"CUSTOM":((Enum<?>)field(partyReader,"format")).name();
            GbaPokemonRecord.Details details=GbaPokemonRecord.decode(record,format,game,mon.species);
            if(details!=null){
                mon.detailsAvailable=true;mon.identityAvailable=true;mon.personality=details.personality;mon.otId=details.otId;mon.trainerId=(int)(details.otId&65535);
                mon.ot=GbaPokemonText.text(record,game.equals("pokemon_team_rocket_edition_dragonsden")?19:20,7);if(mon.ot==null)mon.ot="";
                mon.nativeCoat=details.nativeCoat;mon.nativeExtra=details.nativeExtra;mon.heldItem=details.heldItem;mon.experience=details.experience;mon.nature=details.nature;mon.friendship=details.friendship;
                mon.metLocation=details.metLocation;mon.metLevel=details.metLevel;mon.otGender=details.otGender;mon.abilitySlot=details.abilitySlot;mon.egg=details.egg;mon.ball=details.ball;
                if(nativeContext!=null)mon.nativeOwnTrainer=mon.trainerId==nativeContext.publicId&&mon.otGender==nativeContext.gender&&mon.ot.equals(nativeContext.trainer);
                System.arraycopy(details.moves,0,mon.moves,0,4);System.arraycopy(details.pp,0,mon.pp,0,4);System.arraycopy(details.ppUps,0,mon.ppUps,0,4);
                System.arraycopy(details.ivs,0,mon.ivs,0,6);System.arraycopy(details.evs,0,mon.evs,0,6);
                heldName(mon);
                if(game.equals("pokemon_unbound"))try{unboundDetails(mon);}catch(Exception unavailable){}
                else if(game.equals("pokemon_monomyth"))try{monomyth().details(mon);}catch(Exception unavailable){}
                else if(format.equals("STANDARD_ENCRYPTED")||game.equals("pokemon_odyssey"))try{standardDetails(mon);}catch(Exception unavailable){}
                if(game.equals("pokemon_team_rocket_edition_dragonsden"))try{treDetails(mon);}catch(Exception unavailable){}
                if(game.equals("pokemon_clover"))try{cloverDetails(mon);}catch(Exception unavailable){}
                mon.detail=(mon.experience>=0?"EXP "+mon.experience+"   ":"")+"Friendship "+mon.friendship+"\nOT "+mon.ot+"   ID "+mon.trainerId;
            }else if(game.equals("pokemon_odyssey")&&size==100&&format.equals("EXPANSION_COMPRESSED")){
                mon.identityAvailable=true;mon.personality=word(record,0);mon.otId=word(record,4);mon.trainerId=(int)(mon.otId&65535);mon.nature=(int)(mon.personality%25);
                mon.ot=GbaPokemonText.text(record,20,7);if(mon.ot==null)mon.ot="";mon.heldItem=half(record,34);heldName(mon);
                mon.detail="OT "+mon.ot+"   ID "+mon.trainerId;
            }
            if(mon.shiny)mon.detail+=(mon.detail.isEmpty()?"":"\n")+"Shiny";
            validate(mon);portrait(mon,portraits,false);gbaPortrait(mon);result.add(mon);
            if(decodedParty!=null)decodedParty.add(decoded);
        }if(count==0&&!portraits.isEmpty()&&decodedParty==null)throw new IllegalStateException("Incomplete party count");
        cloverSnapshot(decodedParty);return result;
    }
    private void cloverSnapshot(List<?> party){
        if(!game.equals("pokemon_clover")||tracker==null)return;
        try{tracker.getClass().getMethod("acceptPartySnapshot",List.class).invoke(tracker,party==null?null:Collections.unmodifiableList(party));}catch(Exception unavailable){}
    }
    private List<?> portraits()throws Exception {Object telemetry=tracker.getClass().getMethod("hudTelemetry").invoke(tracker);return (List<?>)telemetry.getClass().getMethod("getParty").invoke(telemetry);}
    private void portrait(Mon mon,List<?> portraits)throws Exception {portrait(mon,portraits,true);}
    private void portrait(Mon mon,List<?> portraits,boolean copyShiny)throws Exception {
        if(mon.slot>=portraits.size())return;Object portrait=portraits.get(mon.slot);
        if((Integer)portrait.getClass().getMethod("getSpeciesId").invoke(portrait)!=mon.species)return;
        boolean shiny=(Boolean)portrait.getClass().getMethod("isShiny").invoke(portrait);
        if(copyShiny||mon.shiny==shiny)mon.sprite=(Bitmap)portrait.getClass().getMethod("getSprite").invoke(portrait);
        if(mon.name==null||mon.name.isEmpty())mon.name=(String)portrait.getClass().getMethod("getName").invoke(portrait);
        if(copyShiny){mon.shiny=shiny;if(mon.shiny)mon.detail="Shiny";}
    }
    private boolean seaglassPartyLayout()throws Exception {
        if(seaglassPartyLayout==null)seaglassPartyLayout=
            Arrays.equals(bytes(0x0815ef84L,64),new byte[]{-16,-75,12,75,29,104,12,75,26,120,-115,35,-101,0,-22,84,4,51,-100,70,-106,38,0,36,8,79,101,68,-74,0,57,25,40,25,100,34,100,52,9,-14,-95,-1,-76,66,-9,-47,-16,-68,1,-68,0,71,-72,81,0,3,29,-100,1,2,32,-100,1,2})&&
            Arrays.equals(bytes(0x0815efc4L,132),new byte[]{-16,-75,71,70,-50,70,-115,34,-128,-75,27,78,49,104,-110,0,26,75,-118,92,26,112,100,35,-103,70,12,59,0,37,-104,70,86,39,23,76,-127,-80,0,-32,49,104,75,70,107,67,-55,24,-114,35,-101,0,-100,70,100,34,97,68,32,0,9,-14,118,-1,67,70,-30,91,-29,90,32,0,-101,26,13,33,106,70,0,-109,74,-16,68,-2,35,109,32,0,106,70,1,33,1,53,0,-109,100,52,74,-16,59,-2,6,45,-34,-47,1,-80,-64,-68,-71,70,-80,70,-16,-68,1,-68,0,71,-72,81,0,3,29,-100,1,2,32,-100,1,2});
        return seaglassPartyLayout;
    }
    private List<Mon> configuredSaveParty(int size)throws Exception {
        Object config=field(tracker,"config");
        Long countOffset=(Long)config.getClass().getMethod("getPartySaveCountOffset").invoke(config),partyOffset=(Long)config.getClass().getMethod("getPartySaveOffset").invoke(config);
        if(game.equals("pokemon_lazarus")&&size==100&&countOffset==null&&partyOffset==null){countOffset=0x234L;partyOffset=0x238L;}
        if(countOffset==null||partyOffset==null||countOffset<0||partyOffset<0)throw new IllegalStateException("Waiting for the native party layout");
        long pointerAt=(Long)config.getClass().getMethod("getSaveBlockPointer").invoke(config),save=word(bytes(pointerAt,4),0);
        if(save<0x02000000L||save+countOffset>=0x02040000L||save+partyOffset+size*6>0x02040000L)throw new IllegalStateException("Invalid native party save pointer");
        List<Mon> result=gbaParty(save+countOffset,save+partyOffset,size,false);
        if(word(bytes(pointerAt,4),0)!=save)throw new IllegalStateException("Party save pointer changed");return result;
    }
    private void heldName(Mon mon){if(game.equals("pokemon_monomyth")){try{mon.held=monomyth().itemName(mon.heldItem);}catch(Exception unavailable){mon.held="";}return;}if(mon.heldItem==0)mon.held="None";else try{if(itemTable==0){gbaHeader();resolveItems();}mon.held=item(mon.heldItem).name;}catch(Exception unknownItem){mon.held="";}}
    private void gbaPortrait(Mon mon){
        if(game.equals("pokemon_monomyth")){mon.sprite=null;try{boolean enabled=monomythPaletteEnabled!=null?monomythPaletteEnabled:MonomythPortrait.enabled(this::bytes);MonomythPortrait.remember(tracker,enabled);mon.sprite=mon.egg?MonomythPartyMenu.icon(context,mon.species,0,true):MonomythPortrait.render(context,mon.species,mon.otId,mon.personality,mon.nativeCoat,mon.nativeExtra,enabled,false);}catch(Exception unavailable){}return;}
        long key=((long)mon.species<<1)|(mon.shiny?1:0);Bitmap sprite=gbaSprites.get(key);
        if(mon.sprite!=null){gbaSprites.put(key,mon.sprite);return;}
        if(sprite==null)for(String name:new String[]{"battleDexCatalog","assetCatalog"})try{
            Object catalog=field(tracker,name);sprite=(Bitmap)catalog.getClass().getMethod("sprite",int.class,boolean.class).invoke(catalog,mon.species,mon.shiny);
            if(sprite!=null)break;
        }catch(Exception unavailable){}
        if(sprite==null)try(InputStream input=PokemonBundleInput.open(context.getAssets(),"games/"+game+"/battle_dex/"+(mon.shiny?"shiny/":"")+mon.species+".png")){
            sprite=SpriteBackground.clear(android.graphics.BitmapFactory.decodeStream(input));
        }catch(Exception unavailable){}
        if(sprite!=null){gbaSprites.put(key,sprite);mon.sprite=sprite;}
    }
    private void unboundDetails(Mon mon)throws Exception {
        if(!unboundTables())return;
        byte[] species=unboundSpecies.get(mon.species);if(species==null){species=bytes(0x099e0c9cL+mon.species*28L,28);unboundSpecies.put(mon.species,species);}
        for(int stat=0;stat<6;stat++)if(u(species,stat)==0)return;
        int growth=u(species,19);if(growth>5||u(species,6)>23||u(species,7)>23)return;
        mon.type1=u(species,6);mon.type2=u(species,7);mon.growthRate=growth;
        int ratio=u(species,16);mon.gender=ratio==255?255:ratio==254?254:ratio==0?0:(mon.personality&255)<ratio?254:0;
        int abilityAt=mon.abilitySlot==2?26:mon.abilitySlot==1&&u(species,23)!=0?23:22;mon.ability=u(species,abilityAt);
        byte[] exp=unboundExperience.get(growth);if(exp==null){exp=bytes(0x08a79560L+growth*1024L,1024);unboundExperience.put(growth,exp);}
        mon.experienceAtLevel=(int)word(exp,mon.level*4);mon.experienceNextLevel=(int)word(exp,Math.min(100,mon.level+1)*4);
        for(int index=0;index<4;index++)if(mon.moves[index]!=0){
            byte[] move=unboundMoves.get(mon.moves[index]);if(move==null){move=bytes(0x08a769afL+mon.moves[index]*12L,12);unboundMoves.put(mon.moves[index],move);}
            int pp=u(move,4);if(pp>0&&pp<=64)mon.maxPp[index]=pp+pp*mon.ppUps[index]/5;
        }
    }
    private boolean unboundTables()throws Exception {
        if(Boolean.TRUE.equals(unboundTables))return true;
        byte[] pointers=bytes(0x080001bcL,20);
        boolean valid=word(pointers,0)==0x099e0c9cL&&word(pointers,16)==0x08a769afL;
        if(valid)valid=Arrays.equals(bytes(0x099e0c9cL+398*28L,28),new byte[]{40,55,80,30,35,60,8,14,3,103,16,0,0,0,(byte)199,0,(byte)255,40,35,3,10,10,29,0,0,(byte)128,(byte)195,0});
        if(valid)valid=Arrays.equals(bytes(0x08a7a198L,8),new byte[]{76,6,0,0,(byte)242,7,0,0});
        if(valid)unboundTables=true;return valid;
    }
    private void standardDetails(Mon mon)throws Exception {
        if(header==null)gbaHeader();long speciesTable=word(header,188),movesTable=word(header,204);
        if(!rom(speciesTable)||mon.nature<0||mon.nature>=25)return;
        byte[] species=standardSpecies.get(mon.species);
        if(species==null){species=bytes(speciesTable+mon.species*28L,28);standardSpecies.put(mon.species,species);}
        if(u(species,6)>23||u(species,7)>23||u(species,19)>5)return;
        int[] actual={mon.maxHp,mon.attack,mon.defense,mon.speed,mon.spAttack,mon.spDefense};
        for(int stat=0;stat<6;stat++){
            int base=u(species,stat);if(base==0)return;
            int value=(2*base+mon.ivs[stat]+mon.evs[stat]/4)*mon.level/100;
            if(stat==0)value=base==1?1:value+mon.level+10;
            else{value+=5;if(mon.nature/5!=mon.nature%5){if(stat-1==mon.nature/5)value=value*110/100;else if(stat-1==mon.nature%5)value=value*90/100;}}
            if(value!=actual[stat])return;
        }
        mon.type1=u(species,6);mon.type2=u(species,7);mon.growthRate=u(species,19);
        if(game.equals("pokemon_odyssey")&&speciesTable==0x08254784L&&mon.level<100){
            byte[] signature=bytes(0x08253ae4L,28);
            if(word(signature,0)==0&&word(signature,4)==1&&word(signature,8)==8&&word(signature,12)==27&&word(signature,16)==64&&word(signature,20)==125&&word(signature,24)==216){
                long at=0x08253ae4L+mon.growthRate*404L+mon.level*4L;
                byte[] experience=bytes(at,8);int current=(int)word(experience,0),next=(int)word(experience,4);
                if(current>=0&&current<=mon.experience&&next>mon.experience&&next<=2000000){mon.experienceAtLevel=current;mon.experienceNextLevel=next;}
            }
        }
        int ratio=u(species,16);mon.gender=ratio==255?255:ratio==254?254:ratio==0?0:(mon.personality&255)<ratio?254:0;
        mon.ability=u(species,mon.abilitySlot==1&&u(species,23)!=0?23:22);
        if(!rom(movesTable))return;
        for(int index=0;index<4;index++)if(mon.moves[index]>0){
            byte[] move=standardMoves.get(mon.moves[index]);
            if(move==null){move=bytes(movesTable+mon.moves[index]*12L,12);standardMoves.put(mon.moves[index],move);}
            int pp=u(move,4),maximum=pp+pp*mon.ppUps[index]/5;
            if(u(move,2)<=23&&u(move,3)<=100&&pp>0&&pp<=64&&mon.pp[index]<=maximum)mon.maxPp[index]=maximum;
        }
    }
    private void treDetails(Mon mon)throws Exception {
        // TRE Johto expands Gen III base stats to 36 bytes per species.
        if(mon.species<1||mon.species>1024)return;
        final long table=0x085ad350L;
        if(treGenderTable==null){
            byte[] bulbasaur=bytes(table+36L,36);
            byte[] zubat=bytes(table+41L*36L,36);
            treGenderTable=Arrays.equals(Arrays.copyOf(bulbasaur,8),new byte[]{45,49,49,45,65,65,12,3})
                    &&u(bulbasaur,18)==31&&u(bulbasaur,21)==3&&half(bulbasaur,24)==65
                    &&Arrays.equals(Arrays.copyOf(zubat,8),new byte[]{50,55,45,65,40,50,3,2})
                    &&u(zubat,18)==127&&u(zubat,21)==0&&half(zubat,24)==39;
        }
        if(!treGenderTable)return;
        byte[] species=treSpecies.get(mon.species);
        if(species==null){species=bytes(table+mon.species*36L,36);treSpecies.put(mon.species,species);}
        applyTreBaseStats(mon,species);
        try{treNames(mon);}catch(Exception unavailable){}
        try{treMoves(mon);}catch(Exception unavailable){}
        try{treMetPlace(mon);}catch(Exception unavailable){}
        if(mon.growthRate<0||mon.level>=100)return;
        if(treExperienceTable==null){
            byte[] experience=bytes(0x085ac070L,8*604);
            if(word(experience,0)!=0||word(experience,4)!=1||word(experience,5*4)!=125
                    ||word(experience,6*4)!=216||word(experience,3*604+5*4)!=135
                    ||word(experience,3*604+6*4)!=179)return;
            treExperienceTable=experience;
        }
        int current=treExperienceAt(treExperienceTable,mon.growthRate,mon.level);
        int next=treExperienceAt(treExperienceTable,mon.growthRate,mon.level+1);
        if(current>=0&&current<=mon.experience&&next>mon.experience&&next<=2000000){
            mon.experienceAtLevel=current;mon.experienceNextLevel=next;
        }
    }
    private static final String[] TRE_MOVE_TYPES={"NORMAL","FIGHT","FLYING","POISON","GROUND","ROCK","BUG","GHOST","STEEL","???","FIRE","WATER","GRASS","ELECTR","PSYCHIC","ICE","DRAGON","DARK"};
    private static final String[] TRE_CONTEST_TYPES={"COOL","BEAUTY","CUTE","SMART","TOUGH"};
    private void treMoves(Mon mon)throws Exception {
        // This TRE ROM uses 20-byte battle-move records. The type and PP bytes are
        // at offsets four and six, including the expanded move IDs in this build.
        final long table=0x085a5948L;
        if(treMoveTable==null){
            byte[] pound=bytes(table+20L,20),bite=bytes(table+44L*20L,20);
            byte[] supersonic=bytes(table+48L*20L,20),absorb=bytes(table+71L*20L,20);
            treMoveTable=half(pound,2)==40&&u(pound,4)==0&&u(pound,5)==100&&u(pound,6)==35
                    &&half(bite,2)==60&&u(bite,4)==17&&u(bite,5)==100&&u(bite,6)==25
                    &&u(supersonic,4)==0&&u(supersonic,5)==55&&u(supersonic,6)==20
                    &&u(absorb,4)==12&&u(absorb,5)==100&&u(absorb,6)==25;
        }
        if(!treMoveTable)return;
        final long contest=0x08c92bf0L;
        if(treContestTable==null){
            byte[] pound=bytes(contest+8L,8),bite=bytes(contest+44L*8L,8);
            byte[] supersonic=bytes(contest+48L*8L,8),absorb=bytes(contest+71L*8L,8);
            treContestTable=u(pound,1)==4&&u(bite,1)==4&&u(supersonic,1)==3&&u(absorb,1)==3;
        }
        for(int i=0;i<4;i++)if(mon.moves[i]>0&&mon.moves[i]<1024){
            int moveId=mon.moves[i];
            byte[] move=treMoveRows.get(moveId);
            if(move==null){move=bytes(table+moveId*20L,20);treMoveRows.put(moveId,move);}
            int type=u(move,4),pp=u(move,6);
            if(type>=TRE_MOVE_TYPES.length||pp<1||pp>64)continue;
            int maximum=treSummaryMaximumPp(pp,mon.experience,i);
            if(mon.pp[i]>maximum)continue;
            mon.moveTypes[i]=TRE_MOVE_TYPES[type];
            mon.maxPp[i]=maximum;
            if(treContestTable){
                byte[] contestRow=treContestRows.get(moveId);
                if(contestRow==null){contestRow=bytes(contest+moveId*8L,8);treContestRows.put(moveId,contestRow);}
                int category=u(contestRow,1);
                if(category<TRE_CONTEST_TYPES.length)mon.contestTypes[i]=TRE_CONTEST_TYPES[category];
            }
        }
    }
    static int treSummaryMaximumPp(int basePp,int experience,int moveSlot){
        // This ROM's Summary passes GetMonData(0x15) to CalculatePPWithBonus.
        // Its 0x15 getter reads Growth byte 7, the high byte of experience.
        int nativeBonuses=(experience>>>24)&255;
        return basePp+basePp*((nativeBonuses>>>(moveSlot*2))&3)/5;
    }
    private void treMetPlace(Mon mon)throws Exception {
        // The FireRed map-section table is indexed by the party record's met
        // location byte. Each eight-byte entry ends with an encoded-name pointer.
        final long table=0x08cb0da8L;
        if(treLocationTable==null){
            byte[] first=bytes(table,8),warehouse=bytes(table+178L*8L,8);
            treLocationTable=word(first,4)==0x08cb026cL&&word(warehouse,4)==0x08cb0a2dL
                    &&"LITTLEROOT TOWN".equals(GbaPokemonText.text(bytes(0x08cb026cL,20),0,20))
                    &&"ROCKET WAREHOUSE".equals(GbaPokemonText.text(bytes(0x08cb0a2dL,24),0,24));
        }
        if(!treLocationTable||mon.metLocation<0||mon.metLocation>230)return;
        String name=treLocationNames.get(mon.metLocation);
        if(name==null){
            long pointer=word(bytes(table+mon.metLocation*8L,8),4);
            if(pointer<0x08cb0000L||pointer>=table)return;
            name=GbaPokemonText.text(bytes(pointer,32),0,32);
            if(name==null||name.length()>24)return;
            treLocationNames.put(mon.metLocation,name);
        }
        mon.metPlace=name;
    }
    static void applyTreBaseStats(Mon mon,byte[] species){
        if(mon==null||species==null||species.length!=36||mon.level<1||mon.level>100)return;
        for(int stat=0;stat<6;stat++)if(u(species,stat)==0)return;
        int type1=u(species,6),type2=u(species,7),growth=u(species,21);
        if(type1>23||type2>23||growth>5)return;
        int ratio=u(species,18),abilityAt=mon.abilitySlot==2?28:mon.abilitySlot==1?26:24;
        int ability=half(species,abilityAt);
        mon.type1=type1;mon.type2=type2;mon.growthRate=growth;
        if(ability>0)mon.ability=ability;
        mon.gender=ratio==255?255:ratio==254?254:ratio==0?0:(mon.personality&255)<ratio?254:0;
    }
    static int treExperienceAt(byte[] table,int growth,int level){
        if(table==null||table.length!=8*604||growth<0||growth>7||level<0||level>150)return -1;
        return (int)word(table,growth*604+level*4);
    }
    private void treNames(Mon mon)throws Exception{
        final long moves=0x0859c279L,abilities=0x085a0d4aL,descriptions=0x085a1f28L;
        if(treTextTables==null){
            treTextTables="Pound".equals(GbaPokemonText.text(bytes(moves+13L,13),0,13))
                    &&"Bite".equals(GbaPokemonText.text(bytes(moves+44L*13L,13),0,13))
                    &&"Absorb".equals(GbaPokemonText.text(bytes(moves+71L*13L,13),0,13))
                    &&"Inner Focus".equals(GbaPokemonText.text(bytes(abilities+39L*17L,17),0,17))
                    &&"Infiltrator".equals(GbaPokemonText.text(bytes(abilities+151L*17L,17),0,17))
                    &&word(bytes(descriptions+151L*4L,4),0)==0x085a030dL
                    &&"Passes through barriers.".equals(GbaPokemonText.text(bytes(0x085a030dL,26),0,26));
        }
        if(!treTextTables)return;
        if(mon.ability>0&&mon.ability<512){
            String name=treAbilityNames.get(mon.ability);
            if(name==null){name=GbaPokemonText.text(bytes(abilities+mon.ability*17L,17),0,17);if(name!=null)treAbilityNames.put(mon.ability,name);}
            if(name!=null)mon.abilityName=name;
            String description=treAbilityDescriptions.get(mon.ability);
            if(description==null){
                long pointer=word(bytes(descriptions+mon.ability*4L,4),0);
                if(pointer>=0x0859f000L&&pointer<0x085a0d4aL){
                    description=treDescription(bytes(pointer,96));
                    if(!description.isEmpty())treAbilityDescriptions.put(mon.ability,description);
                }
            }
            if(description!=null)mon.abilityDescription=description;
        }
        for(int i=0;i<4;i++)if(mon.moves[i]>0&&mon.moves[i]<1024){
            String name=treMoveNames.get(mon.moves[i]);
            if(name==null){name=GbaPokemonText.text(bytes(moves+mon.moves[i]*13L,13),0,13);if(name!=null)treMoveNames.put(mon.moves[i],name);}
            mon.moveNames[i]=name;
        }
    }
    private static void validate(Mon mon){if(mon.species<1||mon.level<1||mon.level>100||mon.maxHp<1||mon.hp>mon.maxHp)throw new IllegalStateException("Incomplete party stats");if(mon.name==null)mon.name="Pokémon "+mon.species;}
    private List<Mon> crystalParty(byte[] ram)throws Exception {
        int count=u(ram,0xcd9);if(count>6)throw new IllegalStateException("Invalid party count");List<Mon> result=new ArrayList<>();List<?> portraits=portraits();
        int link=(Integer)tracker.getClass().getMethod("pokemonLinkMode").invoke(tracker);if(link<0)throw new IllegalStateException("Waiting for gameplay");boolean linked=link!=0;
        for(int slot=0;slot<count;slot++){
            int at=0xce1+48*slot;Mon mon=new Mon();mon.slot=slot;mon.species=u(ram,at);mon.name=crystalText(ram,0xe43+11*slot,11);
            mon.egg=u(ram,0xcda+slot)==253;mon.linkMode=linked;mon.friendship=u(ram,at+27);mon.heldItem=u(ram,at+1);
            mon.level=u(ram,at+31);mon.status=u(ram,at+32);mon.hp=big(ram,at+34);mon.maxHp=big(ram,at+36);
            mon.attack=big(ram,at+38);mon.defense=big(ram,at+40);mon.speed=big(ram,at+42);mon.spAttack=big(ram,at+44);mon.spDefense=big(ram,at+46);
            mon.held=u(ram,at+1)==0?"None":crystalName(u(ram,at+1));
            int exp=(u(ram,at+8)<<16)|(u(ram,at+9)<<8)|u(ram,at+10);
            mon.experience=exp;mon.trainerId=big(ram,at+6);mon.ot=crystalText(ram,0xe01+11*slot,11);mon.dvs=big(ram,at+21);mon.caughtGender=u(ram,at+30);
            for(int move=0;move<4;move++){mon.moves[move]=u(ram,at+2+move);mon.pp[move]=u(ram,at+23+move)&63;mon.ppUps[move]=u(ram,at+23+move)>>6;}
            mon.detail="EXP "+exp+"   Friendship "+u(ram,at+27)+"\nOT "+crystalText(ram,0xe01+11*slot,11)+"   ID "+big(ram,at+6);
            if(!mon.egg)validate(mon);else if(mon.species<1||mon.species>251)throw new IllegalStateException("Invalid Egg record");String details=mon.detail;portrait(mon,portraits);
            int dv=u(ram,at+21);mon.shiny=(dv&15)==10&&u(ram,at+22)==170&&((0xcc>>((dv>>4)&7))&1)!=0;
            int spriteKey=mon.egg?253:mon.species+(mon.shiny?256:0);Bitmap sprite=crystalSprites.get(spriteKey);
            if(sprite==null)try(InputStream input=context.getAssets().open("games/pokemon_crystal_awakening/"+(mon.egg?"menus/front/egg.png":"battle_dex/"+(mon.shiny?"shiny/":"")+mon.species+".png"))){sprite=android.graphics.BitmapFactory.decodeStream(input);crystalSprites.put(spriteKey,sprite);}mon.sprite=sprite;
            mon.detail=details+(mon.shiny?"\nShiny":"");result.add(mon);
        }return result;
    }
    /* [04] Bag and extended game layouts */
    public List<Pocket> bag()throws Exception {
        if(game.equals("pokemon_crystal_awakening"))return crystalBag(crystal());
        if(game.equals("pokemon_team_rocket_edition_dragonsden"))return treBag();
        if(game.equals("pokemon_monomyth"))return monomyth().bag();
        gbaHeader();
        if(game.equals("pokemon_crown"))return crownBag();
        if(game.equals("pokemon_palimpsest"))return palimpsestBag();
        if(game.equals("pokemon_elite_redux"))return eliteReduxBag();
        if(game.equals("pokemon_emerald_rogue")&&word(header,200)==0x08b935acL)return rogueBag();
        if(itemTable==0)resolveItems();
        if(descriptor==0)resolvePockets();
        int count=pocketNames.length,layoutSize=count*8;
        byte[] layout=bytes(descriptor,layoutSize);long[] pointers=new long[count];int[] capacities=new int[count];
        if(!pocketLayout(layout,0,pointers,capacities)){descriptor=0;throw new IllegalStateException("Bag pointers changed");}
        byte[][] slots=new byte[count][];Integer key=null;int empty=0;
        for(int p=0;p<count;p++){
            slots[p]=bytes(pointers[p],capacities[p]*4);
            for(int i=0;i<capacities[p];i++)if(half(slots[p],i*4)==0){int value=half(slots[p],i*4+2);if(key!=null&&key!=value)throw new IllegalStateException("Bag changed during read");key=value;empty++;}
        }
        // Empty native slots store encrypted zero. Check every available zero before decoding quantities.
        if(key==null||empty<2)throw new IllegalStateException("Waiting for a complete bag frame");
        List<Pocket> result=new ArrayList<>();
        for(int p=0;p<count;p++){
            Pocket pocket=new Pocket(pocketNames[p]);result.add(pocket);
            for(int i=0;i<capacities[p];i++){
                int id=half(slots[p],i*4);if(id==0)continue;int quantity=half(slots[p],i*4+2)^key;
                ItemInfo info=item(id);if(quantity<1||quantity>9999||info.pocket!=p+(packedPockets?0:1))throw new IllegalStateException("Invalid bag slot");
                boolean nativeDescription=game.equals("pokemon_clover")||game.equals("pokemon_odyssey");
                pocket.items.add(new Item(id,quantity,info.name,nativeDescription?standardItemDescription(id):""));
            }
        }
        if(!Arrays.equals(layout,bytes(descriptor,layoutSize)))throw new IllegalStateException("Bag pointers changed during read");return result;
    }
    private List<Pocket> treBag()throws Exception {
        gbaHeader();
        if(itemTable==0)resolveItems();
        byte[] savePointer=bytes(0x03005250L,4),layout=bytes(0x0203addcL,64);
        long save2=word(savePointer,0);
        if(save2<0x02000000L||save2+0xb0>0x02040000L)throw new IllegalStateException("Waiting for native bag");
        byte[] keyBytes=bytes(save2+0xac,4);int key=half(keyBytes,0);
        List<Pocket> result=new ArrayList<>();
        for(String name:new String[]{"Items","Medicines","Poké Balls","Battle Items",
                "Berries","Power-Ups","TMs & HMs","Key Items"})result.add(new Pocket(name));
        long[] pointers=new long[8];int[] capacities=new int[8];
        for(int p=0;p<8;p++){
            int at=p*8;long pointer=word(layout,at);int count=half(layout,at+4);
            if(count<1||count>1024||pointer<0x02000000L||pointer+count*4L>0x02040000L||
               (pointer&3)!=0||u(layout,at+6)!=0||u(layout,at+7)!=0)
                throw new IllegalStateException("Invalid native bag pocket");
            for(int previous=0;previous<p;previous++)
                if(pointer<pointers[previous]+capacities[previous]*4L&&pointers[previous]<pointer+count*4L)
                    throw new IllegalStateException("Overlapping native bag pockets");
            pointers[p]=pointer;capacities[p]=count;
            byte[] slots=bytes(pointer,count*4);
            for(int slot=0;slot<count;slot++){
                int id=half(slots,slot*4);if(id==0)continue;
                int quantity=half(slots,slot*4+2)^key;
                if(id>921||quantity<1||quantity>9999)throw new IllegalStateException("Invalid native bag item");
                ItemInfo info=item(id);
                if(info.pocket!=p+1)throw new IllegalStateException("Invalid native bag pocket item");
                result.get(p).items.add(new Item(id,quantity,info.name,info.description));
            }
        }
        if(!Arrays.equals(layout,bytes(0x0203addcL,64))||
           !Arrays.equals(savePointer,bytes(0x03005250L,4))||
           !Arrays.equals(keyBytes,bytes(save2+0xac,4)))
            throw new IllegalStateException("Native bag changed during read");
        return result;
    }
    private void gbaHeader()throws Exception {
        byte[] next=bytes(0x08000100L,256);
        if(!Arrays.equals(next,header)){header=next;descriptor=itemTable=0;itemStride=0;pocketNames=POCKETS;packedPockets=false;extendedInlineItems=false;itemInfo.clear();cloverDescriptions.clear();unboundTables=null;unboundMenuLayout=null;rogueBagLayout=null;roguePocketNames=null;dreamstoneLayout=null;eliteReduxLayout=null;crownBagLayout=null;palimpsestBagLayout=null;treGenderTable=treTextTables=treMoveTable=treContestTable=treLocationTable=null;treSpecies.clear();treExperienceTable=null;treMoveNames.clear();treAbilityNames.clear();treAbilityDescriptions.clear();treLocationNames.clear();unboundSpecies.clear();unboundMoves.clear();unboundExperience.clear();standardSpecies.clear();standardMoves.clear();}
    }
    private List<Mon> crownParty()throws Exception {
        List<CrownPartyReader.Record> records=CrownPartyReader.readRecords(this::bytes);
        if(records==null)throw new IllegalStateException("Waiting for Crown party data");
        List<Mon> result=new ArrayList<>(records.size());
        for(CrownPartyReader.Record record:records){
              Mon mon=new Mon();mon.slot=result.size();mon.species=record.species;
              mon.name=record.name;mon.level=record.level;mon.hp=record.hp;
              mon.gender=record.gender;
            mon.heldItem=record.held;
            if(record.held>0)try{mon.held=crownItem(record.held).name;}catch(Exception unavailable){}
            try{byte[] species=bytes(0x09bd18dcL+record.species*112L,112);
                int hp=u(species,0x29),attack=u(species,0x2a),defense=u(species,0x2b);
                if(hp>0)mon.maxHp=hp+hp*record.level*40/100;
                mon.attack=attack+attack*record.level*10/100;
                mon.defense=defense+defense*record.level*10/100;
                mon.speed=u(species,0x2c);
                mon.type1=u(species,0x30);mon.type2=u(species,0x31);
                long move=word(species,0x48),description=word(species,0x4c);
                if(rom(move))mon.crownMove=text(bytes(move,32),0,32);
                if(rom(description))mon.crownMoveDescription=nativeDescription(description);
                String[] roles={"DPS","Tank","Control","Support"};
                int range=u(species,0x3d),role=u(species,0x3e);
                if(range>0&&range<=12&&role<roles.length){
                    mon.crownRange=range==1?"Melee":range+" Units";
                    mon.crownRole=(u(species,0x3c)&1)==0?"Melee "+roles[role]:"Ranged "+roles[role];
                }
                int energy=u(species,0x2e),perHit=u(species,0x2f);
                if(energy>0&&perHit>0)mon.crownEnergy="Every "+((energy+perHit-1)/perHit)+" hits";
            }catch(Exception unavailable){}
            mon.shiny=record.shiny;if(mon.shiny)mon.detail="Shiny";
            gbaPortrait(mon);result.add(mon);
        }
        return result;
    }
    private String standardItemDescription(int id)throws Exception {
        String known=cloverDescriptions.get(id);if(known!=null)return known;
        if(itemStride!=44||itemTable!=0x083db028L)return "";
        byte[] row=bytes(itemTable+id*44L,44);long pointer=word(row,20);
        if(!rom(pointer))return "";
        byte[] raw=bytes(pointer,128);StringBuilder description=new StringBuilder();int start=0;
        for(int at=0;at<raw.length;at++)if(u(raw,at)==0xfe||u(raw,at)==0xff){
            if(at>start){String line=text(raw,start,at-start);if(line==null)return "";if(description.length()>0)description.append('\n');description.append(line);}
            if(u(raw,at)==0xff){known=description.toString();cloverDescriptions.put(id,known);return known;}
            start=at+1;
        }
        return "";
    }
    private void cloverDetails(Mon mon)throws Exception {
        if(header==null)gbaHeader();long table=word(header,188),movesTable=word(header,204);
        if(!rom(table)||mon.species<1||mon.species>1024)return;
        byte[] species=bytes(table+mon.species*28L,28);
        for(int stat=0;stat<6;stat++)if(u(species,stat)==0)return;
        int ratio=u(species,16);
        mon.gender=ratio==255?255:ratio==254?254:ratio==0?0:(mon.personality&255)<ratio?254:0;
        if(u(species,6)<=23&&u(species,7)<=23){mon.type1=u(species,6);mon.type2=u(species,7);}
        mon.ability=u(species,mon.abilitySlot==1&&u(species,23)!=0?23:22);
        if(!rom(movesTable))return;
        for(int index=0;index<4;index++)if(mon.moves[index]>0&&mon.moves[index]<600){
            byte[] move=bytes(movesTable+mon.moves[index]*12L,12);
            int pp=u(move,4),maximum=pp+pp*mon.ppUps[index]/5;
            if(pp>0&&pp<=64&&mon.pp[index]<=maximum)mon.maxPp[index]=maximum;
        }
    }
    private boolean palimpsestBagLayout()throws Exception {
        if(palimpsestBagLayout==null){
            palimpsestBagLayout=Arrays.equals(bytes(0x080dfae8L,32),new byte[]{-49,34,3,4,27,12,20,32,-110,0,-109,66,3,-40,-104,0,-64,24,0,1,20,48,1,75,-64,24,112,71,-56,6,53,8})
                &&Arrays.equals(bytes(0x080dfc18L,32),new byte[]{-49,34,3,4,27,12,1,32,-110,0,-109,66,4,-40,-102,0,-45,24,2,74,27,1,-104,92,112,71,-64,70,9,7,53,8})
                &&Arrays.equals(bytes(0x080df4f0L,50),new byte[]{15,73,-102,88,14,104,0,35,5,-32,1,51,27,6,27,14,4,50,-125,66,-30,-48,17,-120,-95,66,-10,-47,81,-120,55,-117,121,64,-87,66,3,-46,105,26,9,4,13,12,-19,-25,1,32,-43,-25})
                &&Arrays.equals(bytes(0x080df52cL,8),new byte[]{-52,97,0,2,80,72,0,3});
        }return palimpsestBagLayout;
    }
    private List<Pocket> palimpsestBag()throws Exception {
        if(!palimpsestBagLayout())throw new IllegalStateException("Game native bag layout unavailable");
        if(itemTable==0)resolveItems();
        byte[] savePointer=bytes(0x03004850L,4),layout=bytes(0x020061ccL,40);
        long save2=word(savePointer,0);
        if(save2<0x02000000L||save2+0x1a>0x02040000L)throw new IllegalStateException("Waiting for native bag");
        byte[] keyBytes=bytes(save2+0x18,2);int key=half(keyBytes,0);
        List<Pocket> result=new ArrayList<>();byte[][] snapshots=new byte[5][];long[] pointers=new long[5];int[] capacities=new int[5];
        for(int p=0;p<5;p++){
            Pocket pocket=new Pocket(pocketNames[p]);result.add(pocket);
            int at=p*8;long pointer=word(layout,at);int count=u(layout,at+4);
            // The game leaves locked pockets unallocated before the player receives the Bag.
            if(pointer==0&&count==0)continue;
            if(pointer<0x02000000L||pointer+count*4L>0x02040000L||(pointer&3)!=0||count==0||u(layout,at+5)!=0||u(layout,at+6)!=0||u(layout,at+7)!=0)throw new IllegalStateException("Invalid native bag pocket");
            for(int previous=0;previous<p;previous++)if(capacities[previous]>0&&pointer<pointers[previous]+capacities[previous]*4L&&pointers[previous]<pointer+count*4L)throw new IllegalStateException("Overlapping native bag pockets");
            pointers[p]=pointer;capacities[p]=count;byte[] slots=bytes(pointer,count*4);snapshots[p]=slots;
            for(int slot=0;slot<count;slot++){
                int id=half(slots,slot*4),quantity=half(slots,slot*4+2)^key;
                if(id==0){if(quantity!=0)throw new IllegalStateException("Incomplete native bag slot");continue;}
                if(id>828||quantity<1||quantity>9999)throw new IllegalStateException("Invalid native bag item");
                ItemInfo info=item(id);if(info.pocket!=p+1)throw new IllegalStateException("Invalid native bag pocket item");
                pocket.items.add(new Item(id,quantity,info.name));
            }
        }
        for(int p=0;p<5;p++)if(snapshots[p]!=null&&!Arrays.equals(snapshots[p],bytes(pointers[p],capacities[p]*4)))throw new IllegalStateException("Native bag changed during read");
        if(!Arrays.equals(layout,bytes(0x020061ccL,40))||!Arrays.equals(savePointer,bytes(0x03004850L,4))||!Arrays.equals(keyBytes,bytes(save2+0x18,2)))throw new IllegalStateException("Native bag changed during read");
        return result;
    }
    private List<Pocket> crownBag()throws Exception {
        if(crownBagLayout==null){
            // The original Crown menu counts fixed raw arrays and copies names from its own 68-byte rows.
            crownBagLayout=Arrays.equals(bytes(0x09239be8L,40),new byte[]{4,40,76,-40,39,75,-128,0,27,88,-97,70,38,75,25,0,0,32,80,49,26,-120,0,42,2,-48,1,48,0,4,0,12,4,51,-117,66,-10,-47,112,71})
                &&Arrays.equals(bytes(0x09239c8cL,24),new byte[]{-76,109,-68,9,-18,-68,3,2,64,-67,3,2,10,-69,3,2,-100,-68,3,2,-56,-71,3,2})
                &&Arrays.equals(bytes(0x09239e84L,56),new byte[]{112,-75,4,0,13,0,8,75,1,0,8,72,0,-16,20,-8,35,1,7,72,27,25,-101,0,-61,24,-103,104,40,0,5,75,0,-16,10,-8,112,-67,-64,70,-127,31,32,9,44,2,32,9,-48,109,-68,9,-123,-115,0,8})
                &&Arrays.equals(bytes(0x092039c8L,32),new byte[]{1,56,0,6,0,14,3,40,3,-40,3,75,-128,0,-64,88,112,71,2,72,-4,-25,-64,70,92,-14,-72,9,-8,-15,-72,9});
        }
        if(!crownBagLayout)throw new IllegalStateException("Game native bag layout unavailable");
        byte[] labels=bytes(0x09b8f25cL,16),slots=bytes(0x0203b9c8L,0x508);
        int[] offsets={0,0x142,0x2d4,0x326,0x378},capacities={80,100,20,20,100};
        List<Pocket> result=new ArrayList<>();
        for(int p=0;p<5;p++){
            long label=p==0?0x09b8f1f8L:word(labels,(p-1)*4);
            String name=rom(label)?text(bytes(label,24),0,24):null;
            if(name==null)throw new IllegalStateException("Game pocket label layout unavailable");
            Pocket pocket=new Pocket(name);result.add(pocket);
            for(int slot=0;slot<capacities[p];slot++){
                int at=offsets[p]+slot*4,id=half(slots,at),quantity=half(slots,at+2);
                if(id==0){if(quantity!=0)throw new IllegalStateException("Incomplete native bag slot");continue;}
                ItemInfo info=crownItem(id);
                if(quantity<1||info.pocket!=p)throw new IllegalStateException("Invalid native bag slot");
                pocket.items.add(new Item(id,quantity,info.name,crownDescription(id)));
            }
        }
        if(!Arrays.equals(slots,bytes(0x0203b9c8L,0x508)))throw new IllegalStateException("Native bag changed during read");
        return result;
    }
    private String crownDescription(int id)throws Exception {
        String known=cloverDescriptions.get(id);if(known!=null)return known;
        // Crown's 68-byte item rows keep the Bag description pointer at +12.
        known=nativeDescription(word(bytes(0x09bc6dd0L+id*68L,68),12));
        cloverDescriptions.put(id,known);return known;
    }
    private String nativeDescription(long pointer)throws Exception {
        if(!rom(pointer))return "";
        byte[] raw=bytes(pointer,128);StringBuilder description=new StringBuilder();int start=0;
        for(int at=0;at<raw.length;at++)if(u(raw,at)==0xfe||u(raw,at)==0xff){
            if(at>start){String line=text(raw,start,at-start);if(line==null)return "";if(description.length()>0)description.append('\n');description.append(line);}
            if(u(raw,at)==0xff)return description.toString();
            start=at+1;
        }
        return "";
    }
    private ItemInfo crownItem(int id)throws Exception {
        if(id<1||id>4095)throw new IllegalStateException("Invalid native item ID");
        ItemInfo known=itemInfo.get(id);if(known!=null)return known;
        byte[] row=bytes(0x09bc6dd0L+id*68L,68);long label=word(row,8);int pocket=u(row,0);
        String name=rom(label)?text(bytes(label,40),0,40):null;
        if(name==null||pocket>4||!rom(word(row,12))||!rom(word(row,60))||!rom(word(row,64)))throw new IllegalStateException("Unknown native item layout");
        known=new ItemInfo(name,pocket);itemInfo.put(id,known);return known;
    }
    private boolean eliteReduxLayout()throws Exception {
        gbaHeader();
        if(eliteReduxLayout==null){
            eliteReduxLayout=word(header,192)==0x08ab9674L
                &&Arrays.equals(bytes(0x081571d0L,36),new byte[]{6,75,0,4,0,12,-104,66,6,-40,-125,0,27,24,4,74,-37,0,-104,88,0,40,0,-47,2,72,112,71,-2,3,0,0,116,-106,-85,8})
                &&Arrays.equals(bytes(0x0815680cL,40),new byte[]{3,4,-127,32,-128,0,-124,70,6,74,17,104,26,13,98,68,82,0,-118,24,82,-120,27,3,27,15,26,65,1,32,16,64,112,71,-64,70,12,52,0,3})
                &&Arrays.equals(bytes(0x08166e1cL,64),new byte[]{-16,-75,12,75,29,104,12,75,26,120,-115,35,-101,0,-22,84,4,51,-100,70,-28,38,0,36,8,79,101,68,118,0,57,25,40,25,76,34,76,52,79,-14,87,-6,-76,66,-9,-47,-16,-68,1,-68,0,71,12,52,0,3,5,-103,3,2,8,-103,3,2});
        }return eliteReduxLayout;
    }
    private List<Mon> eliteReduxParty()throws Exception {
        if(!eliteReduxLayout())throw new IllegalStateException("Game native party layout unavailable");
        final long countAt=0x0202abd8L, partyAt=0x0202abdcL;
        int count=u(bytes(countAt,1),0);
        if(count>6)throw new IllegalStateException("Invalid native party count");
        byte[] data=count==0?new byte[0]:bytes(partyAt,count*76);
        if(u(bytes(countAt,1),0)!=count)throw new IllegalStateException("Party changed during read");
        List<?> portraits;try{portraits=portraits();}catch(Exception unavailable){portraits=Collections.emptyList();}
        List<Mon> result=new ArrayList<>();
        for(int slot=0;slot<count;slot++){
            byte[] record=Arrays.copyOfRange(data,slot*76,(slot+1)*76);
            Mon mon=new Mon();mon.slot=slot;mon.species=half(record,16);
            mon.name=GbaPokemonText.text(record,38,10);
            mon.personality=word(record,0);mon.otId=word(record,4);mon.trainerId=(int)(mon.otId&65535);
            long flags=word(record,20);
            mon.heldItem=(int)(flags&1023);mon.nature=(int)((flags>>>10)&31);
            mon.egg=((flags>>>15)&1)!=0;mon.shiny=((flags>>>26)&3)!=0;
            mon.friendship=(int)((word(record,12)>>>22)&255);
            mon.experience=(int)(word(record,8)>>>11);
            mon.status=(int)word(record,56);mon.level=u(record,60);
            mon.hp=half(record,62);mon.maxHp=half(record,64);
            mon.attack=half(record,66);mon.defense=half(record,68);
            mon.speed=half(record,70);mon.spAttack=half(record,72);mon.spDefense=half(record,74);
            mon.moves[0]=(int)(word(record,8)&2047);
            mon.moves[1]=(int)(word(record,12)&2047);
            mon.moves[2]=(int)((word(record,12)>>>11)&2047);
            mon.moves[3]=(int)((word(record,16)>>>16)&2047);
            for(int i=0;i<4;i++)mon.pp[i]=u(record,52+i);
            mon.ot=GbaPokemonText.text(record,31,7);if(mon.ot==null)mon.ot="";
            mon.identityAvailable=true;
            heldName(mon);
            mon.detail="EXP "+mon.experience+"   Friendship "+mon.friendship+"\nOT "+mon.ot+"   ID "+mon.trainerId;
            if(mon.shiny)mon.detail+="\nShiny";
            validate(mon);portrait(mon,portraits,false);gbaPortrait(mon);result.add(mon);
        }
        return result;
    }
    private List<Pocket> eliteReduxBag()throws Exception {
        if(!eliteReduxLayout())throw new IllegalStateException("Game native bag layout unavailable");
        byte[] pointer=bytes(0x0300340cL,4);long save=word(pointer,0),ownedAt=save+0x40a;
        if(save<0x02000000L||ownedAt+128>0x02040000L)throw new IllegalStateException("Invalid native bag save pointer");
        byte[] owned=bytes(ownedAt,128);
        for(byte value:owned)if(value!=0)throw new IllegalStateException("Native owned-item inventory is not supported yet");
        byte[] names=bytes(0x08efc3acL,32),categories=bytes(0x08ac3d98L,48);
        int[] expectedCounts={151,53,146,108,67,27,89,288};List<Pocket> result=new ArrayList<>();
        for(int p=0;p<8;p++){
            long label=word(names,p*4),items=word(categories,p*4);int count=half(categories,32+p*2);
            if(!rom(label)||!rom(items)||count!=expectedCounts[p])throw new IllegalStateException("Native bag categories unavailable");
            String name=text(bytes(label,24),0,24);if(name==null)throw new IllegalStateException("Game pocket label layout unavailable");
            result.add(new Pocket(name));
        }
        if(!Arrays.equals(pointer,bytes(0x0300340cL,4))||!Arrays.equals(owned,bytes(ownedAt,128)))throw new IllegalStateException("Native bag changed during read");
        return result;
    }
    private boolean dreamstoneLayout()throws Exception {
        gbaHeader();
        if(dreamstoneLayout==null){
            byte[] partyPointers=bytes(0x08163030L,8);
            dreamstoneLayout=Arrays.equals(bytes(0x081538c0L,32),new byte[]{(byte)214,34,3,4,27,12,20,32,(byte)146,0,(byte)147,66,3,(byte)210,(byte)152,0,(byte)192,24,0,1,20,48,1,75,(byte)192,24,112,71,(byte)184,(byte)246,114,8})
                &&word(partyPointers,0)==0x020320b5L&&word(partyPointers,4)==0x02032314L;
        }return dreamstoneLayout;
    }
    private List<Pocket> rogueBag()throws Exception {
        if(rogueBagLayout==null){
            rogueBagLayout=Arrays.equals(bytes(0x0812b9b0L,20),new byte[]{3,75,27,104,2,(byte)136,(byte)219,108,83,64,24,4,0,12,112,71,24,54,0,3})&&Arrays.equals(bytes(0x0812bb10L,8),new byte[]{36,101,2,2,20,54,0,3});
            if(rogueBagLayout){
                for(int id=1;id<=4;id++){
                    byte[] row=bytes(0x08b935acL+id*40L,40);
                    if(text(row,16,16)==null||u(row,35)!=5||!rom(word(row,12)))rogueBagLayout=false;
                }
                byte[] first=bytes(0x08b9dd54L,48);
                if(text(first,0,16)==null||half(first,20)!=827||u(first,27)!=2||!rom(word(first,16))||!rom(word(first,40))||!rom(word(first,44)))rogueBagLayout=false;
            }
        }
        if(!rogueBagLayout)throw new IllegalStateException("Game native bag layout unavailable");
        if(roguePocketNames==null){
            byte[] labels=bytes(0x090ea1c8L,36);String[] names=new String[9];
            for(int p=0;p<9;p++){
                long pointer=word(labels,p*4);if(!rom(pointer))throw new IllegalStateException("Game pocket labels unavailable");
                byte[] raw=bytes(pointer,32);int start=p==3&&u(raw,0)==252&&u(raw,1)==6&&u(raw,2)==7?3:0;
                names[p]=text(raw,start,raw.length-start);if(names[p]==null)throw new IllegalStateException("Game pocket label layout unavailable");
            }roguePocketNames=names;
        }
        byte[] savePointers=bytes(0x03003614L,8);long save=word(savePointers,0),save2=word(savePointers,4),base=save+0x578;
        if(save<0x02000000L||base+450*4>0x02040000L||save2<0x02000000L||save2+0x50>0x02040000L)throw new IllegalStateException("Invalid native bag save pointers");
        byte[] keyBytes=bytes(save2+0x4c,4),layout=bytes(0x02026524L,72);int key=half(keyBytes,0),used=0;
        List<Pocket> result=new ArrayList<>();
        for(int p=0;p<9;p++){
            long pointer=word(layout,p*8);int count=u(layout,p*8+4);
            if(u(layout,p*8+5)!=0||u(layout,p*8+6)!=0||u(layout,p*8+7)!=0||used+count>450||pointer!=(count==0?base:base+used*4L))throw new IllegalStateException("Native bag pockets changed");
            Pocket pocket=new Pocket(roguePocketNames[p]);result.add(pocket);
            byte[] slots=count==0?new byte[0]:bytes(pointer,count*4);
            for(int slot=0;slot<count;slot++){
                int id=half(slots,slot*4),quantity=half(slots,slot*4+2)^key;
                if(quantity<1||quantity>9999)throw new IllegalStateException("Invalid native bag quantity");
                pocket.items.add(new Item(id,quantity,rogueItem(id).name));
            }used+=count;
        }
        if(used<450&&half(bytes(base+used*4L,2),0)!=0)throw new IllegalStateException("Incomplete native bag pockets");
        if(!Arrays.equals(layout,bytes(0x02026524L,72))||!Arrays.equals(savePointers,bytes(0x03003614L,8))||!Arrays.equals(keyBytes,bytes(save2+0x4c,4)))throw new IllegalStateException("Native bag changed during read");
        return result;
    }
    private ItemInfo rogueItem(int id)throws Exception {
        if(id<1||id>=1072)throw new IllegalStateException("Invalid native item ID");ItemInfo known=itemInfo.get(id);if(known!=null)return known;
        boolean custom=id>=827&&id<=1027;byte[] row=bytes(custom?0x08b9dd54L+(id-827)*48L:0x08b935acL+id*40L,custom?48:40);
        String name=text(row,custom?0:16,16);int pocket=u(row,custom?27:35);
        if(name==null||pocket<1||pocket>9||!rom(word(row,custom?16:12))||(custom&&half(row,20)!=id))throw new IllegalStateException("Unknown native item layout");
        known=new ItemInfo(name,pocket);itemInfo.put(id,known);return known;
    }
    /* [05] Item and pocket tables */
    private void resolveItems()throws Exception {
        long at=word(header,200);
        if(game.equals("pokemon_team_rocket_edition_dragonsden")){
            at=word(header,196);
            if(at!=0x08c834f0L)throw new IllegalStateException("TRE native item table changed");
            byte[] master=bytes(at+4*44L,44),candy=bytes(at+101*44L,44);
            if(!"Master Ball".equals(text(master,0,14))||
               !"Rare Candy".equals(text(candy,0,14))||
               half(master,14)!=4||half(candy,14)!=101)
                throw new IllegalStateException("TRE native item rows changed");
            itemTable=at;itemStride=44;pocketNames=EMERALD_POCKETS;
            return;
        }
        if(game.equals("pokemon_dreamstone_mysteries")){
            if(!dreamstoneLayout())throw new IllegalStateException("Game native item table unavailable");
            at=0x0872f6b8L;
        }
        if(game.equals("pokemon_palimpsest")){
            if(!palimpsestBagLayout())throw new IllegalStateException("Game native item table unavailable");
            at=0x083506c8L;
        }
        if(!rom(at))throw new IllegalStateException("Game item table unavailable");
        if(resolvePackedItems(at))return;
        if(resolveExtendedInlineItems(at))return;
        byte[] table=bytes(at,1024);int matched=0;
        for(int stride=44;stride<=80;stride+=4){boolean valid=true;
            int balls=u(table,stride+26);valid=balls==2||balls==3;
            for(int id=1;id<=4;id++){int row=id*stride;valid&=half(table,row+14)==id&&u(table,row+26)==balls&&text(table,row,14)!=null;}
            if(valid){itemStride=stride;pocketNames=balls==2?EMERALD_POCKETS:POCKETS;matched++;}
        }
        if(matched!=1)throw new IllegalStateException("Game item table layout unavailable");itemTable=at;
    }
    private boolean resolvePackedItems(long at)throws Exception {
        long labels;int count,balls;
        if(game.equals("pokemon_heart_and_soul")&&at==0x0878af84L){labels=0x08d6bfe4L;count=6;balls=1;}
        else if(game.equals("pokemon_soulgold")&&at==0x0875208cL){labels=0x08f528c0L;count=8;balls=3;}
        else if(game.equals("pokemon_hlw")&&at==0x08632344L){labels=0x08f74290L;count=5;balls=1;}
        else if(game.equals("pokemon_wishes_of_tomorrow")&&at==0x086b06a0L){labels=0x08cfc810L;count=5;balls=1;}
        else if(game.equals("pokemon_hearth")&&at==0x086ff700L){labels=0x08cdcd58L;count=5;balls=1;}
        else return false;
        byte[] names=bytes(labels,count*4);String[] pockets=new String[count];
        for(int p=0;p<count;p++){
            long name=word(names,p*4);if(!rom(name))throw new IllegalStateException("Game pocket labels unavailable");
            pockets[p]=text(bytes(name,24),0,24);if(pockets[p]==null)throw new IllegalStateException("Game pocket label layout unavailable");
        }
        for(int id=1;id<=4;id++){
            byte[] row=bytes(at+id*44L,44);long name=word(row,20);
            if(!rom(name)||!rom(word(row,12))||!rom(word(row,36))||!rom(word(row,40))||(u(row,30)>>3)!=balls||text(bytes(name,24),0,24)==null)throw new IllegalStateException("Game item table layout unavailable");
        }
        itemTable=at;itemStride=44;pocketNames=pockets;packedPockets=true;return true;
    }
    private boolean resolveExtendedInlineItems(long at)throws Exception {
        long labels;int count,stride,balls,nameAt,nameSize,pocketAt,descriptionAt;
        long[] labelPointers=null;
        if(game.equals("pokemon_lazarus")&&at==0x08868548L){labels=0x08cf3100L;count=5;stride=80;balls=2;nameAt=20;nameSize=40;pocketAt=65;descriptionAt=12;}
        else if(game.equals("pokemon_palimpsest")&&at==0x083506c8L){labels=0x08ca3adcL;count=5;stride=80;balls=2;nameAt=20;nameSize=40;pocketAt=65;descriptionAt=12;}
        else if(game.equals("mariomon")&&at==0x0880c8dcL){labels=0x088855bcL;count=6;stride=40;balls=3;nameAt=0;nameSize=14;pocketAt=25;descriptionAt=20;}
        else if(game.equals("pokemon_dreamstone_mysteries")&&at==0x0872f6b8L){labels=0;count=7;stride=80;balls=4;nameAt=20;nameSize=40;pocketAt=65;descriptionAt=12;labelPointers=new long[]{0x08e99d78L,0x08e99d40L,0x08e99d38L,0x08e99d60L,0x08e99d4cL,0x08e99d54L,0x08e99d6cL};}
        else if(game.equals("pokemon_emerald_seaglass")&&at==0x0867e768L){
            if(!Arrays.equals(bytes(0x0814deb8L,32),new byte[]{-49,34,3,4,27,12,20,32,-110,0,-109,66,2,-46,64,48,88,67,20,48,1,75,-64,24,112,71,-64,70,104,-25,103,8}))throw new IllegalStateException("Game native item getter unavailable");
            labels=0x089619dcL;count=5;stride=84;balls=2;nameAt=20;nameSize=40;pocketAt=65;descriptionAt=12;
        }
        else return false;
        for(int id=1;id<=4;id++){
            byte[] row=bytes(at+id*stride,stride);
            if(text(row,nameAt,nameSize)==null||u(row,pocketAt)!=balls||!rom(word(row,descriptionAt)))throw new IllegalStateException("Game item table layout unavailable");
            if(stride>=80&&(!rom(word(row,72))||!rom(word(row,76))))throw new IllegalStateException("Game item artwork layout unavailable");
        }
        byte[] names=labelPointers==null?bytes(labels,count*4):null;String[] pockets=new String[count];
        for(int p=0;p<count;p++){
            long name=labelPointers==null?word(names,p*4):labelPointers[p];if(!rom(name))throw new IllegalStateException("Game pocket labels unavailable");
            pockets[p]=text(bytes(name,24),0,24);if(pockets[p]==null)throw new IllegalStateException("Game pocket label layout unavailable");
        }
        itemTable=at;itemStride=stride;pocketNames=pockets;extendedInlineItems=true;inlineNameOffset=nameAt;inlineNameLength=nameSize;inlinePocketOffset=pocketAt;inlineDescriptionOffset=descriptionAt;return true;
    }
    private ItemInfo item(int id)throws Exception {
        if(id<1||id>4095)throw new IllegalStateException("Invalid item ID");ItemInfo known=itemInfo.get(id);if(known!=null)return known;
        byte[] row=bytes(itemTable+(long)id*itemStride,itemStride);
        if(game.equals("pokemon_team_rocket_edition_dragonsden")){
            String name=text(row,0,14);int pocket=u(row,26);
            if(name==null||pocket<1||pocket>8)throw new IllegalStateException("Unknown TRE native item");
            String description="";long at=word(row,20);
            if(rom(at))try{description=treDescription(bytes(at,160));}catch(Exception unavailable){}
            known=new ItemInfo(name,pocket,description);itemInfo.put(id,known);return known;
        }
        if(extendedInlineItems){
            String name=text(row,inlineNameOffset,inlineNameLength);int pocket=u(row,inlinePocketOffset);
            if(name==null||pocket<1||pocket>pocketNames.length||!rom(word(row,inlineDescriptionOffset)))throw new IllegalStateException("Unknown game item layout");
            known=new ItemInfo(name,pocket);itemInfo.put(id,known);return known;
        }
        if(packedPockets){
            long pointer=word(row,20);int pocket=u(row,30)>>3;String name=rom(pointer)?text(bytes(pointer,24),0,24):null;
            if(name==null||pocket>=pocketNames.length||!rom(word(row,12)))throw new IllegalStateException("Unknown game item layout");
            known=new ItemInfo(name,pocket);itemInfo.put(id,known);return known;
        }
        String name=text(row,0,14);int pocket=u(row,26);
        int nativeId=half(row,14);
        boolean customKey=game.equals("pokemon_elysium_part_b")&&itemTable==0x083db028L&&itemStride==44&&nativeId==0&&pocket==2&&(id==226||id==347||id==348)&&rom(word(row,20));
        boolean unboundAlias=game.equals("pokemon_unbound")&&itemTable==0x08876200L&&itemStride==44&&nativeId>0&&nativeId<=728;
        if((nativeId!=id&&!customKey&&!unboundAlias)||name==null||pocket<1||pocket>5)throw new IllegalStateException("Unknown game item layout");
        known=new ItemInfo(name,pocket);itemInfo.put(id,known);return known;
    }
    private void resolvePockets()throws Exception {
        byte[] memory=new byte[0x40000];for(int at=0;at<memory.length;at+=0x4000)System.arraycopy(bytes(0x02000000L+at,0x4000),0,memory,at,0x4000);
        int count=pocketNames.length;List<Long> matches=new ArrayList<>();long[] pointers=new long[count];int[] capacities=new int[count];
        for(int at=0;at+count*8<=memory.length;at+=4)if(pocketLayout(memory,at,pointers,capacities)){
            boolean valid=true;Integer key=null;int empty=0;
            for(int p=0;p<count&&valid;p++)for(int slot=0;slot<capacities[p]&&valid;slot++){
                int offset=(int)(pointers[p]-0x02000000L)+slot*4,id=half(memory,offset),quantity=half(memory,offset+2);
                if(id==0){if(key!=null&&key!=quantity)valid=false;key=quantity;empty++;}
                else try{if(item(id).pocket!=p+(packedPockets?0:1))valid=false;}catch(Exception invalid){valid=false;}
            }
            if(valid&&empty>=2)matches.add(0x02000000L+at);
        }
        if(matches.size()!=1)throw new IllegalStateException("Waiting for native bag pockets");descriptor=matches.get(0);
    }
    private boolean pocketLayout(byte[] memory,int at,long[] pointers,int[] capacities){
        if(!packedPockets)return pockets(memory,at,pointers,capacities);
        for(int p=0;p<pointers.length;p++){
            pointers[p]=word(memory,at+p*8);int packed=half(memory,at+p*8+4);capacities[p]=packed&1023;
            if((packed>>10)!=p||capacities[p]<1||u(memory,at+p*8+6)!=0||u(memory,at+p*8+7)!=0||pointers[p]<0x02000000L||pointers[p]+capacities[p]*4>0x02040000L||(pointers[p]&3)!=0)return false;
            for(int previous=0;previous<p;previous++)if(pointers[p]<pointers[previous]+capacities[previous]*4&&pointers[previous]<pointers[p]+capacities[p]*4)return false;
        }return true;
    }
    static boolean pockets(byte[] memory,int at,long[] pointers,int[] capacities){
        for(int p=0;p<pointers.length;p++){
            pointers[p]=word(memory,at+p*8);capacities[p]=half(memory,at+p*8+4);
            if(capacities[p]<1||capacities[p]>4096||u(memory,at+p*8+6)!=0||u(memory,at+p*8+7)!=0||pointers[p]<0x02000000L||pointers[p]+capacities[p]*4>0x02040000L||(pointers[p]&3)!=0)return false;
            for(int previous=0;previous<p;previous++)if(pointers[p]<pointers[previous]+capacities[previous]*4&&pointers[previous]<pointers[p]+capacities[p]*4)return false;
        }return true;
    }
    /* [06] Crystal inventory and binary decoding */
    private List<Pocket> crystalBag(byte[] ram)throws Exception {
        List<Pocket> result=new ArrayList<>();
        result.add(crystalPocket("Items",ram,0x892,20,false));
        result.add(crystalPocket("Poké Balls",ram,0x8d7,12,false));result.add(crystalPocket("Key Items",ram,0x8bc,25,true));
        Pocket tms=new Pocket("TM / HM");result.add(tms);
        for(int i=0;i<57;i++){int quantity=u(ram,0x859+i);if(quantity==0)continue;int id=0xbf+i+(i>=4?1:0)+(i>=28?1:0);tms.items.add(new Item(id,quantity,String.format(java.util.Locale.US,i<50?"TM%02d":"HM%02d",i<50?i+1:i-49)));}
        return result;
    }
    private Pocket crystalPocket(String name,byte[] ram,int at,int capacity,boolean keys)throws Exception {
        int count=u(ram,at);if(count>capacity||u(ram,at+1+count*(keys?1:2))!=255)throw new IllegalStateException("Incomplete bag pocket");Pocket pocket=new Pocket(name);
        for(int i=0;i<count;i++){int offset=at+1+i*(keys?1:2),id=u(ram,offset),quantity=keys?1:u(ram,offset+1);if(id==0||id==255||quantity<1)throw new IllegalStateException("Invalid bag item");pocket.items.add(new Item(id,quantity,crystalName(id)));}return pocket;
    }
    private String crystalName(int id)throws Exception {
        if(crystalItems==null)try(InputStream input=context.getAssets().open("games/"+game+"/maps/items.json")){ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] buffer=new byte[4096];for(int n;(n=input.read(buffer))!=-1;)out.write(buffer,0,n);crystalItems=new JSONObject(new String(out.toByteArray(),"UTF-8"));}
        String name=crystalItems.optString(Integer.toString(id),"");if(name.isEmpty())throw new IllegalStateException("Unknown cartridge item");return name;
    }
    static String crystalText(byte[] data,int at,int length){StringBuilder out=new StringBuilder();for(int i=0;i<length;i++){int c=u(data,at+i);if(c==0x50)break;if(c>=0x80&&c<=0x99)out.append((char)('A'+c-0x80));else if(c>=0xa0&&c<=0xb9)out.append((char)('a'+c-0xa0));else if(c>=0xf6)out.append((char)('0'+c-0xf6));else if(c==0x7f)out.append(' ');else if(c==0xe8)out.append('.');else if(c==0xe3)out.append('-');else if(c==0xe0)out.append('\'');else if(c==0xef)out.append('♂');else if(c==0xf5)out.append('♀');}return out.toString().trim();}
    static String text(byte[] data,int at,int length){return GbaPokemonText.text(data,at,length);}
    static int u(byte[] data,int at){return at>=0&&at<data.length?data[at]&255:0;}
    static int half(byte[] data,int at){return u(data,at)|(u(data,at+1)<<8);}
    static int big(byte[] data,int at){return (u(data,at)<<8)|u(data,at+1);}
    static long word(byte[] data,int at){return (half(data,at)&65535L)|((half(data,at+2)&65535L)<<16);}
    static boolean rom(long at){return at>=0x08000000L&&at<0x0a000000L;}
    private static String treDescription(byte[] raw){
        StringBuilder value=new StringBuilder();
        for(int index=0;index<raw.length;index++){
            int code=raw[index]&255;
            if(code==255)break;
            if(code==0){value.append(' ');continue;}
            if(code==254){value.append(' ');continue;}
            if(code==253||code==252)break;
            String letter=GbaPokemonText.text(new byte[]{raw[index],(byte)255},0,2);
            if(letter==null)return "";
            value.append(letter);
        }
        return value.toString().trim().replaceAll(" +"," ");
    }
    private static final class ItemInfo {final String name,description;final int pocket;ItemInfo(String name,int pocket){this(name,pocket,"");}ItemInfo(String name,int pocket,String description){this.name=name;this.pocket=pocket;this.description=description;}}
}
