package com.chimeragaming.pixelnavigator.ui;

import java.io.File;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Exact registered files and title identity precede the library's fuzzy folder matching. */
public final class RomLookupPolicy {
    private static final int DAWN_OF_SOULS=102;
    private static final Pattern PROFILE=Pattern.compile("^final_fantasy_([ivx]+|[0-9]+)_advance$");
    private static final Pattern COMBINED=Pattern.compile("(?:^|\\s)(?:final\\s*fantasy|ff)\\s*(?:i\\s+(?:and\\s+)?ii|1\\s+(?:and\\s+)?2)(?=\\s|dawn|$)");
    private static final Pattern TITLE=Pattern.compile("(?:^|\\s)(?:final\\s*fantasy|ff)\\s*([ivx]+|[0-9]+)(?=\\s|advance|$)");
    private static final Pattern DRAGON_COMBINED=Pattern.compile("(?:^|\\s)(?:dragon\\s*(?:warrior|quest)|(?:dw|dq))\\s*(?:i\\s+(?:and\\s+)?ii|1\\s+(?:and\\s+)?2)(?=\\s|$)");
    private static final Pattern DRAGON_TITLE=Pattern.compile("(?:^|\\s)(?:dragon\\s*(?:warrior|quest)|dw|dq)\\s*([ivx]+|[0-9]+)(?=\\s|$)");
    private RomLookupPolicy() { }

    /** Explicit user selections are resolved by RomVersions before this fallback is consulted. */
    public static String readableRegisteredPath(String path) {
        if(path==null||path.trim().isEmpty()||path.startsWith("content://"))return null;
        try { File file=new File(path);return file.isFile()&&file.canRead()?path:null; }
        catch(SecurityException denied) { return null; }
    }

    /** Keep numbered cartridges distinct before fuzzy folder scoring. */
    public static boolean allowsFolderMatch(String fileName,String gameId) {
        if("dragon_warrior_i_ii".equals(gameId)||"dragon_warrior_iii".equals(gameId)) {
            if(fileName==null)return false;
            String name=normalized(fileName);
            if(DRAGON_COMBINED.matcher(name).find())return "dragon_warrior_i_ii".equals(gameId);
            Matcher match=DRAGON_TITLE.matcher(name);
            return "dragon_warrior_iii".equals(gameId)&&match.find()&&serial(match.group(1))==3;
        }
        int expected=profileSerial(gameId);
        return expected<0||expected==fileSerial(fileName);
    }
    private static int profileSerial(String gameId) {
        if(gameId==null)return -1;
        if(gameId.startsWith("final_fantasy_i_ii_"))return DAWN_OF_SOULS;
        Matcher match=PROFILE.matcher(gameId);return match.matches()?serial(match.group(1)):-1;
    }
    private static int fileSerial(String fileName) {
        if(fileName==null)return -1;
        String name=normalized(fileName);
        if(COMBINED.matcher(name).find())return DAWN_OF_SOULS;
        Matcher match=TITLE.matcher(name);
        if(match.find())return serial(match.group(1));
        return name.contains("dawn of souls")?DAWN_OF_SOULS:-1;
    }
    private static String normalized(String fileName) {
        return new File(fileName).getName().toLowerCase(Locale.ROOT).replaceAll("[^a-z0-9]+"," ").trim();
    }
    private static int serial(String token) {
        String[] roman={"i","ii","iii","iv","v","vi","vii","viii","ix","x","xi","xii","xiii","xiv","xv","xvi"};
        for(int n=0;n<roman.length;n++)if(roman[n].equals(token))return n+1;
        try { return Integer.parseInt(token); } catch(NumberFormatException invalid) { return -1; }
    }
}
