package com.chimeragaming.pixelnavigator.ui;

import java.util.Arrays;

/** Learned field actions remain attached to the Pokémon after Party reordering. */
public final class TreJohtoFieldMovesTest {
    private static void equal(String[] actual,String... expected){
        if(!Arrays.equals(actual,expected))throw new AssertionError(Arrays.toString(actual));
    }
    private static void equal(int actual,int expected){
        if(actual!=expected)throw new AssertionError(actual+" != "+expected);
    }
    public static void main(String[] args){
        PokemonRamReader.Mon zubat=new PokemonRamReader.Mon();
        zubat.species=41;zubat.moves[0]=44;zubat.moves[1]=57;
        equal(TreJohtoFieldMoves.partyChoices(zubat,2),
                "Summary","Surf","Switch","Item","Cancel");
        equal(TreJohtoFieldMoves.moveId(zubat,"Surf"),57);
        zubat.slot=1;
        equal(TreJohtoFieldMoves.partyChoices(zubat,2),
                "Summary","Surf","Switch","Item","Cancel");
        PokemonRamReader.Mon sentret=new PokemonRamReader.Mon();
        sentret.species=161;sentret.moves[0]=33;
        equal(TreJohtoFieldMoves.partyChoices(sentret,2),
                "Summary","Switch","Item","Cancel");
        equal(TreJohtoFieldMoves.moveId(sentret,"Surf"),0);
        sentret.moves[1]=15;sentret.moves[2]=249;
        equal(TreJohtoFieldMoves.partyChoices(sentret,2),
                "Summary","Cut","Rock Smash","Switch","Item","Cancel");
        sentret.egg=true;
        equal(TreJohtoFieldMoves.partyChoices(sentret,2),
                "Summary","Switch","Cancel");
    }
}
