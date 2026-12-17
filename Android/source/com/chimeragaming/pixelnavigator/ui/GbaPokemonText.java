package com.chimeragaming.pixelnavigator.ui;

/** Western Generation III text stored in a Pokemon's unencrypted name field. */
public final class GbaPokemonText {
    private static final char[] CHARS = new char[256];
    static {
        CHARS[0] = ' ';
        String accents = "ÀÁÂÇÈÉÊËÌ";
        for (int i = 0; i < accents.length(); i++) CHARS[i + 1] = accents.charAt(i);
        int[] codes = {11,12,13,14,15,16,17,18,19,20,21,22,23,25,26,27,28,29,30,
                32,33,34,35,36,37,38,39,40,41,42,43,45,46,53,54,81,82,90,91,92,93,104,111};
        String values = "ÎÏÒÓÔŒÙÚÛÑßàáçèéêëìîïòóôœùúûñºª&+=;¿¡Í%()âí";
        for (int i = 0; i < codes.length; i++) CHARS[codes[i]] = values.charAt(i);
        String punctuation = "!?.-·…“”‘'♂♀¥,×/";
        for (int i = 0; i < punctuation.length(); i++) CHARS[0xAB + i] = punctuation.charAt(i);
        CHARS[0xAD] = '.';
        for (int i = 0; i < 10; i++) CHARS[0xA1 + i] = (char) ('0' + i);
        for (int i = 0; i < 26; i++) {
            CHARS[0xBB + i] = (char) ('A' + i);
            CHARS[0xD5 + i] = (char) ('a' + i);
        }
        CHARS[0xF0] = ':';
        String umlauts = "ÄÖÜäöü";
        for (int i = 0; i < umlauts.length(); i++) CHARS[0xF1 + i] = umlauts.charAt(i);
    }

    private GbaPokemonText() {}

    public static String nickname(byte[] pokemon) {
        if (pokemon == null || pokemon.length < 18) return null;
        return text(pokemon, 8, 10);
    }

    public static String text(byte[] bytes, int offset, int length) {
        if (bytes == null || offset < 0 || length < 0 || offset + length > bytes.length) return null;
        StringBuilder result = new StringBuilder(length);
        for (int i = offset; i < offset + length; i++) {
            int value = bytes[i] & 255;
            if (value == 255) break;
            char character = CHARS[value];
            if (character == 0) return null;
            result.append(character);
        }
        String name = result.toString().trim();
        return name.isEmpty() ? null : name;
    }
    public static byte[] encode(String value, int length) {
        if(value==null||value.isEmpty()||value.length()>length)throw new IllegalArgumentException("Choose a name of up to "+length+" characters.");
        byte[] result=new byte[length];
        java.util.Arrays.fill(result,(byte)255);
        for(int at=0;at<value.length();at++){
            int code=-1;
            for(int index=0;index<CHARS.length;index++)if(CHARS[index]==value.charAt(at)){code=index;break;}
            if(code<0)throw new IllegalArgumentException("That character is not in Crown's keyboard.");
            result[at]=(byte)code;
        }
        return result;
    }
}
