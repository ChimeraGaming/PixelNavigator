import com.chimeragaming.pixelnavigator.ui.ReleaseApkBridge;
import com.chimeragaming.pixelnavigator.ui.ReleaseApkCatalog;
import com.chimeragaming.pixelnavigator.updates.GitHubUpdateChecker.ApkAsset;
import com.chimeragaming.pixelnavigator.updates.GitHubUpdateChecker.Result.UpdateAvailable;
import org.json.JSONArray;
import org.json.JSONObject;
import java.util.List;

public final class ReleaseApkSelectionTest {
    static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    static UpdateAvailable update(){return new UpdateAvailable("0.4.4","Next release","Release notes","https://example.org/release",null);}
    static JSONObject asset(String name,String url,long bytes,String hash){return new JSONObject().put("name",name).put("browser_download_url",url).put("size",bytes).put("digest",hash);}
    public static void main(String[] args)throws Exception {
        String hashA=String.join("", java.util.Collections.nCopies(64,"a"));
        String hashB=String.join("", java.util.Collections.nCopies(64,"b"));
        JSONArray assets=new JSONArray()
                .put(asset("PixelNavigator_0.4.4.apk","https://example.org/stable.apk",1048576,"sha256:"+hashA))
                .put(asset("PixelNavigator_0.4.4-test.APK","https://example.org/test.apk",2097152,"sha256:"+hashB))
                .put(asset("maps.zip","https://example.org/maps.zip",9000,""))
                .put(asset("notes.md","https://example.org/notes.md",300,""))
                .put("unexpected value");
        UpdateAvailable original=update();
        ReleaseApkBridge.record(original,new JSONObject().put("assets",assets));
        List<ReleaseApkCatalog.Entry> choices=ReleaseApkBridge.choices(original);
        check(choices.size()==2&&ReleaseApkCatalog.requiresChoice(choices),"All APKs should prompt; ZIPs and notes should not");
        check(choices.get(0).name.equals("PixelNavigator_0.4.4.apk")&&choices.get(1).name.endsWith("test.APK"),"Release order or full filenames changed");
        UpdateAvailable selected=(UpdateAvailable)ReleaseApkBridge.selected(original,ReleaseApkCatalog.select(choices,1));
        ApkAsset apk=selected.getApk();
        check(apk.name.equals(choices.get(1).name)&&apk.downloadUrl.equals("https://example.org/test.apk")&&apk.bytes==2097152&&apk.sha256.equals(hashB),"Selected APK received another file's URL/size/checksum");
        check(selected.getVersion().equals(original.getVersion())&&selected.getName().equals(original.getName())&&selected.getBodyMarkdown().equals(original.getBodyMarkdown())&&selected.getReleaseUrl().equals(original.getReleaseUrl()),"Release metadata was lost");
        check(ReleaseApkBridge.choices(original).size()==2&&original.getApk()==null,"Selection mutated the original release");
        try{choices.clear();throw new AssertionError("Mutable catalog");}catch(UnsupportedOperationException expected){}
        check(choices.get(1).detail().equals("2.0 MB"),"Wrong file size label");
        UpdateAvailable single=update();
        ReleaseApkBridge.record(single,new JSONObject().put("assets",new JSONArray().put(asset("only.apk","https://example.org/only.apk",0,""))));
        check(!ReleaseApkCatalog.requiresChoice(ReleaseApkBridge.choices(single)),"Single APK should proceed directly");
        check(((UpdateAvailable)ReleaseApkBridge.selected(single,ReleaseApkCatalog.select(ReleaseApkBridge.choices(single),0))).getApk().downloadUrl.equals("https://example.org/only.apk"),"Single APK routed incorrectly");
        UpdateAvailable empty=update();ReleaseApkBridge.record(empty,new JSONObject());
        check(ReleaseApkBridge.choices(empty).isEmpty(),"No-assets release should retain browser fallback");
        UpdateAvailable broken=update();
        ReleaseApkBridge.record(broken,new JSONObject().put("assets",new JSONArray().put(asset("broken.apk","",-1,"sha256:bad"))));
        ReleaseApkCatalog.Entry unavailable=ReleaseApkBridge.choices(broken).get(0);
        check(!unavailable.available()&&unavailable.detail().equals("Download unavailable")&&unavailable.sha256==null,"Broken asset not labeled safely");
        try{ReleaseApkCatalog.select(ReleaseApkBridge.choices(broken),0);throw new AssertionError("Invalid URL selected");}catch(IllegalArgumentException expected){}
        UpdateAvailable many=update();JSONArray large=new JSONArray();
        for(int i=0;i<25;i++)large.put(asset("build-"+i+".apk","https://example.org/"+i+".apk",i+1,""));
        ReleaseApkBridge.record(many,new JSONObject().put("assets",large));
        check(ReleaseApkBridge.choices(many).size()==25,"Long release list lost APKs");
        check(((UpdateAvailable)ReleaseApkBridge.selected(many,ReleaseApkCatalog.select(ReleaseApkBridge.choices(many),24))).getApk().name.equals("build-24.apk"),"Last choice routed incorrectly");
        System.out.println("PASS: all APKs, order, per-file URL/size/hash, immutable selection, single/zero APKs, invalid links, mixed assets and long release lists");
    }
}
