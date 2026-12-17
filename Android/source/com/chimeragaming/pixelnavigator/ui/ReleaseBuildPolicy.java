package com.chimeragaming.pixelnavigator.ui;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Optional release-build identity, independent of a compatibility tag. */
public final class ReleaseBuildPolicy {
    private static final String PREFIX="<!-- PixelNavigator";
    private static final Pattern MARKER=Pattern.compile("<!-- PixelNavigator versionName=([0-9]+(?:\\.[0-9]+){1,3}(?:-[0-9A-Za-z][0-9A-Za-z.-]*)?) versionCode=([1-9][0-9]{0,18}) -->");
    public static final class Build {
        public final String versionName;
        public final long versionCode;
        private Build(String name,long code){versionName=name;versionCode=code;}
    }
    private ReleaseBuildPolicy(){}
    public static Build parse(String body){
        if(body==null)return null;int first=body.indexOf(PREFIX);
        if(first<0||first!=body.lastIndexOf(PREFIX))return null;
        Matcher match=MARKER.matcher(body);if(!match.find()||match.start()!=first)return null;
        try{return new Build(match.group(1),Long.parseLong(match.group(2)));}
        catch(NumberFormatException invalid){return null;}
    }
    public static int compare(String body,long installedCode,int legacyComparison){return compare(parse(body),installedCode,legacyComparison);}
    public static int compare(Build build,long installedCode,int legacyComparison){
        return build==null||installedCode<=0?legacyComparison:Long.compare(build.versionCode,installedCode);
    }
    public static String versionName(String body,String fallback){Build build=parse(body);return build==null?fallback:build.versionName;}
    public static String bodyText(String body){
        if(parse(body)==null)return body;Matcher match=MARKER.matcher(body);if(!match.find())return body;
        return (body.substring(0,match.start())+body.substring(match.end())).trim();
    }
}
