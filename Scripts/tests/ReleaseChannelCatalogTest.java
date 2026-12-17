import com.chimeragaming.pixelnavigator.ui.ReleaseChannelCatalog;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

public final class ReleaseChannelCatalogTest {
    private static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    private static JSONObject release(String tag,boolean prerelease,boolean draft){
        return new JSONObject().put("tag_name",tag).put("prerelease",prerelease).put("draft",draft);
    }
    public static void main(String[] args){
        JSONArray releases=new JSONArray()
            .put(release("v0.4.6-rc2",true,false))
            .put(release("v0.4.5",false,false))
            .put(release("v0.4.6",false,false))
            .put(release("v0.4.6-rc10",true,false))
            .put(release("v0.4.8",false,true))
            .put(release("nightly",true,false));
        List<ReleaseChannelCatalog.Choice> both=ReleaseChannelCatalog.newer(releases,"0.4.5");
        check(both.size()==2,"Stable and prerelease should both appear when newer");
        check(!both.get(0).prerelease&&both.get(0).tag.equals("v0.4.6"),"Newest stable release missing");
        check(both.get(1).prerelease&&both.get(1).tag.equals("v0.4.6-rc10"),"Newest prerelease missing");
        check(both.get(1).versionName().equals("0.4.6-rc10"),"Version prefix was retained");
        List<ReleaseChannelCatalog.Choice> preview=ReleaseChannelCatalog.newer(releases,"0.4.6-rc2");
        check(preview.size()==2,"Stable release and newer prerelease should appear from an older prerelease");
        check(ReleaseChannelCatalog.newer(releases,"0.4.6").isEmpty(),"A prerelease of the installed stable version is older");
        JSONArray onlyPreview=new JSONArray().put(release("v0.4.5",false,false)).put(release("v0.4.7-beta.1",true,false));
        List<ReleaseChannelCatalog.Choice> single=ReleaseChannelCatalog.newer(onlyPreview,"0.4.5");
        check(single.size()==1&&single.get(0).prerelease,"Only a newer prerelease should appear");
        check(ReleaseChannelCatalog.newer(new JSONArray().put(release("v0.4.5",false,false)),"0.4.5").isEmpty(),"Current release should show no updates");
        try{ReleaseChannelCatalog.newer(releases,"unavailable");throw new AssertionError("Invalid installed version accepted");}
        catch(IllegalArgumentException expected){}
        System.out.println("PASS: stable, prerelease, both, neither, draft and version ordering");
    }
}
