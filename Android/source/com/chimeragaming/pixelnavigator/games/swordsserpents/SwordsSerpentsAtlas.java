package com.chimeragaming.pixelnavigator.games.swordsserpents;

import android.content.Context;
import android.graphics.*;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.*;
import java.security.MessageDigest;
import java.util.*;
import org.json.*;

/** Load maps, first-match events, items, locks and enemy artwork from game data. */
public final class SwordsSerpentsAtlas {
 public static final String GAME_ID="swords_and_serpents_nes";
 public static final class Event {
  public final int level,x,y,type,itemId,claimAddress,claimMask,lockAddress;
  public final int[] parameters,destination;
  public final String name,text;
  Event(int floor,JSONObject raw)throws Exception{level=floor;x=raw.getInt("x");y=raw.getInt("y");type=raw.getInt("type");name=raw.getString("name");text=raw.optString("text","");itemId=raw.optInt("itemId",-1);claimAddress=raw.optInt("claimAddress",-1);claimMask=raw.optInt("claimMask",0);lockAddress=raw.optInt("lockAddress",-1);parameters=ints(raw.getJSONArray("parameters"));destination=raw.has("destination")?ints(raw.getJSONArray("destination")):new int[0];if(x<0||x>15||y<0||y>15||type<0||type>24)throw new IOException("Original event bounds");}
  public boolean visible(SwordsSerpentsState.Snapshot s){if(s==null||s.level!=level)return false;if(claimAddress>=0&&s.claimed(claimAddress,claimMask))return false;if(type==5&&itemId>=0&&s.owns(itemId))return false;if(type==10&&s.flag(lockAddress)==255)return false;if(type==20&&s.owns(51))return false;return true;}
  public boolean item(){return type==5||type==6||type==20;}
  public boolean danger(){return type==7||type==11||type==22;}
  public String code(){if(type==4)return destination[0]<level?"U":destination[0]>level?"D":"S";if(type==2||type==3||type==16||type==21||type==24)return"T";if(item())return"I";if(danger())return"!";if(type==8)return"A";if(type==9||type==14)return"H";if(type==13)return"F";if(type==10||type==12)return"K";if(type==0||type==1)return"?";return"Q";}
  public String title(){if(type==4)return destination[0]<level?"Stairs up":destination[0]>level?"Stairs down":"Stairway";return name;}
  public String detail(SwordsSerpentsState.Snapshot s){
   if(type==2||type==3||type==4||type==21)return arrival(destination)+(type==4?"\nPress A in the game to continue, or B to stay here.":"");
   if(type==16)return"Facing "+compass(parameters[0])+": "+arrival(new int[]{parameters[1],parameters[2],parameters[3]})+"\nFacing "+compass(parameters[4])+": "+arrival(new int[]{parameters[5],parameters[6],parameters[7]});
   if(type==5)return itemId<0?"Gold can be found here.":"The item is given to the first party member with an empty inventory slot. It remains available if all inventories are full. Carrying this item already prevents another copy.";
   if(type==6)return"Learn "+name+". The native event records the discovery even when the party has no magician.";
   if(type==7)return(parameters[0]==255?"A native fixed encounter with a randomly selected enemy type.":"A fixed native encounter.")+"\nEnemy count: "+parameters[1]+". The marker follows the game's own encounter flag.";
   if(type==11)return text+"\n\nNative damage value: "+parameters[1]+" per party member. This hazard repeats.";
   if(type==10)return"Unlocks a door. The marker disappears when its native lock flag is fully open.";
   if(type==12)return"Native lock sequence switch. Current lock state: "+s.flag(lockAddress)+".";
   if(type==13)return"MAGIC FOUNTAIN!\nMAGICIANS MAY DRINK AND...\nThe first visit is dry. Returning restores magicians' spell points.";
   if(type==14)return"BRING ME THE BLACK CRYSTAL!";
   if(type==15)return"THERE'S A SHORT POLE IN THE SAND HERE!";
   if(type==17)return s.rewardVisits==0?"First visit: 1,000 experience.":s.rewardVisits==1?"The next visit gives a warning and transports the party away.":"Further visits take 1,000 experience and transport the party away.";
   if(type==19)return"RETURN WHEN YOU HAVE ALL OF THE RUBY TREASURES.\nThe native event counts seven carried Ruby treasures.";
   if(type==20)return"Turn left or right seven times to discover the RUBY SWORD and open its lock.\nCurrent turn count: "+s.spinProgress+" / 7.";
   if(type==23)return"BACK! / FORTH!\nNative pole sequence: back, forth, forth, back.\nCurrent sequence progress: "+s.poleProgress+" / 4.";
   if(type==24)return"This native teleporter requires facing west after the previous position (15, 3).";
   if(type==22)return"The native final encounter.";
   if(!text.isEmpty())return text;
   return type==8?"WELCOME TO THE ARMORY!":type==9?"Native temple service.":name;
  }
 }
 public static final class Enemy {
  public final int id,model,palette,maxHp;public final byte[] nativeRecord;
  Enemy(JSONObject row)throws Exception{id=row.getInt("id");model=row.getInt("model");palette=row.getInt("palette");maxHp=row.getInt("hp");int[] v=ints(row.getJSONArray("bytes"));if(v.length!=16||model<2||model>28||palette>3||maxHp<1)throw new IOException("Native enemy identity");nativeRecord=new byte[16];for(int i=0;i<16;i++)nativeRecord[i]=(byte)v[i];}
 }
 public final List<Event>[] events;
 public final Map<Integer,Enemy>[] enemies;
 public final boolean[] wraps=new boolean[16];
 final byte[] cells;final int[] behavior;final List<int[]> locks=new ArrayList<>();final Map<String,Bitmap> artwork=new HashMap<>();
 @SuppressWarnings("unchecked") public SwordsSerpentsAtlas(Context context)throws Exception{
  events=(List<Event>[])new List<?>[16];enemies=(Map<Integer,Enemy>[])new Map<?,?>[16];cells=data(context,"maps/mazes.bin",8192);if(cells.length!=8192||!hex(MessageDigest.getInstance("SHA-256").digest(cells)).equals("3c6a99138aa00ca5e81a0fc70c6e5db80f051ab27d22d6e83542e42c04828425"))throw new IOException("Original maze mismatch");
  JSONObject maps=json(context,"maps/catalog.json",262144);if(!GAME_ID.equals(maps.getString("game"))||maps.getInt("width")!=16||maps.getInt("height")!=16||maps.getInt("bytesPerLevel")!=512)throw new IOException("Original map catalog");behavior=ints(maps.getJSONArray("boundaryBehavior"));if(behavior.length!=16)throw new IOException("Native boundary table");JSONArray levels=maps.getJSONArray("levels");if(levels.length()!=16)throw new IOException("Original level count");for(int i=0;i<16;i++){JSONObject l=levels.getJSONObject(i);if(l.getInt("id")!=i)throw new IOException("Level identity");wraps[i]=l.getBoolean("wraps");events[i]=new ArrayList<>();enemies[i]=new HashMap<>();}
  levels=json(context,"maps/events.json",2097152).getJSONArray("levels");int total=0;if(levels.length()!=16)throw new IOException("Event level count");for(int i=0;i<16;i++){JSONObject floor=levels.getJSONObject(i);if(floor.getInt("id")!=i)throw new IOException("Event identity");JSONArray entries=floor.getJSONArray("events");Set<Integer> used=new HashSet<>();for(int j=0;j<entries.length();j++){Event e=new Event(i,entries.getJSONObject(j));if(!used.add(e.y*16+e.x))throw new IOException("Shadowed event");events[i].add(e);total++;}}if(total!=866)throw new IOException("Native event coverage");
  JSONArray doors=json(context,"maps/items.json",262144).getJSONArray("lockedDoors");for(int i=0;i<doors.length();i++){JSONObject d=doors.getJSONObject(i);locks.add(new int[]{d.getInt("level"),d.getInt("x"),d.getInt("y"),d.getInt("facing"),d.getInt("flagAddress")});}if(locks.size()!=15)throw new IOException("Native lock coverage");
  levels=json(context,"battle/enemies.json",262144).getJSONArray("levels");total=0;for(int i=0;i<16;i++){JSONObject floor=levels.getJSONObject(i);if(floor.getInt("level")!=i)throw new IOException("Enemy level identity");JSONArray entries=floor.getJSONArray("enemies");for(int j=0;j<entries.length();j++){Enemy e=new Enemy(entries.getJSONObject(j));enemies[i].put(e.id,e);total++;}}if(total!=83)throw new IOException("Native enemy coverage");
  JSONArray images=json(context,"battle/art.json",524288).getJSONArray("rows");BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;for(int i=0;i<images.length();i++){JSONObject row=images.getJSONObject(i);String name=row.getString("file");if(!name.matches("[0-9]{3}-[0-3]\\.png"))throw new IOException("Native artwork path");byte[] b=data(context,"battle/"+name,131072);if(!hex(MessageDigest.getInstance("SHA-256").digest(b)).equals(row.getString("sha256")))throw new IOException("Native artwork mismatch");Bitmap image=BitmapFactory.decodeByteArray(b,0,b.length,options);if(image==null||image.getWidth()>256||image.getHeight()>240)throw new IOException("Native artwork bounds");artwork.put(row.getInt("model")+"-"+row.getInt("variant"),image);}if(artwork.size()!=35)throw new IOException("Native artwork coverage");
 }
 public int boundary(int level,int x,int y,int facing){if(level<0||level>15||x<0||x>15||y<0||y>15||facing<0||facing>3)throw new IllegalArgumentException("Native maze coordinate");int value=cells[level*512+(y*16+x)*2+facing/2]&255;return facing%2==0?value>>>4:value&15;}
 public int boundaryBehavior(int value){return behavior[value&15];}
 public boolean locked(SwordsSerpentsState.Snapshot s,int x,int y,int facing){for(int[] row:locks)if(row[0]==s.level&&row[1]==x&&row[2]==y&&row[3]==facing)return s.flag(row[4])!=255;return true;}
 public Enemy enemy(SwordsSerpentsState.Snapshot s){return enemies[s.level].get(s.enemyType);}
 public Bitmap art(Enemy e){return e==null?null:artwork.get(e.model+"-"+e.palette);}
 static String arrival(int[] d){return"To level "+(d[0]+1)+" ("+d[1]+", "+d[2]+").";}
 static String compass(int f){return f==0?"north":f==1?"east":f==2?"south":"west";}
 static int[] ints(JSONArray a)throws Exception{int[] v=new int[a.length()];for(int i=0;i<v.length;i++)v[i]=a.getInt(i);return v;}
 static String hex(byte[] b){StringBuilder s=new StringBuilder();for(byte v:b)s.append(String.format(java.util.Locale.ROOT,"%02x",v&255));return s.toString();}
 static JSONObject json(Context c,String path,int limit)throws Exception{return new JSONObject(new String(data(c,path,limit),"UTF-8"));}
 static byte[] data(Context c,String path,int limit)throws Exception{try(InputStream in=GameAssetOpener.open(c.getAssets(),"games/"+GAME_ID+"/"+path);ByteArrayOutputStream out=new ByteArrayOutputStream()){byte[] b=new byte[4096];int n;while((n=in.read(b))!=-1){if(out.size()+n>limit)throw new IOException("Native asset size");out.write(b,0,n);}return out.toByteArray();}}
}
