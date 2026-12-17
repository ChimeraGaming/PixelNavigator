package com.chimeragaming.pixelnavigator.ui;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONObject;

/** Finds the newest published stable and prerelease builds newer than this app. */
public final class ReleaseChannelCatalog {
    private static final Pattern VERSION=Pattern.compile("^[vV]?(\\d+(?:\\.\\d+){1,3})(?:-([0-9A-Za-z][0-9A-Za-z.-]*))?$");
    private static final Pattern PART=Pattern.compile("[A-Za-z]+|\\d+");

    public static final class Choice {
        public final JSONObject release;
        public final String tag;
        public final boolean prerelease;
        private final Version version;
        private final ReleaseBuildPolicy.Build build;
        private Choice(JSONObject release,String tag,boolean prerelease,Version version,ReleaseBuildPolicy.Build build){
            this.release=release;this.tag=tag;this.prerelease=prerelease;this.version=version;this.build=build;
        }
        public String label(){String shown=build==null?tag:(tag.startsWith("v")||tag.startsWith("V")?tag.substring(0,1):"")+build.versionName;return (prerelease?"Prerelease: ":"Latest release: ")+shown;}
        public String versionName(){return build==null?(tag.startsWith("v")||tag.startsWith("V")?tag.substring(1):tag):build.versionName;}
    }
    private static final class Version {
        final int[] number=new int[4];
        final String suffix;
        Version(String base,String suffix){
            String[] parts=base.split("\\.");
            for(int i=0;i<parts.length;i++)number[i]=Integer.parseInt(parts[i]);
            this.suffix=suffix==null?"":suffix;
        }
    }
    private ReleaseChannelCatalog(){}

    public static List<Choice> newer(JSONArray releases,String installed){return newer(releases,installed,-1);}
    public static List<Choice> newer(JSONArray releases,String installed,long installedCode){
        Version current=version(installed);
        if(current==null)throw new IllegalArgumentException("Installed app version is unavailable.");
        Choice stable=null,preview=null;
        for(int i=0;i<releases.length();i++){
            JSONObject release=releases.optJSONObject(i);
            if(release==null||release.optBoolean("draft"))continue;
            String tag=release.optString("tag_name","").trim();
            Version candidate=version(tag);
            if(candidate==null)continue;
            ReleaseBuildPolicy.Build build=ReleaseBuildPolicy.parse(release.optString("body",""));
            if(ReleaseBuildPolicy.compare(build,installedCode,compare(candidate,current))<=0)continue;
            boolean prerelease=release.optBoolean("prerelease");
            Choice choice=new Choice(release,tag,prerelease,candidate,build);
            if(prerelease){if(preview==null||compare(choice,preview)>0)preview=choice;}
            else if(stable==null||compare(choice,stable)>0)stable=choice;
        }
        List<Choice> choices=new ArrayList<>(2);
        if(stable!=null)choices.add(stable);
        if(preview!=null)choices.add(preview);
        return choices;
    }
    private static int compare(Choice left,Choice right){
        if(left.build!=null&&right.build!=null){int buildOrder=Long.compare(left.build.versionCode,right.build.versionCode);if(buildOrder!=0)return buildOrder;}
        return compare(left.version,right.version);
    }
    private static Version version(String text){
        if(text==null)return null;
        Matcher match=VERSION.matcher(text.trim());
        if(!match.matches())return null;
        try{return new Version(match.group(1),match.group(2));}
        catch(NumberFormatException invalid){return null;}
    }
    private static int compare(Version left,Version right){
        for(int i=0;i<4;i++)if(left.number[i]!=right.number[i])return Integer.compare(left.number[i],right.number[i]);
        if(left.suffix.isEmpty())return right.suffix.isEmpty()?0:1;
        if(right.suffix.isEmpty())return -1;
        Matcher a=PART.matcher(left.suffix),b=PART.matcher(right.suffix);
        while(true){
            boolean moreA=a.find(),moreB=b.find();
            if(!moreA||!moreB)return moreA?1:moreB?-1:0;
            String x=a.group(),y=b.group();boolean digitX=Character.isDigit(x.charAt(0)),digitY=Character.isDigit(y.charAt(0));
            int order;
            if(digitX&&digitY){
                x=trimZeroes(x);y=trimZeroes(y);
                order=x.length()==y.length()?x.compareTo(y):Integer.compare(x.length(),y.length());
            }else if(digitX!=digitY)order=digitX?-1:1;
            else order=x.compareToIgnoreCase(y);
            if(order!=0)return order;
        }
    }
    private static String trimZeroes(String value){int at=0;while(at+1<value.length()&&value.charAt(at)=='0')at++;return value.substring(at);}
}
