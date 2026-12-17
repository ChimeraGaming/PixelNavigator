package com.chimeragaming.pixelnavigator.games.dragonquestv;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.*;
import java.security.MessageDigest;
import java.util.*;
import org.json.*;

/** Original PS2 scene files from the installed, verified map package. */
final class DragonQuestVAtlas implements DragonQuestVActors.Models,DragonQuestVScenePainter.Textures {
 static final String BASE="games/dragon_quest_v_ps2/maps/";
 final Context context;final JSONObject textures;final JSONObject geometryInstances,framingInstances,materialBlends,subtractiveMaterials,framebufferOnlyMaterials,paletteScenes;final String[] itemNames;JSONObject actorEntries=new JSONObject(),variantEntries=new JSONObject();final Map<String,DragonQuestVActorModel> actorModels=new HashMap<>();final Map<String,List<JSONObject>> entries=new HashMap<>();
 final Map<String,DragonQuestVScene> loaded=new LinkedHashMap<String,DragonQuestVScene>(4,.75f,true){@Override protected boolean removeEldestEntry(Map.Entry<String,DragonQuestVScene> entry){return size()>8;}};
 DragonQuestVAtlas(Context context)throws Exception{
  this.context=context;JSONObject catalog=new JSONObject(new String(bytes("catalog-r12.json",16777216),"UTF-8"));
  if(!"DQ5S".equals(catalog.getString("format"))||catalog.getInt("version")!=1)throw new IOException("Unsupported DQ5 map package");
  JSONObject names=new JSONObject(new String(bytes("item_names.json",1048576),"UTF-8"));if(names.getInt("version")!=1)throw new IOException("Native item label version");JSONArray labels=names.getJSONArray("names");if(labels.length()!=260)throw new IOException("Native item label count");itemNames=new String[labels.length()];for(int i=0;i<itemNames.length;i++){itemNames[i]=labels.getString(i);if(itemNames[i].isEmpty()||itemNames[i].length()>48)throw new IOException("Native item label");}

  JSONObject bindings=new JSONObject(new String(bytes("scene_bindings-r12.json",4194304),"UTF-8"));if(bindings.getInt("version")!=1)throw new IOException("Native binding version");geometryInstances=bindings.getJSONObject("geometryInstanceNames");framingInstances=bindings.optJSONObject("framingInstances");JSONObject blends=new JSONObject(new String(bytes("material_blends-r12.json",4194304),"UTF-8"));if(blends.getInt("version")!=1)throw new IOException("Native blend version");materialBlends=blends.getJSONObject("additive");subtractiveMaterials=blends.optJSONObject("subtractive");JSONObject actors=new JSONObject(new String(bytes("actors/catalog-r10.json",4194304),"UTF-8"));actorEntries=actors.getJSONObject("models");JSONObject nativeVariants=actors.optJSONObject("variants");if(nativeVariants!=null)variantEntries=nativeVariants;
  JSONObject tests=new JSONObject(new String(bytes("material_tests-r13.json",4194304),"UTF-8"));if(tests.getInt("version")!=1||tests.getInt("cutoutTest")!=0x5003d||tests.getInt("framebufferOnlyTest")!=0x51001)throw new IOException("Native material test version");framebufferOnlyMaterials=tests.getJSONObject("framebufferOnly");
  JSONObject palettes=new JSONObject(new String(bytes("palette_indices/catalog-r14.json",4194304),"UTF-8"));if(palettes.getInt("version")!=1)throw new IOException("Native palette catalog version");paletteScenes=palettes.getJSONObject("scenes");
  textures=catalog.getJSONObject("textures");JSONObject extra=actors.optJSONObject("textures");if(extra!=null){Iterator<String> keys=extra.keys();while(keys.hasNext()){String key=keys.next();if(!textures.has(key))textures.put(key,extra.getJSONObject(key));else if(!textures.getJSONObject(key).getString("pngSha256").equals(extra.getJSONObject(key).getString("pngSha256")))throw new IOException("Conflicting native texture");}}JSONArray scenes=catalog.getJSONArray("scenes");
  for(int i=0;i<scenes.length();i++){JSONObject entry=scenes.getJSONObject(i);String key=entry.getString("nativeIdentity");if(!key.matches("[0-9a-f]{192}"))throw new IOException("Native scene signature");List<JSONObject> options=entries.get(key);if(options==null){options=new ArrayList<>();entries.put(key,options);}options.add(entry);}

 }
 byte[] bytes(String path,int maximum)throws IOException{
  if(!path.matches("[a-zA-Z0-9_./-]+")||path.contains("..")||path.startsWith("/"))throw new IOException("Native asset path");
  try(InputStream in=GameAssetOpener.open(context.getAssets(),BASE+path);ByteArrayOutputStream out=new ByteArrayOutputStream()){
   byte[] b=new byte[16384];int n;while((n=in.read(b))!=-1){if(out.size()>maximum-n)throw new IOException("Native asset size");out.write(b,0,n);}return out.toByteArray();
  }
 }
 static void verify(byte[] bytes,String expected)throws IOException{
  try{StringBuilder hash=new StringBuilder();for(byte b:MessageDigest.getInstance("SHA-256").digest(bytes))hash.append(String.format(java.util.Locale.ROOT,"%02x",b&255));if(!hash.toString().equals(expected))throw new IOException("Native asset checksum");}
  catch(java.security.NoSuchAlgorithmException unavailable){throw new IOException(unavailable);}
 }
 DragonQuestVScene scene(DragonQuestVState.Field field,DragonQuestVActors.Memory memory)throws Exception{DragonQuestVScene scene=scene(field.sceneAddress,field.nativeIdentity,memory);if(scene!=null&&scene.meshes.size()!=field.meshCount)throw new IOException("Native scene instance count");return scene;}
 DragonQuestVScene scene(int sourceAddress,String identity,DragonQuestVActors.Memory memory)throws Exception{
  List<JSONObject> options=entries.get(identity);if(options==null)return null;JSONObject entry=options.get(0);
  if(options.size()>1){JSONArray probes=entry.optJSONArray("nativeProbes");if(probes!=null&&probes.length()>0){int[] addresses=new int[probes.length()],counts=new int[probes.length()];for(int i=0;i<addresses.length;i++){int offset=probes.getJSONObject(i).getInt("offset");String hex=probes.getJSONObject(i).getString("hex");if(offset<96||offset>67108864||!hex.matches("[0-9a-f]{2}"))throw new IOException("Native scene probe bounds");addresses[i]=sourceAddress+offset;counts[i]=1;}byte[][] actual=memory.readMany(addresses,counts);entry=null;for(JSONObject option:options){JSONArray expected=option.getJSONArray("nativeProbes");boolean match=true;for(int i=0;i<actual.length;i++)if((actual[i][0]&255)!=Integer.parseInt(expected.getJSONObject(i).getString("hex"),16))match=false;if(match){if(entry!=null&&!entry.getString("renderSha256").equals(option.getString("renderSha256")))throw new IOException("Ambiguous native scene");entry=option;}}if(entry==null)return null;}
   else{String rendered=entry.getString("renderSha256");for(JSONObject option:options)if(!rendered.equals(option.getString("renderSha256")))throw new IOException("Native scene variant requires probes");}
  }
  String key=entry.getString("scene");DragonQuestVScene cached=loaded.get(key);if(cached!=null)return cached;byte[] data=bytes(entry.getString("file"),67108864);verify(data,entry.getString("sha256"));DragonQuestVScene scene=DragonQuestVScene.read(new ByteArrayInputStream(data));JSONArray labels=geometryInstances.getJSONArray(key);List<String> names=new ArrayList<>();for(int i=0;i<labels.length();i++)names.add(labels.getString(i));scene=scene.bindInstances(names);JSONObject blend=materialBlends.optJSONObject(key);Map<String,Set<String>> additive=new HashMap<>();if(blend!=null){Iterator<String> instances=blend.keys();while(instances.hasNext()){String instance=instances.next();JSONArray rows=blend.getJSONArray(instance);Set<String> materials=new HashSet<>();for(int i=0;i<rows.length();i++)materials.add(rows.getString(i));additive.put(instance,materials);}}scene.useAdditiveMaterials(additive);JSONObject subtract=subtractiveMaterials==null?null:subtractiveMaterials.optJSONObject(key);Map<String,Set<String>> subtractive=new HashMap<>();if(subtract!=null){Iterator<String> instances=subtract.keys();while(instances.hasNext()){String instance=instances.next();JSONArray rows=subtract.getJSONArray(instance);Set<String> materials=new HashSet<>();for(int i=0;i<rows.length();i++)materials.add(rows.getString(i));subtractive.put(instance,materials);}}scene.useSubtractiveMaterials(subtractive);JSONObject tests=framebufferOnlyMaterials.optJSONObject(key);Map<String,Set<String>> framebuffer=new HashMap<>();if(tests!=null){Iterator<String> instances=tests.keys();while(instances.hasNext()){String instance=instances.next();JSONObject values=tests.getJSONObject(instance);Set<String> materials=new HashSet<>();Iterator<String> materialNames=values.keys();while(materialNames.hasNext()){String name=materialNames.next();if(!values.getBoolean(name))throw new IOException("Native framebuffer material value");materials.add(name);}framebuffer.put(instance,materials);}}scene.useFramebufferOnlyMaterials(framebuffer);String paletteKey=paletteScenes.getString(key);if(!paletteKey.matches("[0-9a-f]{64}"))throw new IOException("Native palette binding identity");byte[] paletteData=bytes("palette_indices/bindings/"+paletteKey+".json",4194304);verify(paletteData,paletteKey);JSONObject paletteDoc=new JSONObject(new String(paletteData,"UTF-8"));Map<String,Map<String,DragonQuestVScene.Palette>> nativePalettes=new HashMap<>();Iterator<String> paletteMeshes=paletteDoc.keys();while(paletteMeshes.hasNext()){String mesh=paletteMeshes.next();JSONObject materials=paletteDoc.getJSONObject(mesh);Map<String,DragonQuestVScene.Palette> values=new HashMap<>();Iterator<String> materialKeys=materials.keys();while(materialKeys.hasNext()){String material=materialKeys.next();JSONArray value=materials.getJSONArray(material);if(value.length()!=5)throw new IOException("Native palette binding record");values.put(material,new DragonQuestVScene.Palette(value.getString(0),value.getString(1),value.getInt(2),value.getInt(3),value.getInt(4)));}nativePalettes.put(mesh,values);}scene.usePalettes(nativePalettes);JSONArray frame=framingInstances==null?null:framingInstances.optJSONArray(key);if(frame!=null){Set<String> framing=new HashSet<>();for(int i=0;i<frame.length();i++)framing.add(frame.getString(i));scene.useFramingInstances(framing);}if(!scene.id.equals(key)||scene.meshes.size()!=entry.getInt("meshes"))throw new IOException("Native scene identity");loaded.put(key,scene);return scene;
 }
 @Override public DragonQuestVActorModel model(String name)throws IOException{JSONObject entry=actorEntries.optJSONObject(name);return entry==null?null:loadModel(name,entry);}
 DragonQuestVActorModel loadModel(String name,JSONObject entry)throws IOException{
  try{String file=entry.getString("file");DragonQuestVActorModel cached=actorModels.get(file);if(cached!=null)return cached;byte[] data=bytes(file,16777216);verify(data,entry.getString("sha256"));DragonQuestVActorModel model=DragonQuestVActorModel.read(new ByteArrayInputStream(data));if(!model.name.equals(name)||model.bones!=entry.getInt("bones"))throw new IOException("Native actor identity");actorModels.put(file,model);return model;}
  catch(JSONException invalid){throw new IOException("Native actor catalog",invalid);}
 }
 @Override public DragonQuestVActors.Selection select(String name,int source,DragonQuestVActors.Memory memory)throws IOException{
  JSONArray options=variantEntries.optJSONArray(name);if(options==null)return new DragonQuestVActors.Selection(model(name),new int[0],new byte[0][]);
  try{if(options.length()<2||options.length()>16)throw new IOException("Native actor variant count");JSONArray probes=options.getJSONObject(0).getJSONArray("probes");if(probes.length()<1||probes.length()>4)throw new IOException("Native actor probe count");int[] offsets=new int[probes.length()],addresses=new int[probes.length()],counts=new int[probes.length()];for(int i=0;i<offsets.length;i++){JSONObject probe=probes.getJSONObject(i);offsets[i]=probe.getInt("offset");String hex=probe.getString("hex");if(offsets[i]<64||offsets[i]>16777216||!hex.matches("[0-9a-f]{2,128}")||(hex.length()&1)!=0)throw new IOException("Native actor probe bounds");counts[i]=hex.length()/2;addresses[i]=source+offsets[i];if(!DragonQuestVActors.address(addresses[i],counts[i]))throw new IOException("Native actor probe address");}byte[][] actual=memory.readMany(addresses,counts);JSONObject match=null;
   for(int n=0;n<options.length();n++){JSONObject option=options.getJSONObject(n);JSONArray expected=option.getJSONArray("probes");if(expected.length()!=offsets.length)throw new IOException("Native actor variant probe layout");boolean same=true;for(int i=0;i<offsets.length;i++){JSONObject probe=expected.getJSONObject(i);String hex=probe.getString("hex");if(probe.getInt("offset")!=offsets[i]||hex.length()!=counts[i]*2||!hex.matches("[0-9a-f]+")||offsets[i]>option.getInt("nativeBytes")-counts[i])throw new IOException("Native actor variant probe layout");for(int b=0;b<counts[i];b++)if((actual[i][b]&255)!=Integer.parseInt(hex.substring(b*2,b*2+2),16))same=false;}if(same){if(match!=null&&!match.getString("sha256").equals(option.getString("sha256")))throw new IOException("Ambiguous native actor payload");match=option;}}
   return new DragonQuestVActors.Selection(match==null?null:loadModel(name,match),offsets,actual);
  }catch(JSONException invalid){throw new IOException("Native actor variant catalog",invalid);}
 }
 static final class Pickup{
  final int flag,color;final float x,y,z;final String label;
  Pickup(DragonQuestVPickups.Pickup nativePickup,String label,int color){flag=nativePickup.flag;x=nativePickup.x;y=nativePickup.y;z=nativePickup.z;this.label=label;this.color=color;}
 }
 List<Pickup> pickups(List<DragonQuestVPickups.Pickup> registrations){
  List<Pickup> out=new ArrayList<>();Set<Integer> flags=new HashSet<>();
  for(DragonQuestVPickups.Pickup row:registrations){String label;int color=0xff42d4f4;
   if(row.item>0&&row.item<itemNames.length)label=itemNames[row.item];
   else if(row.gold()>0){label=row.gold()+" gold";color=0xffffcb38;}
   else continue;
   if(flags.add(row.flag))out.add(new Pickup(row,label,color));
  }
  return Collections.unmodifiableList(out);
 }
 final Map<String,DragonQuestVPaletteIndices> palettePixels=new LinkedHashMap<String,DragonQuestVPaletteIndices>(16,.75f,true){@Override protected boolean removeEldestEntry(Map.Entry<String,DragonQuestVPaletteIndices> entry){return size()>32;}};
 @Override public Bitmap load(String key)throws IOException{return texture(key);}
 @Override public DragonQuestVPaletteIndices palette(String key)throws IOException{DragonQuestVPaletteIndices found=palettePixels.get(key);if(found!=null)return found;if(!key.matches("[0-9a-f]{64}"))throw new IOException("Native indexed pixel identity");byte[] data=bytes("palette_indices/pixels/"+key+".dq5p",16777216);verify(data,key);found=DragonQuestVPaletteIndices.read(new ByteArrayInputStream(data));palettePixels.put(key,found);return found;}
 Bitmap texture(String key)throws IOException{
  try{JSONObject entry=textures.getJSONObject(key);byte[] data=bytes("textures/"+key+".png",16777216);verify(data,entry.getString("pngSha256"));
   BitmapFactory.Options options=new BitmapFactory.Options();options.inScaled=false;options.inPremultiplied=false;options.inPreferredConfig=Bitmap.Config.ARGB_8888;
   Bitmap image=BitmapFactory.decodeByteArray(data,0,data.length,options);if(image==null)throw new IOException("Native texture unavailable");
   if(image.getWidth()!=entry.getInt("width")||image.getHeight()!=entry.getInt("height")){image.recycle();throw new IOException("Native texture dimensions");}return image;
  }catch(JSONException invalid){throw new IOException("Native texture catalog",invalid);}
 }
}
