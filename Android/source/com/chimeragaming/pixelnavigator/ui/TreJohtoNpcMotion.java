package com.chimeragaming.pixelnavigator.ui;

/** Native on-screen NPC pixels. */
public final class TreJohtoNpcMotion {
    private TreJohtoNpcMotion() {}

    /** Integrates each actor's own screen motion with the background scroll. */
    public static final class Tracker {
        private boolean valid;
        private int slot = -1;
        private int graphicsId = -1;
        private int lastScrollX;
        private int lastScrollY;
        private int lastScreenX;
        private int lastScreenY;
        private int lastTileX;
        private int lastTileY;
        private int stationarySamples;
        private float worldX;
        private float worldY;

        /** Only the slots accepted by the previous renderer enter native tracking. */
        public float[] updateIfPlausible(byte[] oam, byte[] scroll, int actorSlot,
                int playerSlot, float playerWorldX, float playerWorldY,
                int actorGraphicsId, int expectedX, int expectedY) {
            boolean newLocation = valid && (Math.abs(expectedX - lastTileX) > 2
                    || Math.abs(expectedY - lastTileY) > 2);
            boolean needsAdmission = !valid || actorSlot != slot
                    || actorGraphicsId != graphicsId
                    || newLocation;
            if (needsAdmission && position(oam, actorSlot, playerSlot,
                    playerWorldX, playerWorldY, expectedX, expectedY) == null) {
                valid = false;
                return null;
            }
            return update(oam, scroll, actorSlot, actorGraphicsId, expectedX, expectedY);
        }

        private float[] update(byte[] oam, byte[] scroll, int actorSlot,
                int actorGraphicsId, int expectedX, int expectedY) {
            if (oam == null || oam.length < 1024 || scroll == null || scroll.length < 4
                    || actorSlot < 0 || actorSlot >= 128) {
                valid = false;
                return null;
            }
            int at = actorSlot * 8;
            int attr0 = half(oam, at);
            int[] size = dimensions(attr0, half(oam, at + 2));
            if (hidden(attr0) || size == null || size[0] < 16 || size[1] < 16) {
                // A brief absent OAM frame does not change the actor identity.
                // The caller may retain its last position for a bounded sample.
                return null;
            }
            int actorX = screenX(half(oam, at + 2) & 511) + size[0] / 2;
            int actorY = screenY(attr0 & 255) + size[1];
            int scrollX = half(scroll, 0) & 511;
            int scrollY = half(scroll, 2) & 511;
            boolean sameActor = valid && actorSlot == slot && actorGraphicsId == graphicsId;
            if (!sameActor || Math.abs(expectedX - lastTileX) > 2
                    || Math.abs(expectedY - lastTileY) > 2) {
                worldX = expectedX;
                worldY = expectedY;
                stationarySamples = 0;
            } else {
                int dx = wrappedDelta(scrollX, lastScrollX) + actorX - lastScreenX;
                int dy = wrappedDelta(scrollY, lastScrollY) + actorY - lastScreenY;
                if (Math.abs(dx) > 32 || Math.abs(dy) > 32) {
                    // The same slot may have been reused by another sprite.
                    // Admit it again against the next game's OAM snapshot.
                    valid = false;
                    return null;
                } else {
                    worldX += dx / 16f;
                    worldY += dy / 16f;
                    boolean still = dx == 0 && dy == 0 && scrollX == lastScrollX
                            && scrollY == lastScrollY && actorX == lastScreenX
                            && actorY == lastScreenY && expectedX == lastTileX
                            && expectedY == lastTileY;
                    stationarySamples = still ? Math.min(stationarySamples + 1, 3) : 0;
                    if (stationarySamples >= 2) {
                        worldX += clamp(expectedX - worldX, 0.25f);
                        worldY += clamp(expectedY - worldY, 0.25f);
                    }
                }
            }
            valid = true;
            slot = actorSlot;
            graphicsId = actorGraphicsId;
            lastScrollX = scrollX;
            lastScrollY = scrollY;
            lastScreenX = actorX;
            lastScreenY = actorY;
            lastTileX = expectedX;
            lastTileY = expectedY;
            return new float[] {worldX, worldY};
        }

        public boolean matches(int actorSlot, int actorGraphicsId,
                int expectedX, int expectedY) {
            return actorSlot == slot
                    && matchesRaw(actorGraphicsId, expectedX, expectedY);
        }

        public boolean matchesRaw(int actorGraphicsId, int expectedX, int expectedY) {
            return valid && actorGraphicsId == graphicsId
                    && Math.abs(expectedX - lastTileX) <= 2
                    && Math.abs(expectedY - lastTileY) <= 2;
        }

        private static float clamp(float delta, float maximum) {
            return Math.max(-maximum, Math.min(maximum, delta));
        }
    }

    public static float[] position(byte[] oam, int actorSlot, int playerSlot,
            float playerWorldX, float playerWorldY, int expectedX, int expectedY) {
        if (oam == null || oam.length < 1024 || actorSlot < 0 || actorSlot >= 128
                || playerSlot < 0 || playerSlot >= 128 || actorSlot == playerSlot) return null;
        int actorAt = actorSlot * 8;
        int playerAt = playerSlot * 8;
        int actor0 = half(oam, actorAt);
        int player0 = half(oam, playerAt);
        if (hidden(actor0) || hidden(player0)) return null;
        int[] actorSize = dimensions(actor0, half(oam, actorAt + 2));
        int[] playerSize = dimensions(player0, half(oam, playerAt + 2));
        if (actorSize == null || playerSize == null
                || actorSize[0] < 16 || actorSize[1] < 16) return null;
        int actorX = screenX(half(oam, actorAt + 2) & 511);
        int actorY = screenY(actor0 & 255);
        int playerX = screenX(half(oam, playerAt + 2) & 511);
        int playerY = screenY(player0 & 255);
        float dx = actorX + actorSize[0] * 0.5f
                - playerX - playerSize[0] * 0.5f;
        float dy = actorY + actorSize[1] - playerY - playerSize[1];
        if (Math.abs(dx) > 240 || Math.abs(dy) > 160) return null;
        float x = playerWorldX + dx / 16f;
        float y = playerWorldY + dy / 16f;
        if (Math.abs(x - expectedX) > 1.25f || Math.abs(y - expectedY) > 1.25f)
            return null;
        return new float[] {x, y};
    }

    private static boolean hidden(int attr0) {
        return (attr0 & 0x100) == 0 && (attr0 & 0x200) != 0;
    }

    private static int[] dimensions(int attr0, int attr1) {
        int shape = (attr0 >>> 14) & 3;
        int size = (attr1 >>> 14) & 3;
        if (shape == 0) {
            int edge = 8 << size;
            return new int[] {edge, edge};
        }
        if (shape == 1) {
            int[] width = {16, 32, 32, 64};
            int[] height = {8, 8, 16, 32};
            return new int[] {width[size], height[size]};
        }
        if (shape == 2) {
            int[] width = {8, 8, 16, 32};
            int[] height = {16, 32, 32, 64};
            return new int[] {width[size], height[size]};
        }
        return null;
    }

    private static int half(byte[] bytes, int at) {
        return (bytes[at] & 255) | ((bytes[at + 1] & 255) << 8);
    }

    private static int wrappedDelta(int current, int previous) {
        return ((current - previous + 256) & 511) - 256;
    }

    private static int screenX(int value) { return value > 256 ? value - 512 : value; }
    private static int screenY(int value) { return value > 160 ? value - 256 : value; }
}
