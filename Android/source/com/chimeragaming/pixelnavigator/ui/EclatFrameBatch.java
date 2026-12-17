package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Bitmap;

import com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient;
import com.chimeragaming.pixelnavigator.games.pokemonclover.GbaMapSprite;

import java.util.ArrayList;
import java.util.List;

/** Reads one OBJ graphics and palette snapshot for all active Eclat sprites. */
public final class EclatFrameBatch {
    private static final long OBJ_VRAM = 0x06010000L;
    private static final long OBJ_PALETTE = 0x05000200L;
    private static final int MAX_READ = 0x4000;

    private EclatFrameBatch() {}

    public static int refresh(RetroArchMemoryClient client, byte[] oam, List<GbaMapSprite> sprites) {
        if (client == null || oam == null || oam.length < 0x400 || sprites == null) return 0;
        ArrayList<Frame> frames = new ArrayList<>();
        int start = Integer.MAX_VALUE;
        int end = 0;
        for (GbaMapSprite sprite : sprites) {
            if (!sprite.isPlayer() && sprite.getLocalId() < 0) continue;
            int slot = sprite.getLiveOamSlot();
            if (slot < 0 || slot >= 128) continue;
            int at = slot * 8;
            int attr0 = half(oam, at);
            int attr1 = half(oam, at + 2);
            int attr2 = half(oam, at + 4);
            if ((attr0 & 0x100) == 0 && (attr0 & 0x200) != 0) continue;
            int[] size = dimensions(attr0, attr1);
            if (size == null) continue;
            int byteStart = (attr2 & 0x3ff) * 32;
            int byteEnd = byteStart + size[0] * size[1] / 2;
            if (byteEnd > 0x8000) continue;
            int signature = attr2 ^ ((attr1 & 0xfe00) << 16) ^ ((oam[at + 1] & 0xc0) << 8);
            frames.add(new Frame(sprite, attr0, attr1, attr2, size[0], size[1], byteStart, signature));
            start = Math.min(start, byteStart);
            end = Math.max(end, byteEnd);
        }
        if (frames.isEmpty()) return 0;
        byte[] graphics = new byte[end - start];
        for (int offset = 0; offset < graphics.length; offset += MAX_READ) {
            int count = Math.min(MAX_READ, graphics.length - offset);
            byte[] part = client.read(OBJ_VRAM + start + offset, count);
            if (part == null || part.length < count) return 0;
            System.arraycopy(part, 0, graphics, offset, count);
        }
        byte[] palettes = client.read(OBJ_PALETTE, 0x200);
        if (palettes == null || palettes.length < 0x200) return 0;
        int updated = 0;
        for (Frame frame : frames) {
            Bitmap bitmap = decode(frame, graphics, start, palettes);
            if (bitmap == null) continue;
            frame.sprite.setLiveFrame(bitmap, frame.signature);
            updated++;
        }
        return updated;
    }

    private static Bitmap decode(Frame frame, byte[] graphics, int base, byte[] palettes) {
        int paletteAt = ((frame.attr2 >>> 12) & 15) * 32;
        int[] colors = new int[16];
        for (int i = 1; i < 16; i++) {
            int color = half(palettes, paletteAt + i * 2);
            int red = (color & 31) * 255 / 31;
            int green = ((color >>> 5) & 31) * 255 / 31;
            int blue = ((color >>> 10) & 31) * 255 / 31;
            colors[i] = 0xff000000 | (red << 16) | (green << 8) | blue;
        }
        int[] pixels = decodePixels(graphics, frame.start - base, frame.width, frame.height,
                colors, (frame.attr0 & 0x100) == 0 && (frame.attr1 & 0x1000) != 0,
                (frame.attr0 & 0x100) == 0 && (frame.attr1 & 0x2000) != 0);
        return Bitmap.createBitmap(pixels, frame.width, frame.height, Bitmap.Config.ARGB_8888);
    }

    // Exposed for exact pixel comparison with the original tile decoder.
    public static int[] decodePixels(byte[] graphics, int offset, int width, int height,
            int[] colors, boolean flipX, boolean flipY) {
        int[] pixels = new int[width * height];
        int columns = width / 8;
        for (int tileY = 0; tileY < height / 8; tileY++) {
            for (int tileX = 0; tileX < columns; tileX++) {
                int tileAt = offset + (tileY * columns + tileX) * 32;
                for (int row = 0; row < 8; row++) {
                    for (int pair = 0; pair < 4; pair++) {
                        int packed = graphics[tileAt + row * 4 + pair] & 255;
                        int x = tileX * 8 + pair * 2;
                        int y = tileY * 8 + row;
                        int dstX = flipX ? width - 1 - x : x;
                        int dstY = flipY ? height - 1 - y : y;
                        pixels[dstY * width + dstX] = colors[packed & 15];
                        x++;
                        dstX = flipX ? width - 1 - x : x;
                        pixels[dstY * width + dstX] = colors[(packed >>> 4) & 15];
                    }
                }
            }
        }
        return pixels;
    }

    private static int[] dimensions(int attr0, int attr1) {
        int shape = (attr0 >>> 14) & 3;
        int size = (attr1 >>> 14) & 3;
        if (shape == 0) {
            int dimension = 8 << size;
            return new int[] {dimension, dimension};
        }
        if (shape == 1) {
            int[] widths = {16, 32, 32, 64};
            int[] heights = {8, 8, 16, 32};
            return new int[] {widths[size], heights[size]};
        }
        if (shape == 2) {
            int[] widths = {8, 8, 16, 32};
            int[] heights = {16, 32, 32, 64};
            return new int[] {widths[size], heights[size]};
        }
        return null;
    }

    private static int half(byte[] bytes, int offset) {
        return (bytes[offset] & 255) | ((bytes[offset + 1] & 255) << 8);
    }

    private static final class Frame {
        final GbaMapSprite sprite;
        final int attr0;
        final int attr1;
        final int attr2;
        final int width;
        final int height;
        final int start;
        final int signature;

        Frame(GbaMapSprite sprite, int attr0, int attr1, int attr2,
                int width, int height, int start, int signature) {
            this.sprite = sprite;
            this.attr0 = attr0;
            this.attr1 = attr1;
            this.attr2 = attr2;
            this.width = width;
            this.height = height;
            this.start = start;
            this.signature = signature;
        }
    }
}
