import java.lang.reflect.*;
import java.util.*;
import org.json.JSONObject;

/** Bounded give/take round trip in the current ordinary field, with exact readback. */
public final class MonomythLiveActionsAudit {
    static final String BASE="com.chimeragaming.pixelnavigator.ui.";
    static Object client,actions;static int checks;
    static final int[] OFFSETS={0x49c,0x564,0x6f4,0x62c,0x85c,0x948,0x7bc,0xa3c},CAPACITY={50,50,50,50,59,61,40,30};
    static final class NoOwnedItem extends IllegalStateException {NoOwnedItem(){super("No owned ordinary holdable stack is available for this reversible check today.");}}
    static void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
    static byte[] read(long at,int length)throws Exception {byte[] data=(byte[])client.getClass().getMethod("read",long.class,int.class).invoke(client,at,length);check(data!=null&&data.length==length,"Fresh live memory");return data;}
    static int half(byte[] data,int at){return(data[at]&255)|((data[at+1]&255)<<8);}
    static long word(byte[] data,int at){return(half(data,at)&65535L)|((half(data,at+2)&65535L)<<16);}
    static Object field(Object target,String name)throws Exception{return target.getClass().getField(name).get(target);}
    static void set(Object target,String name,Object value)throws Exception{target.getClass().getField(name).set(target,value);}
    static Object mon(byte[] raw)throws Exception {
        Class<?> codec=Class.forName(BASE+"MonomythPokemonCodec");Object record=codec.getMethod("decode",byte[].class).invoke(null,(Object)raw);check(record!=null,"Native record checksum");
        Object mon=Class.forName(BASE+"PokemonRamReader$Mon").getConstructor().newInstance();set(mon,"slot",0);set(mon,"species",field(record,"species"));set(mon,"level",field(record,"level"));set(mon,"personality",field(record,"personality"));set(mon,"otId",field(record,"otId"));set(mon,"nativeRecord",raw.clone());
        Object details=codec.getMethod("details",byte[].class,int.class).invoke(null,raw,((Number)field(record,"species")).intValue());
        for(String name:new String[]{"heldItem","egg"})set(mon,name,field(details,name));
        for(String name:new String[]{"moves","pp","ppUps"})System.arraycopy((int[])field(details,name),0,(int[])field(mon,name),0,4);
        return mon;
    }
    static String apply(String action,Object mon,int item)throws Exception {return apply(action,mon,item,0,0);}
    static String apply(String action,Object mon,int item,int first,int second)throws Exception {
        try{return(String)actions.getClass().getMethod("apply",String.class,Class.forName(BASE+"PokemonRamReader$Mon"),int.class,int.class,int.class).invoke(actions,action,mon,item,first,second);}
        catch(InvocationTargetException error){throw new Exception(error.getCause());}
    }
    static void fieldStill(byte[] pointers,byte[] position)throws Exception {
        check(Arrays.equals(pointers,read(0x03001240L,8)),"Native save pointers unchanged");
        byte[] main=read(0x02020600L,40),script=read(0x0203bf64L,4);
        check(word(main,24)==0x08076971L&&word(main,28)==0x08076c7dL&&(main[1]&0x22)==0&&script[0]==2&&script[3]==0,"Game stayed in its ordinary field; no menu or battle");
        check(Arrays.equals(position,read(word(pointers,0)+4,6)),"Native player position unchanged");
    }
    static int occupied(byte[] inventory,int pocket,int key) {
        boolean empty=false;int count=0;for(int n=0;n<CAPACITY[pocket];n++){int at=OFFSETS[pocket]-0x49a+n*4,id=half(inventory,at),quantity=half(inventory,at+2)^key;
            if(id==0){if(quantity!=0)return -1;empty=true;}else{if(empty||id>446||quantity<1||quantity>(pocket==5?999:99))return -1;count++;}}
        return count;
    }
    static int[] heldItemCandidate(byte[] inventory,int key)throws Exception {
        Map<Integer,int[]> first=new LinkedHashMap<>();Map<Integer,Integer> occurrences=new HashMap<>();
        for(int p=0;p<8;p++)for(int n=0;n<CAPACITY[p];n++){int at=OFFSETS[p]-0x49a+n*4,id=half(inventory,at),quantity=half(inventory,at+2)^key;if(id>0&&id<=446){occurrences.put(id,occurrences.getOrDefault(id,0)+1);if(!first.containsKey(id))first.put(id,new int[]{id,quantity,p,n});}}
        List<int[]> candidates=new ArrayList<>(first.values());candidates.sort(Comparator.comparingInt(row->row[0]==32?0:row[0]==4?1:row[0]>=133&&row[0]<=193?2:3));
        for(int pass=0;pass<2;pass++)for(int[] row:candidates){if(pass==0?row[1]<2:row[1]!=1||occurrences.get(row[0])!=1)continue;if(occupied(inventory,row[2],key)<0)continue;byte[] info=read(0x089f15ccL+row[0]*32L,32);int flags=info[3]&255,pocket=flags>>>3;if(pocket<1||pocket>8||pocket==5||pocket==7||(flags&2)!=0)continue;return row;}
        return null;
    }
    static byte[] expectedSingleStackReturn(byte[] inventory,int key,int[] candidate) {
        int pocket=candidate[2],row=candidate[3],count=occupied(inventory,pocket,key),at=OFFSETS[pocket]-0x49a;
        if(candidate[1]!=1||count<1||row<0||row>=count||half(inventory,at+row*4)!=candidate[0]||(half(inventory,at+row*4+2)^key)!=1)throw new IllegalStateException("Original single stack changed.");
        byte[] result=inventory.clone();if(row<count-1)System.arraycopy(inventory,at+(row+1)*4,result,at+row*4,(count-row-1)*4);System.arraycopy(inventory,at+row*4,result,at+(count-1)*4,4);return result;
    }
    public static void main(String[] args)throws Exception {
        client=Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient").getConstructor().newInstance();
        JSONObject report=new JSONObject();int requestedActions=0;try{
            actions=Class.forName(BASE+"MonomythRamActions").getMethod("withClient",Object.class).invoke(null,client);
            byte[] pointers=read(0x03001240L,8);long save=word(pointers,0),save2=word(pointers,4);check(save>=0x02000000L&&save+0x3c10<=0x02040000L,"Native save range");
            byte[] position=read(save+4,6);fieldStill(pointers,position);int partyCount=read(0x02025905L,1)[0]&255;check(partyCount>0&&partyCount<=6,"Current native party exists");
            byte[] entirePartyBefore=read(0x02025908L,600),before=Arrays.copyOfRange(entirePartyBefore,0,100),inventory=read(save+0x49a,0x67e),register=read(save+0x3b58,14);Object expected=mon(before);
            check(((Number)field(expected,"heldItem")).intValue()==0,"Current member has no held item before test");
            byte[] keyBytes=read(save2+0x40,4);int key=half(keyBytes,0);int[] candidate=heldItemCandidate(inventory,key);if(candidate==null)throw new NoOwnedItem();check(true,"Owned ordinary holdable stack selected without creating an item");int item=candidate[0];
            report.put("itemId",item).put("firstStackQuantityBefore",candidate[1]).put("sourcePocketIndex",candidate[2]).put("originalVisibleRow",candidate[3]).put("partyCount",partyCount);
            requestedActions++;report.put("give",apply("give",expected,item));byte[] given=read(0x02025908L,100);Object held=mon(given);check(((Number)field(held,"heldItem")).intValue()==item,"Actual native selected held item changed without opening a game menu");fieldStill(pointers,position);
            requestedActions++;report.put("take",apply("take",held,0));check(Arrays.equals(before,read(0x02025908L,100)),"Entire original native member record restored by Take");
            check(Arrays.equals(entirePartyBefore,read(0x02025908L,600)),"All 600 native party bytes restored and other members unchanged");check((read(0x02025905L,1)[0]&255)==partyCount,"Native party count unchanged");
            byte[] returnedInventory=read(save+0x49a,0x67e);boolean reordered=false;
            if(!Arrays.equals(inventory,returnedInventory)){
                check(candidate[1]==1,"Only a unique single stack can require a final reorder");check(Arrays.equals(expectedSingleStackReturn(inventory,key,candidate),returnedInventory),"Entire inventory exactly matches the native remove-and-append permutation");
                check(Arrays.equals(register,read(save+0x3b58,14)),"Registered items unchanged before optional reorder");check(Arrays.equals(keyBytes,read(save2+0x40,4)),"Native inventory key unchanged before optional reorder");fieldStill(pointers,position);
                int newRow=occupied(returnedInventory,candidate[2],key)-1;check(newRow>candidate[3],"Returned sole stack moved only to the end of its original pouch");
                requestedActions++;report.put("restoreOrder",apply("bag_move",null,item,(1<<16)|newRow,candidate[3]));reordered=true;
            }
            check(Arrays.equals(entirePartyBefore,read(0x02025908L,600)),"Entire party unchanged through optional reorder");check(Arrays.equals(keyBytes,read(save2+0x40,4)),"Native inventory key unchanged");check(requestedActions>=2&&requestedActions<=3,"Bounded two or three semantic actions");report.put("singleStackReordered",reordered);
            check(Arrays.equals(inventory,read(save+0x49a,0x67e)),"Entire original native inventory and Free Space restored after Give/Take/reorder");check(Arrays.equals(register,read(save+0x3b58,14)),"Native registered items unchanged");fieldStill(pointers,position);
            report.put("passed",true).put("checks",checks).put("gameMenuOpened",false).put("actualRequestedActions",requestedActions).put("entirePartyMemberAndInventoryRestored",true);
        }catch(Throwable error){if(error instanceof NoOwnedItem)report.put("unavailable",true).put("reason",error.getMessage());report.put("passed",false).put("checks",checks).put("error",error.toString()).put("actualRequestedActions",requestedActions);
        }finally{if(actions!=null)try{actions.getClass().getMethod("close").invoke(actions);}catch(Exception ignored){}try{client.getClass().getMethod("close").invoke(client);}catch(Exception ignored){}}
        System.out.println(report.toString());
    }
}
