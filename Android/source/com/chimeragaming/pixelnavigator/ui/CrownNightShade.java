package com.chimeragaming.pixelnavigator.ui;

import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONObject;

/** Apply Crown's live GBA palette to original map pixels. */
public final class CrownNightShade {
    private static final String PALETTES = "games/pokemon_crown/catalog/map_palettes.json";
    private static final Map<Bitmap, Prepared> prepared = new LinkedHashMap<Bitmap, Prepared>(4, .75f, true) {
        @Override protected boolean removeEldestEntry(Map.Entry<Bitmap, Prepared> entry) {
            return size() > 4;
        }
    };
    private static final ExecutorService worker = Executors.newSingleThreadExecutor();
    private static JSONObject layouts;
    private static byte[][] baselines;
    private static volatile Snapshot snapshot;
    private static long lastRead;
    private static int revision;

    private static final class Snapshot {
        final int[][] colors;
        final int filter, revision;
        Snapshot(int[][] colors, int filter, int revision) {
            this.colors = colors;
            this.filter = filter;
            this.revision = revision;
        }
    }

    private static final class Prepared {
        final int revision;
        Bitmap image, previous;
        Prepared(int revision, Bitmap previous) {
            this.revision = revision;
            this.previous = previous;
        }
    }

    private CrownNightShade() {}

    public static synchronized void poll(Object tracker) {
        long now = SystemClock.uptimeMillis();
        if (now - lastRead < 500) return;
        lastRead = now;
        try {
            View view = (View) tracker;
            if (layouts == null) load(view.getContext().getAssets());
            Object location = field(tracker, "location");
            if (location == null) return;
            String key = (String) location.getClass().getMethod("getAssetKey").invoke(location);
            int colon = key.indexOf(':');
            if (colon < 1) return;
            int index = layouts.optInt(key.substring(0, colon), -1);
            if (index < 0 || index >= baselines.length) return;
            Object client = field(tracker, "client");
            Method read = client.getClass().getMethod("read", long.class, int.class);
            byte[] live = (byte[]) read.invoke(client, 0x05000000L, 416);
            if (live == null || live.length < 416) return;
            Snapshot next = makeSnapshot(baselines[index], live);
            if (next != null) {
                Snapshot old = snapshot;
                if (old == null || old.filter != next.filter || !sameColors(old.colors, next.colors)) {
                    snapshot = new Snapshot(next.colors, next.filter, ++revision);
                    view.postInvalidate();
                }
            }
        } catch (Exception unavailable) {
            Log.w("CrownNightShade", "Live palette unavailable", unavailable);
        }
    }

    private static Snapshot makeSnapshot(byte[] baseline, byte[] live) {
        int[][][] counts = new int[3][32][32];
        int samples = 0;
        // Crown replaces the first two BG palette banks for Party and Bag menus.
        // The remaining map banks stay live and still carry the time-of-day tint.
        for (int index = 32; index < 208; index++) {
            if (index % 16 == 0) continue;
            int at = index * 2;
            int old = (baseline[at] & 255) | ((baseline[at + 1] & 255) << 8);
            int current = (live[at] & 255) | ((live[at + 1] & 255) << 8);
            if (old == 0 && current == 0) continue;
            for (int channel = 0; channel < 3; channel++) {
                counts[channel][(old >> (channel * 5)) & 31]
                        [(current >> (channel * 5)) & 31]++;
            }
            samples++;
        }
        if (samples < 30) return null;
        int[][] colors = new int[3][32];
        int agreements = 0;
        for (int channel = 0; channel < 3; channel++) {
            Arrays.fill(colors[channel], -1);
            colors[channel][0] = 0;
            for (int input = 1; input < 32; input++) {
                int bestCount = 0, bestOutput = 0;
                for (int output = 0; output < 32; output++) {
                    int count = counts[channel][input][output];
                    if (count > bestCount) {
                        bestCount = count;
                        bestOutput = output;
                    }
                }
                if (bestCount > 0) {
                    colors[channel][input] = bestOutput;
                    agreements += bestCount;
                }
            }
            fillGaps(colors[channel]);
        }
        if (agreements < samples * 3 * .8f) return null;
        int red = filterChannel(colors[0][31]);
        int green = filterChannel(colors[1][31]);
        int blue = filterChannel(colors[2][31]);
        return new Snapshot(colors, Color.rgb(red, green, blue), 0);
    }

    private static void fillGaps(int[] colors) {
        for (int input = 1; input < 32; input++) {
            if (colors[input] >= 0) continue;
            int low = input - 1, high = input + 1;
            while (high < 32 && colors[high] < 0) high++;
            if (high < 32) {
                colors[input] = Math.round(colors[low] +
                        (colors[high] - colors[low]) * (input - low) / (float) (high - low));
            } else {
                colors[input] = low == 0 ? 0 : Math.min(31,
                        Math.round(colors[low] * input / (float) low));
            }
        }
        for (int input = 1; input < 32; input++) {
            colors[input] = Math.max(colors[input - 1], colors[input]);
        }
    }

    private static int filterChannel(int maximum) {
        return Math.min(255, Math.round(255f * (maximum + 1.5f) / 31f));
    }

    private static boolean sameColors(int[][] left, int[][] right) {
        for (int channel = 0; channel < 3; channel++) {
            if (!Arrays.equals(left[channel], right[channel])) return false;
        }
        return true;
    }

    public static Bitmap bitmap(final View view, final Bitmap source) {
        final Snapshot current = snapshot;
        if (current == null || source == null) return source;
        synchronized (prepared) {
            Prepared cached = prepared.get(source);
            if (cached != null && cached.revision == current.revision) {
                return cached.image != null ? cached.image :
                        cached.previous != null ? cached.previous : source;
            }
            Bitmap previous = cached != null && cached.image != null ? cached.image : source;
            final Prepared next = new Prepared(current.revision, previous);
            prepared.put(source, next);
            worker.execute(new Runnable() {
                @Override public void run() {
                    Bitmap image;
                    try {
                        image = recolor(source, current);
                    } catch (RuntimeException unavailable) {
                        Log.w("CrownNightShade", "Could not recolor map", unavailable);
                        image = source;
                    }
                    synchronized (prepared) {
                        if (prepared.get(source) == next) {
                            next.image = image;
                            next.previous = null;
                        }
                    }
                    view.postInvalidate();
                }
            });
            return previous;
        }
    }

    private static Bitmap recolor(Bitmap source, Snapshot current) {
        int width = source.getWidth(), height = source.getHeight();
        int[] pixels = new int[width * height];
        source.getPixels(pixels, 0, width, 0, 0, width, height);
        int redFilter = Color.red(current.filter);
        int greenFilter = Color.green(current.filter);
        int blueFilter = Color.blue(current.filter);
        for (int at = 0; at < pixels.length; at++) {
            int pixel = pixels[at];
            if ((pixel >>> 24) == 0) continue;
            int red = restore(expand(current.colors[0][Color.red(pixel) >> 3]), redFilter);
            int green = restore(expand(current.colors[1][Color.green(pixel) >> 3]), greenFilter);
            int blue = restore(expand(current.colors[2][Color.blue(pixel) >> 3]), blueFilter);
            pixels[at] = (pixel & 0xff000000) | (red << 16) | (green << 8) | blue;
        }
        Bitmap image = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        image.setPixels(pixels, 0, width, 0, 0, width, height);
        return image;
    }

    private static int expand(int value) {
        return (value << 3) | (value >> 2);
    }

    private static int restore(int value, int filter) {
        return filter == 0 ? 0 : Math.min(255, (value * 255 + filter / 2) / filter);
    }

    public static void draw(Canvas canvas) {
        Snapshot current = snapshot;
        if (current != null && current.filter != Color.WHITE) {
            canvas.drawColor(current.filter, PorterDuff.Mode.MULTIPLY);
        }
    }

    private static void load(AssetManager assets) throws Exception {
        byte[] raw;
        try (InputStream input = PokemonBundleInput.open(assets, PALETTES);
             ByteArrayOutputStream output = new ByteArrayOutputStream()) {
            byte[] buffer = new byte[8192];
            for (int size; (size = input.read(buffer)) != -1;) output.write(buffer, 0, size);
            raw = output.toByteArray();
        }
        JSONObject data = new JSONObject(new String(raw, "UTF-8"));
        JSONArray array = data.getJSONArray("palettes");
        byte[][] parsed = new byte[array.length()][];
        for (int index = 0; index < parsed.length; index++) {
            String hex = array.getString(index);
            if (hex.length() != 832) throw new IllegalArgumentException("Incomplete Crown palette");
            byte[] palette = new byte[416];
            for (int at = 0; at < palette.length; at++) {
                palette[at] = (byte) Integer.parseInt(hex.substring(at * 2, at * 2 + 2), 16);
            }
            parsed[index] = palette;
        }
        layouts = data.getJSONObject("layouts");
        baselines = parsed;
    }

    private static Object field(Object owner, String name) throws Exception {
        Field result = owner.getClass().getDeclaredField(name);
        result.setAccessible(true);
        return result.get(owner);
    }
}
