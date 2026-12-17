package com.chimeragaming.pixelnavigator.ui;

public final class PokemonDexTypeLabels {
    private PokemonDexTypeLabels() {}

    public static String name(String gameId, int nativeType, String fallback) {
        if (nativeType == 23 && ("pokemon_clover".equals(gameId)
                || "pokemon_unbound".equals(gameId)
                || "pokemon_hyper_emerald".equals(gameId)
                || "pokemon_odyssey_ii_demo".equals(gameId))) {
            return "FAIRY";
        }
        return fallback;
    }
}
