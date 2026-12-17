package com.chimeragaming.pixelnavigator.ui;

import java.util.ArrayList;
import java.util.List;

/** Field actions shown in the native FireRed-style Party context menu. */
public final class TreJohtoFieldMoves {
    private TreJohtoFieldMoves() {}

    private static String fieldName(int id) {
        switch (id) {
            case 15: return "Cut";
            case 19: return "Fly";
            case 57: return "Surf";
            case 70: return "Strength";
            case 91: return "Dig";
            case 100: return "Teleport";
            case 127: return "Waterfall";
            case 135: return "Soft-Boiled";
            case 148: return "Flash";
            case 208: return "Milk Drink";
            case 230: return "Sweet Scent";
            case 249: return "Rock Smash";
            case 290: return "Secret Power";
            case 291: return "Dive";
            default: return null;
        }
    }

    private static String label(PokemonRamReader.Mon mon,int slot){
        String canonical=fieldName(mon.moves[slot]);
        if(canonical==null)return null;
        String read=mon.moveNames[slot];
        if(read==null||read.isEmpty())return canonical;
        String expected=canonical.replace("-","").replace(" ","");
        String observed=read.replace("-","").replace(" ","");
        return expected.equalsIgnoreCase(observed)?read:canonical;
    }

    /** Returns the verified learned field move behind a context-menu label. */
    public static int moveId(PokemonRamReader.Mon mon, String label) {
        if (mon == null || mon.egg || mon.linkMode || label == null) return 0;
        for (int i = 0; i < mon.moves.length; i++) {
            int id = mon.moves[i];
            String name = label(mon,i);
            if (name != null && name.equalsIgnoreCase(label)) return id;
        }
        return 0;
    }

    /** Builds the Party popup from current party RAM, in native menu order. */
    public static String[] partyChoices(PokemonRamReader.Mon mon, int partySize) {
        List<String> result = new ArrayList<>();
        result.add("Summary");
        if (mon != null && !mon.egg && !mon.linkMode) {
            for (int i = 0; i < mon.moves.length; i++) {
                String name = label(mon,i);
                if (name != null && !result.contains(name))
                    result.add(name);
            }
        }
        if (partySize > 1) result.add("Switch");
        if (mon != null && !mon.egg) result.add("Item");
        result.add("Cancel");
        return result.toArray(new String[0]);
    }
}
