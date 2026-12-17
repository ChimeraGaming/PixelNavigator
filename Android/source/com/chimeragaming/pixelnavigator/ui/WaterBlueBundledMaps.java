package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import java.io.IOException;
import java.io.InputStream;

public final class WaterBlueBundledMaps {
    private WaterBlueBundledMaps() {}

    public static boolean available(Context context) {
        return available(context, "pokemon_water_blue");
    }

    public static boolean availableSunset(Context context) {
        return available(context, "pokemon_sunset_edition");
    }

    public static boolean availableEclat(Context context) {
        return available(context, "pokemon_eclat_pourpre");
    }

    public static boolean availableTreJohto(Context context) {
        return available(context, "pokemon_team_rocket_edition_dragonsden");
    }

    private static boolean available(Context context, String gameId) {
        try (InputStream sample = context.getAssets().open(
                "games/" + gameId + "/maps/map_0_0.png")) {
            return sample.read() >= 0;
        } catch (IOException missing) {
            return false;
        }
    }
}
