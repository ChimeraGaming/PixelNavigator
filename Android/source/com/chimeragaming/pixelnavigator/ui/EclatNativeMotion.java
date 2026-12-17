package com.chimeragaming.pixelnavigator.ui;

import android.graphics.PointF;

public final class EclatNativeMotion {
    private int group = -1;
    private int number = -1;
    private int lastScrollX;
    private int lastScrollY;
    private int lastScreenX;
    private int lastScreenY;
    private boolean hadPlayerOam;
    private float worldX;
    private float worldY;
    private boolean valid;

    public synchronized void update(int mapGroup, int mapNumber, int tileX, int tileY,
            byte[] oam, byte[] backgroundScroll, int playerSlot, int playerHeight) {
        update(mapGroup, mapNumber, tileX, tileY, oam, backgroundScroll,
                playerSlot, playerHeight, false);
    }

    public synchronized void update(int mapGroup, int mapNumber, int tileX, int tileY,
            byte[] oam, byte[] backgroundScroll, int playerSlot, int playerHeight,
            boolean trustPixelMotion) {
        if (backgroundScroll == null || backgroundScroll.length < 4) {
            valid = false;
            return;
        }
        boolean hasPlayerOam = oam != null && oam.length >= 1024
                && playerSlot >= 0 && playerSlot < 128;
        int screenX = 0;
        int screenY = 0;
        if (hasPlayerOam) {
            int offset = playerSlot * 8;
            int attribute0 = unsignedShort(oam, offset);
            if ((attribute0 & 0x100) == 0 && (attribute0 & 0x200) != 0) {
                hasPlayerOam = false;
            } else {
                int attribute1 = unsignedShort(oam, offset + 2);
                screenX = unsignedShort(oam, offset + 2) & 511;
                screenY = attribute0 & 255;
                if (screenX > 256) screenX -= 512;
                if (screenY > 160) screenY -= 256;
                int spriteHeight = spriteHeight(attribute0, attribute1);
                screenY += spriteHeight > 0 ? spriteHeight : playerHeight;
            }
        }
        int scrollX = unsignedShort(backgroundScroll, 0) & 511;
        int scrollY = unsignedShort(backgroundScroll, 2) & 511;

        if (!valid || group != mapGroup || number != mapNumber) {
            group = mapGroup;
            number = mapNumber;
            worldX = tileX;
            worldY = tileY;
            lastScrollX = scrollX;
            lastScrollY = scrollY;
            lastScreenX = screenX;
            lastScreenY = screenY;
            hadPlayerOam = hasPlayerOam;
            valid = true;
            return;
        }

        int dx = wrappedDelta(scrollX, lastScrollX);
        int dy = wrappedDelta(scrollY, lastScrollY);
        if (hasPlayerOam && hadPlayerOam) {
            dx += screenX - lastScreenX;
            dy += screenY - lastScreenY;
        }
        lastScrollX = scrollX;
        lastScrollY = scrollY;
        lastScreenX = screenX;
        lastScreenY = screenY;
        hadPlayerOam = hasPlayerOam;
        int maximumStep = trustPixelMotion ? 128 : 32;
        if (Math.abs(dx) > maximumStep || Math.abs(dy) > maximumStep) {
            worldX = tileX;
            worldY = tileY;
            return;
        }
        worldX += dx / 16.0f;
        worldY += dy / 16.0f;
        if (!trustPixelMotion) {
            if (Math.abs(worldX - tileX) > 1.25f) worldX = tileX;
            if (Math.abs(worldY - tileY) > 1.25f) worldY = tileY;
        }
    }

    public synchronized PointF getPosition(int mapGroup, int mapNumber) {
        return valid && group == mapGroup && number == mapNumber
                ? new PointF(worldX, worldY) : null;
    }

    /** Drop the previous GPU scroll sample when the game leaves the overworld. */
    public synchronized void reset() {
        valid = false;
        hadPlayerOam = false;
    }

    /** Re-anchor after a warp that keeps the same map ID but changes tile coordinates. */
    public synchronized boolean reanchorIfDistant(int mapGroup, int mapNumber,
            int tileX, int tileY, float maximumDistance) {
        if (!valid || group != mapGroup || number != mapNumber
                || Math.abs(worldX - tileX) <= maximumDistance
                && Math.abs(worldY - tileY) <= maximumDistance) return false;
        worldX = tileX;
        worldY = tileY;
        return true;
    }

    /** Correct a settled field position without changing pixels during a walking step. */
    public synchronized boolean settleTowardTile(int mapGroup, int mapNumber,
            int tileX, int tileY, float maximumStep) {
        if (!valid || group != mapGroup || number != mapNumber || maximumStep <= 0f)
            return false;
        float beforeX = worldX;
        float beforeY = worldY;
        worldX += Math.max(-maximumStep, Math.min(maximumStep, tileX - worldX));
        worldY += Math.max(-maximumStep, Math.min(maximumStep, tileY - worldY));
        if (Math.abs(worldX - tileX) < 0.015625f) worldX = tileX;
        if (Math.abs(worldY - tileY) < 0.015625f) worldY = tileY;
        return beforeX != worldX || beforeY != worldY;
    }

    private static int wrappedDelta(int current, int previous) {
        return ((current - previous + 256) & 511) - 256;
    }

    private static int unsignedShort(byte[] bytes, int offset) {
        return (bytes[offset] & 255) | ((bytes[offset + 1] & 255) << 8);
    }

    private static int spriteHeight(int attribute0, int attribute1) {
        int shape = (attribute0 >>> 14) & 3;
        int size = (attribute1 >>> 14) & 3;
        if (shape == 0) return 8 << size;
        if (shape == 1) return size < 2 ? 8 : size == 2 ? 16 : 32;
        if (shape == 2) return size == 0 ? 16 : size == 3 ? 64 : 32;
        return 0;
    }
}
