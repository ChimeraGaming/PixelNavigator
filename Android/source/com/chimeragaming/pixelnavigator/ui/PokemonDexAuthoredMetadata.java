package com.chimeragaming.pixelnavigator.ui;

public final class PokemonDexAuthoredMetadata {
    private PokemonDexAuthoredMetadata() {}

    public static java.util.List<?> order(String gameId,java.util.List<?> source) {
        if(!"pokemon_monomyth".equals(gameId)||source==null||source.size()<2)return source;
        try {
            java.lang.reflect.Method number=source.get(0).getClass().getMethod("getNumber");
            java.util.List<Object> sorted=new java.util.ArrayList<>(source);
            java.util.Collections.sort(sorted,(first,second)->{
                try{return Integer.compare(((Number)number.invoke(first)).intValue(),((Number)number.invoke(second)).intValue());}
                catch(Exception invalid){throw new IllegalArgumentException("Invalid native Dex number",invalid);}
            });
            return java.util.Collections.unmodifiableList(sorted);
        }catch(Exception invalid){return source;}
    }

    public static boolean marked(String gameId, int speciesId, Object marker) {
        return speciesId > 0 && originalCatalog(gameId) && marker instanceof Boolean;
    }

    public static boolean complete(String gameId, int entries, int markedSpecies) {
        return originalCatalog(gameId) && entries > 0 && entries == markedSpecies;
    }

    public static boolean originalCatalog(String gameId) {
        return "pokemon_glazed".equals(gameId) || "pokemon_hyper_emerald".equals(gameId)
                || "pokemon_monomyth".equals(gameId);
    }
}
