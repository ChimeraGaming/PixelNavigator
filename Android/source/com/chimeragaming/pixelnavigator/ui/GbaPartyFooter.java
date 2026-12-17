package com.chimeragaming.pixelnavigator.ui;

/** Pass Egg metadata from the party reader to the HUD. */
public final class GbaPartyFooter {
    private GbaPartyFooter() {}

    public static boolean egg(byte[] record,String format,String game,int species) {
        GbaPokemonRecord.Details details=GbaPokemonRecord.decode(record,format,game,species);
        return details!=null&&details.egg;
    }
}
