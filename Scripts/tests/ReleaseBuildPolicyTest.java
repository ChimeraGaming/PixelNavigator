import com.chimeragaming.pixelnavigator.ui.ReleaseBuildPolicy;
import com.chimeragaming.pixelnavigator.ui.ReleaseChannelCatalog;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/** Offline metadata, legacy release, build ordering and display-version checks. */
public final class ReleaseBuildPolicyTest {
    static int checks;
    static void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
    static String marker(String name,long code){return "<!-- PixelNavigator versionName="+name+" versionCode="+code+" -->";}
    static JSONObject release(String tag,boolean prerelease,boolean draft,String body){return new JSONObject().put("tag_name",tag).put("prerelease",prerelease).put("draft",draft).put("body",body);}
    public static void main(String[] args){
        String hotfix=marker("0.5.2.1",426);ReleaseBuildPolicy.Build build=ReleaseBuildPolicy.parse(hotfix);check(build!=null&&build.versionName.equals("0.5.2.1")&&build.versionCode==426,"Strict build marker parsed");
        check(ReleaseBuildPolicy.compare(hotfix,425,1)>0,"425 notifies about426");check(ReleaseBuildPolicy.compare(hotfix,426,1)==0,"426 suppresses its higher-tag hotfix");check(ReleaseBuildPolicy.compare(hotfix,427,1)<0,"427 rejects lower build426");check(ReleaseBuildPolicy.compare(hotfix,425,0)>0,"Higher same-name build detectable even when tags compare equal");
        check(ReleaseBuildPolicy.compare(marker("0.5.2.1",427),426,1)>0,"427 notifies426");check(ReleaseBuildPolicy.compare(marker("0.5.3",428),426,1)>0,"Higher future version and build notify");check(ReleaseBuildPolicy.compare(hotfix,-1,1)==1,"Unavailable installed code keeps legacy comparison");
        for(int legacy:new int[]{-1,0,1})check(ReleaseBuildPolicy.compare("Ordinary release notes",426,legacy)==legacy,"No-marker legacy order "+legacy);
        String[] invalid={"",null,"<!-- PixelNavigator versionName=0.5.2.1 versionCode=0 -->","<!-- PixelNavigator versionName=0.5.2.1 versionCode=-426 -->","<!-- PixelNavigator versionName=0.5.2.1 versionCode=0426 -->","<!-- PixelNavigator versionName=0.5.2.1 versionCode=426x -->","<!-- PixelNavigator versionName=0.5.2.1 versionCode=9223372036854775808 -->","<!-- PixelNavigator versionName=v0.5.2.1 versionCode=426 -->","<!-- PixelNavigator versionName=0.5.2.1_hotfix versionCode=426 -->","<!-- PixelNavigator versionName=0.5.2.1.1 versionCode=426 -->","<!-- PixelNavigator versionName=0.5.2.1 versionCode=426 extra=yes -->","<!-- pixelnavigator versionName=0.5.2.1 versionCode=426 -->","<!-- PixelNavigator versionName=0.5.2.1 versionCode=426",hotfix+"\n"+hotfix};
        for(int n=0;n<invalid.length;n++){check(ReleaseBuildPolicy.parse(invalid[n])==null,"Malformed or ambiguous marker rejected "+n);check(ReleaseBuildPolicy.compare(invalid[n],426,1)==1,"Malformed marker retains legacy order "+n);}
        check(ReleaseBuildPolicy.parse(marker("0.5.3-beta.1",427))!=null,"Native prerelease version name supported");check(ReleaseBuildPolicy.parse(marker("0.5.3",Long.MAX_VALUE)).versionCode==Long.MAX_VALUE,"Positive long version code retained");
        check(ReleaseBuildPolicy.versionName(hotfix,"0.5.2.2").equals("0.5.2.1"),"Compatibility tag does not leak into displayed version");check(ReleaseBuildPolicy.versionName("legacy","0.5.2.2").equals("0.5.2.2"),"Legacy display unchanged");check(ReleaseBuildPolicy.bodyText("Notes\n\n"+hotfix).equals("Notes"),"Valid internal marker omitted from changelog");check(ReleaseBuildPolicy.bodyText("Ordinary notes").equals("Ordinary notes"),"Legacy changelog unchanged");
        JSONArray one=new JSONArray().put(release("v0.5.2.2",false,false,"Notes\n"+hotfix));List<ReleaseChannelCatalog.Choice> available=ReleaseChannelCatalog.newer(one,"0.5.2.1",425);check(available.size()==1,"Manual425 sees426");check(available.get(0).versionName().equals("0.5.2.1"),"Manual result keeps APK display name");check(available.get(0).label().equals("Latest release: v0.5.2.1"),"Manual label keeps display version");check(available.get(0).tag.equals("v0.5.2.2"),"Original release identity retained");
        check(ReleaseChannelCatalog.newer(one,"0.5.2.1",426).isEmpty(),"Manual426 does not re-offer same hotfix");check(ReleaseChannelCatalog.newer(one,"0.5.2.1",427).isEmpty(),"Manual newer build rejects old hotfix");
        JSONArray next=new JSONArray().put(release("v0.5.2.2",false,false,marker("0.5.2.1",427)));check(ReleaseChannelCatalog.newer(next,"0.5.2.1",426).size()==1,"Manual sees427 same-name build");
        JSONArray futureAfterCurrent=new JSONArray().put(release("v0.5.2.2",false,false,hotfix)).put(release("v0.5.3",false,false,marker("0.5.3",427)));check(ReleaseChannelCatalog.newer(futureAfterCurrent,"0.5.2.1",426).get(0).versionName().equals("0.5.3"),"Current hotfix does not hide a later future build");
        JSONArray filtered=new JSONArray().put(release("v9.9",false,true,marker("9.9",999))).put(release("v0.5.2.2-beta.1",true,false,marker("0.5.2.1-beta.1",427))).put(release("nightly",false,false,marker("0.5.3",428)));List<ReleaseChannelCatalog.Choice> preview=ReleaseChannelCatalog.newer(filtered,"0.5.2.1",426);check(preview.size()==1&&preview.get(0).prerelease,"Draft and invalid tags skipped; manual prerelease remains available");
        JSONArray legacy=new JSONArray().put(release("v0.5.3",false,false,"Notes"));check(ReleaseChannelCatalog.newer(legacy,"0.5.2.1",426).size()==1,"Higher future no-marker release still notifies");check(ReleaseChannelCatalog.newer(legacy,"0.5.3",999).isEmpty(),"Legacy equal release stays current");
        JSONArray ranked=new JSONArray().put(release("v9.9",false,false,marker("0.5.2.1",426))).put(release("v0.5.2.2",false,false,marker("0.5.2.1",427)));check(ReleaseChannelCatalog.newer(ranked,"0.5.2.1",425).get(0).tag.equals("v0.5.2.2"),"Declared build orders metadata releases coherently");
        System.out.println("PASS "+checks+" build-aware release policy and manual-channel checks; network/device operations0");
    }
}
