package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Bitmap;
import android.os.Handler;
import android.os.Looper;

import com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Executor;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicLong;

/**
 * Reads and draws the GBA's actual Mode 0 display for TRE's Party and Bag menus.
 * The pixels come from IO, palette, VRAM and OAM, rather than an independent menu
 * model. This class does not send input to the game or decide when a menu is open.
 */
public final class TreJohtoLiveFrame {
    public static final int WIDTH = 240;
    public static final int HEIGHT = 160;
    private static final int PIXELS = WIDTH * HEIGHT;
    private static final long IO = 0x04000000L;
    private static final long PAL = 0x05000000L;
    private static final long VRAM = 0x06000000L;
    private static final long OAM = 0x07000000L;
    private static final int VRAM_BYTES = 0x18000;
    private static final int PAGE = 0x4000;
    private static final int[][][] SHAPES = {
            {{8, 8}, {16, 16}, {32, 32}, {64, 64}},
            {{16, 8}, {32, 8}, {32, 16}, {64, 32}},
            {{8, 16}, {8, 32}, {16, 32}, {32, 64}}
    };

    private TreJohtoLiveFrame() {}

    public static final class Frame {
        public final byte[] io;
        public final byte[] palette;
        public final byte[] vram;
        public final byte[] oam;

        public Frame(byte[] io, byte[] palette, byte[] vram, byte[] oam) {
            if (io == null || io.length < 0x60 || palette == null || palette.length < 0x400
                    || vram == null || vram.length < VRAM_BYTES || oam == null || oam.length < 0x400)
                throw new IllegalArgumentException("Incomplete GBA display memory");
            this.io = io;
            this.palette = palette;
            this.vram = vram;
            this.oam = oam;
        }

        public int displayControl() { return half(io, 0); }

        public boolean isMode0() {
            int display = displayControl();
            return (display & 7) == 0 && (display & 0x80) == 0;
        }
    }

    /** Call on a worker thread. A single batch replaces 405 separate UDP reads. */
    public static Frame capture(RetroArchMemoryClient client) {
        if (client == null) return null;
        List<Object> requests = new ArrayList<>(9);
        requests.add(pair(IO, 0x60));
        requests.add(pair(PAL, 0x400));
        for (int at = 0; at < VRAM_BYTES; at += PAGE)
            requests.add(pair(VRAM + at, PAGE));
        requests.add(pair(OAM, 0x400));
        Map<Long, byte[]> pages;
        try {
            Method batch = client.getClass().getMethod("readBatch", List.class, long.class);
            @SuppressWarnings("unchecked")
            Map<Long, byte[]> values = (Map<Long, byte[]>) batch.invoke(client, requests, 250L);
            pages = values;
        } catch (ReflectiveOperationException failure) {
            return null;
        }
        if (pages == null) return null;
        byte[] io = exact(pages.get(IO), 0x60);
        byte[] palette = exact(pages.get(PAL), 0x400);
        byte[] oam = exact(pages.get(OAM), 0x400);
        if (io == null || palette == null || oam == null) return null;
        byte[] vram = new byte[VRAM_BYTES];
        for (int at = 0; at < VRAM_BYTES; at += PAGE) {
            byte[] page = exact(pages.get(VRAM + at), PAGE);
            if (page == null) return null;
            System.arraycopy(page, 0, vram, at, PAGE);
        }
        return new Frame(io, palette, vram, oam);
    }

    private static Object pair(long address, int count) {
        try {
            Constructor<?> ctor = Class.forName("kotlin.Pair").getConstructor(Object.class, Object.class);
            return ctor.newInstance(address, count);
        } catch (ReflectiveOperationException failure) {
            throw new IllegalStateException("Kotlin Pair unavailable", failure);
        }
    }

    private static byte[] exact(byte[] value, int length) {
        return value != null && value.length == length ? value : null;
    }

    /** Returns null during non-Mode 0 transitions; keep the previous valid frame. */
    public static Bitmap render(Frame frame) {
        int[] pixels = renderArgb(frame);
        return pixels == null ? null : Bitmap.createBitmap(pixels, WIDTH, HEIGHT, Bitmap.Config.ARGB_8888);
    }

    /** Pure pixel renderer, also usable in a host-side parity test. */
    public static int[] renderArgb(Frame frame) {
        if (frame == null || !frame.isMode0()) return null;
        int display = frame.displayControl();
        int[] bgPalette = palette(frame.palette, 0);
        int[] objPalette = palette(frame.palette, 0x200);
        int[] output = new int[PIXELS];
        for (int at = 0; at < PIXELS; at++) output[at] = bgPalette[0];

        int[][] backgrounds = new int[4][];
        int[] bgPriorities = new int[4];
        for (int bg = 0; bg < 4; bg++) {
            if ((display & (0x100 << bg)) == 0) continue;
            int control = half(frame.io, 8 + bg * 2);
            bgPriorities[bg] = control & 3;
            backgrounds[bg] = background(frame.vram, bgPalette, control,
                    half(frame.io, 0x10 + bg * 4), half(frame.io, 0x12 + bg * 4));
        }
        int[][] objects = (display & 0x1000) != 0
                ? objects(frame.vram, frame.oam, objPalette) : null;

        // Higher priority number is behind. At equal priority, BG0 is above
        // BG1, while objects sit above every background of that priority.
        for (int priority = 3; priority >= 0; priority--) {
            for (int bg = 3; bg >= 0; bg--)
                if (backgrounds[bg] != null && bgPriorities[bg] == priority)
                    over(output, backgrounds[bg]);
            if (objects != null) over(output, objects[priority]);
        }
        return output;
    }

    private static int[] palette(byte[] data, int start) {
        int[] colors = new int[256];
        for (int index = 0; index < colors.length; index++) {
            int value = half(data, start + index * 2);
            int red = (value & 31) * 255 / 31;
            int green = ((value >> 5) & 31) * 255 / 31;
            int blue = ((value >> 10) & 31) * 255 / 31;
            colors[index] = 0xff000000 | (red << 16) | (green << 8) | blue;
        }
        return colors;
    }

    private static int[] background(byte[] vram, int[] colors, int control, int hscroll, int vscroll) {
        int[] layer = new int[PIXELS];
        boolean color256 = (control & 0x80) != 0;
        int charBase = ((control >> 2) & 3) * 0x4000;
        int screenBase = ((control >> 8) & 31) * 0x800;
        int size = (control >> 14) & 3;
        int width = (size & 1) != 0 ? 512 : 256;
        int height = (size & 2) != 0 ? 512 : 256;
        for (int y = 0; y < HEIGHT; y++) {
            int sy = (y + vscroll) % height;
            for (int x = 0; x < WIDTH; x++) {
                int sx = (x + hscroll) % width;
                int block = sx / 256 + sy / 256 * (width / 256);
                int entryAt = screenBase + block * 0x800 + ((sy / 8 % 32) * 32 + sx / 8 % 32) * 2;
                if (entryAt + 1 >= vram.length) continue;
                int entry = half(vram, entryAt);
                int tile = entry & 1023;
                int tx = (entry & 0x400) != 0 ? 7 - sx % 8 : sx % 8;
                int ty = (entry & 0x800) != 0 ? 7 - sy % 8 : sy % 8;
                int at = color256 ? charBase + tile * 64 + ty * 8 + tx
                        : charBase + tile * 32 + ty * 4 + tx / 2;
                if (at >= vram.length) continue;
                int packed = vram[at] & 255;
                int index = color256 ? packed : packed >> ((tx & 1) * 4) & 15;
                if (index != 0)
                    layer[y * WIDTH + x] = colors[color256 ? index : (entry >> 12) * 16 + index];
            }
        }
        return layer;
    }

    private static int[][] objects(byte[] vram, byte[] oam, int[] colors) {
        int[][] layers = {new int[PIXELS], new int[PIXELS], new int[PIXELS], new int[PIXELS]};
        // Drawing from OAM 127 to 0 makes the lower OAM index win overlaps.
        for (int slot = 127; slot >= 0; slot--) {
            int at = slot * 8;
            int a = half(oam, at), b = half(oam, at + 2), c = half(oam, at + 4);
            if ((a & 0x300) == 0x200) continue;
            int shape = a >> 14 & 3, size = b >> 14 & 3;
            if (shape == 3) continue;
            int width = SHAPES[shape][size][0], height = SHAPES[shape][size][1];
            boolean affine = (a & 0x100) != 0;
            int pa = 256, pb = 0, pc = 0, pd = 256;
            if (affine) {
                int matrix = ((b >> 9) & 31) * 32;
                pa = signedHalf(oam, matrix + 6);
                pb = signedHalf(oam, matrix + 14);
                pc = signedHalf(oam, matrix + 22);
                pd = signedHalf(oam, matrix + 30);
            }
            int x = b & 511, y = a & 255;
            if (x >= 256) x -= 512;
            if (y >= 160) y -= 256;
            if (x <= -width || x >= WIDTH || y <= -height || y >= HEIGHT) continue;
            boolean color256 = (a & 0x2000) != 0;
            int base = (c & 1023) * 32;
            int bank = c >> 12 & 15;
            int[] layer = layers[c >> 10 & 3];
            for (int ty = 0; ty < height; ty++) {
                int destY = y + ty;
                if (destY < 0 || destY >= HEIGHT) continue;
                for (int tx = 0; tx < width; tx++) {
                    int destX = x + tx;
                    if (destX < 0 || destX >= WIDTH) continue;
                    int sx, sy;
                    if (affine) {
                        sx = ((pa * (tx - width / 2) + pb * (ty - height / 2)) >> 8) + width / 2;
                        sy = ((pc * (tx - width / 2) + pd * (ty - height / 2)) >> 8) + height / 2;
                        if (sx < 0 || sx >= width || sy < 0 || sy >= height) continue;
                    } else {
                        sx = (b & 0x1000) != 0 ? width - 1 - tx : tx;
                        sy = (b & 0x2000) != 0 ? height - 1 - ty : ty;
                    }
                    int tileOffset = (sy / 8 * (width / 8) + sx / 8) * (color256 ? 64 : 32);
                    int pixelAt = 0x10000 + base + tileOffset
                            + (color256 ? sy % 8 * 8 + sx % 8 : sy % 8 * 4 + sx % 8 / 2);
                    if (pixelAt >= vram.length) continue;
                    int packed = vram[pixelAt] & 255;
                    int index = color256 ? packed : packed >> ((sx & 1) * 4) & 15;
                    if (index != 0)
                        layer[destY * WIDTH + destX] = colors[color256 ? index : bank * 16 + index];
                }
            }
        }
        return layers;
    }

    private static void over(int[] output, int[] layer) {
        for (int at = 0; at < PIXELS; at++)
            if (layer[at] != 0) output[at] = layer[at];
    }

    private static int half(byte[] data, int at) {
        return (data[at] & 255) | ((data[at + 1] & 255) << 8);
    }

    private static int signedHalf(byte[] data, int at) { return (short) half(data, at); }

    public interface Callback { void onFrame(Bitmap frame); }
    public interface DetailedCallback {
        void onFrame(Frame memory, int[] pixels, Bitmap bitmap, long callback2);
    }

    /** One in-flight capture at a time. Late results are discarded on cancel. */
    public static final class Stream {
        private final Executor worker;
        private final Handler main = new Handler(Looper.getMainLooper());
        private final AtomicBoolean inFlight = new AtomicBoolean();
        private final AtomicLong generation = new AtomicLong();

        public Stream(Executor worker) {
            if (worker == null) throw new IllegalArgumentException("Worker required");
            this.worker = worker;
        }

        public boolean request(RetroArchMemoryClient client, Callback callback) {
            if (callback == null) return false;
            return requestDetailed(client, (memory, pixels, bitmap, callback2) -> {
                if (bitmap != null) callback.onFrame(bitmap);
            });
        }

        public boolean requestDetailed(RetroArchMemoryClient client, DetailedCallback callback) {
            if (client == null || callback == null || !inFlight.compareAndSet(false, true)) return false;
            long wanted = generation.get();
            try {
                worker.execute(() -> {
                    Frame memory = null;
                    int[] pixels = null;
                    Bitmap bitmap = null;
                    long callback2 = 0;
                    try {
                        long before = TreJohtoNativeMenuDetector.callback2(client);
                        memory = capture(client);
                        long after = TreJohtoNativeMenuDetector.callback2(client);
                        if (before != 0 && before == after) {
                            callback2 = after;
                            pixels = renderArgb(memory);
                            if (pixels != null)
                                bitmap = Bitmap.createBitmap(pixels, WIDTH, HEIGHT, Bitmap.Config.ARGB_8888);
                        }
                    }
                    catch (RuntimeException ignored) { /* A transition can invalidate the capture. */ }
                    final Frame readyMemory = memory;
                    final int[] readyPixels = pixels;
                    final Bitmap ready = bitmap;
                    final long readyCallback2 = callback2;
                    main.post(() -> {
                        inFlight.set(false);
                        if (wanted == generation.get())
                            callback.onFrame(readyMemory, readyPixels, ready, readyCallback2);
                        else if (ready != null) ready.recycle();
                    });
                });
            } catch (RuntimeException failure) {
                inFlight.set(false);
                throw failure;
            }
            return true;
        }

        public void cancelPending() { generation.incrementAndGet(); }
    }
}
