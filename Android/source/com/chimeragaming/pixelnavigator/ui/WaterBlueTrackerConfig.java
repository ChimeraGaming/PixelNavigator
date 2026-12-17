package com.chimeragaming.pixelnavigator.ui;

import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.HashSet;

public final class WaterBlueTrackerConfig {
    private static Object cachedWaterBlue;
    private static Object cachedSunset;
    private static Object cachedEclat;

    private WaterBlueTrackerConfig() {}

    public static synchronized Object find(Object configs, String id) {
        boolean waterBlue = "pokemon_water_blue".equals(id);
        boolean sunset = "pokemon_sunset_edition".equals(id);
        boolean eclat = "pokemon_eclat_pourpre".equals(id);
        if (!waterBlue && !sunset && !eclat) return null;
        Object cached = waterBlue ? cachedWaterBlue : sunset ? cachedSunset : cachedEclat;
        if (cached != null) return cached;
        try {
            Object base = configs.getClass().getMethod("find", String.class)
                    .invoke(configs, "pokemon_radical_red");
            if (base == null) return null;
            Object[] fields = new Object[46];
            for (int i = 0; i < fields.length; i++) {
                fields[i] = base.getClass().getMethod("component" + (i + 1)).invoke(base);
            }
            fields[0] = id;
            fields[1] = waterBlue ? "Pokémon Water Blue" : sunset ? "Pokémon Sunset Edition" : "Pokémon Éclat Pourpre";
            if (eclat) {
                fields[2] = 0x03004f58L;
                fields[3] = 0x03004f5cL;
                fields[33] = true;
                Object scene = fields[45];
                if (scene != null) {
                    Object[] sceneFields = new Object[46];
                    for (int i = 0; i < sceneFields.length; i++) {
                        sceneFields[i] = scene.getClass().getMethod("component" + (i + 1)).invoke(scene);
                    }
                    sceneFields[27] = 5;
                    sceneFields[28] = true;
                    for (Method method : scene.getClass().getMethods()) {
                        if (method.getName().equals("copy") && method.getParameterTypes().length == sceneFields.length) {
                            fields[45] = method.invoke(scene, sceneFields);
                            break;
                        }
                    }
                }
            }
            if (waterBlue) {
                fields[2] = 0x03005e40L;
                fields[3] = 0x03005e44L;
                fields[4] = 0x020213f4L;
                fields[5] = 0x020386dcL;
                fields[7] = null;
                fields[8] = null;
                fields[9] = 0xF20L;
                fields[14] = true;
                fields[15] = 0x0202755cL;
                fields[16] = 0x280;
                fields[17] = 0x3ff;
                fields[18] = Class.forName("com.chimeragaming.pixelnavigator.emulation.GbaTilesetFormat")
                        .getField("EMERALD").get(null);
                fields[19] = new HashSet<>(Arrays.asList(-1, 2, 3,
                        0x1000d, 0x1000f, 0x10147,
                        0x20220, 0x20221, 0x20228, 0x20229, 0x2022a,
                        0x20230, 0x20232, 0x20249, 0x20263, 0x20264, 0x20265,
                        0x30249, 0x30263, 0x30264, 0x30265));
                fields[20] = false;
                fields[21] = false;
                fields[33] = true;
                Object scene = fields[45];
                if (scene != null) {
                    Object[] sceneFields = new Object[46];
                    for (int i = 0; i < sceneFields.length; i++) {
                        sceneFields[i] = scene.getClass().getMethod("component" + (i + 1)).invoke(scene);
                    }
                    sceneFields[0] = 0x02021b14L;
                    sceneFields[2] = 40;
                    sceneFields[3] = 4;
                    sceneFields[4] = true;
                    sceneFields[10] = 254;
                    for (Method method : scene.getClass().getMethods()) {
                        if (method.getName().equals("copy") && method.getParameterTypes().length == sceneFields.length) {
                            fields[45] = method.invoke(scene, sceneFields);
                            break;
                        }
                    }
                }
            }
            for (Method method : base.getClass().getMethods()) {
                if (method.getName().equals("copy") && method.getParameterTypes().length == fields.length) {
                    cached = method.invoke(base, fields);
                    if (waterBlue) cachedWaterBlue = cached;
                    else if (sunset) cachedSunset = cached;
                    else cachedEclat = cached;
                    return cached;
                }
            }
        } catch (Exception unavailable) {
            android.util.Log.e("WaterBlueTrackerConfig", "Could not create tracker config", unavailable);
        }
        return null;
    }
}
