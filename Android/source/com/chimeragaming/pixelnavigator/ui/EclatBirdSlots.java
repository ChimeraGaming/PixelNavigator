package com.chimeragaming.pixelnavigator.ui;

import android.util.SparseIntArray;

public final class EclatBirdSlots {
    private EclatBirdSlots() {}

    private static final SparseIntArray actorTiles = new SparseIntArray();
    private static final SparseIntArray actorGraphics = new SparseIntArray();
    private static int playerTile = -1;
    private static int activeMap = -1;

    public static synchronized SparseIntArray match(byte[] events, byte[] sprites, byte[] oam,
            int mapKey) {
        SparseIntArray slots = new SparseIntArray();
        actorTiles.clear();
        actorGraphics.clear();
        playerTile = -1;
        activeMap = mapKey;
        if (events == null || sprites == null || oam == null
                || events.length < 16 * 36 || sprites.length < 16 * 68 || oam.length < 1024) {
            activeMap = -1;
            return slots;
        }
        if (!hidden(half(sprites, 0))) playerTile = half(sprites, 4);
        boolean[] claimed = new boolean[128];
        for (int event = 0; event < 16; event++) {
            int at = event * 36;
            if ((events[at] & 1) == 0) continue;
            int eventMapKey = ((events[at + 10] & 255) << 8) | (events[at + 9] & 255);
            if (eventMapKey != activeMap) continue;
            int localId = events[at + 8] & 255;
            int graphicsId = events[at + 5] & 255;
            int spriteId = events[at + 4] & 255;
            if (spriteId >= 16) continue;
            int spriteAt = spriteId * 68;
            int source0 = half(sprites, spriteAt);
            int source1 = half(sprites, spriteAt + 2);
            int source2 = half(sprites, spriteAt + 4);
            if (localId == 255 || localId == 0 && graphicsId == 0x80) {
                if (!hidden(source0)) playerTile = source2;
                continue;
            }
            if (localId == 0) continue;
            actorGraphics.put(localId, graphicsId);
            // A hidden source sprite is known, but has no safe live OAM identity.
            if (hidden(source0)) {
                actorTiles.put(localId, -2);
                continue;
            }
            actorTiles.put(localId, source2);

            int bestSlot = -1;
            int bestScore = Integer.MAX_VALUE;
            boolean bestExactTiles = false;
            for (int slot = 0; slot < 128; slot++) {
                if (claimed[slot]) continue;
                int oamAt = slot * 8;
                int target0 = half(oam, oamAt);
                int target1 = half(oam, oamAt + 2);
                int target2 = half(oam, oamAt + 4);
                if (hidden(target0) || (source0 & 0xc000) != (target0 & 0xc000)
                        || (source1 & 0xc000) != (target1 & 0xc000)
                        || ((source2 ^ target2) & 0xf000) != 0) continue;
                boolean exactTiles = (source2 & 1023) == (target2 & 1023);
                int dx = wrappedDifference(source1 & 511, target1 & 511, 512);
                int dy = wrappedDifference(source0 & 255, target0 & 255, 256);
                // Exact tile allocation follows a scripted actor even when it
                // moves far from the event's authored map position.
                if (!exactTiles && (bestExactTiles
                        || Math.abs(dx) > 24 || Math.abs(dy) > 16)) continue;
                int score = dx * dx + dy * dy + (exactTiles ? 0 : 1000);
                if ((exactTiles && !bestExactTiles)
                        || (exactTiles == bestExactTiles && score < bestScore)) {
                    bestScore = score;
                    bestSlot = slot;
                    bestExactTiles = exactTiles;
                }
            }
            if (bestSlot >= 0 && (bestExactTiles || bestScore < 1200)) {
                slots.put(localId, bestSlot);
                claimed[bestSlot] = true;
            }
        }
        return slots;
    }

    // -3 means not managed in this map; -2 means a known actor is off screen.
    // OAM indices change as other sprites enter and leave.
    public static synchronized int currentSlot(byte[] oam, int mapKey, int localId,
            int graphicsId, boolean player) {
        if (oam == null || oam.length < 1024) return -3;
        if (mapKey != activeMap) return -2;
        int tile;
        if (player) {
            tile = playerTile;
        } else {
            // An authored actor absent from the current ObjectEvent list has
            // no live hardware slot. Its former slot may now belong to another actor.
            if (localId < 0) return -3;
            if (actorGraphics.get(localId, -1) != graphicsId) return -2;
            tile = actorTiles.get(localId, -1);
        }
        if (tile == -1) return -2;
        if (tile == -2) return -2;
        int matched = -1;
        for (int slot = 0; slot < 128; slot++) {
            int at = slot * 8;
            if (hidden(half(oam, at)) || half(oam, at + 4) != tile) continue;
            if (matched >= 0) return -2; // Leave the slot unassigned when actor identity is ambiguous.
            matched = slot;
        }
        return matched >= 0 ? matched : -2;
    }

    private static int half(byte[] bytes, int at) {
        return (bytes[at] & 255) | ((bytes[at + 1] & 255) << 8);
    }

    private static boolean hidden(int attribute0) {
        return (attribute0 & 0x100) == 0 && (attribute0 & 0x200) != 0;
    }

    private static int wrappedDifference(int first, int second, int modulus) {
        int difference = second - first;
        if (difference > modulus / 2) difference -= modulus;
        if (difference < -modulus / 2) difference += modulus;
        return difference;
    }
}
