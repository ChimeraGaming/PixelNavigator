package com.chimeragaming.pixelnavigator.ui;

import android.graphics.PointF;
import android.util.SparseArray;
import android.util.SparseIntArray;

public final class EclatOam {
    private EclatOam() {}

    private static final SparseIntArray actorSlots = new SparseIntArray();
    private static final SparseIntArray frameSlotOwners = new SparseIntArray();
    private static final SparseArray<PointF> lastPositions = new SparseArray<>();
    private static int activeMap = -1;
    private static byte[] currentFrame;

    public static PointF liveWorldPosition(
            int[] actorInfo, byte[] oam,
            int actorSlot, int actorWidth, int actorHeight,
            int playerSlot, int playerWidth, int playerHeight,
            float playerMapX, float playerMapY) {
        if (actorInfo == null || actorInfo.length < 4) return null;
        if (actorInfo.length > 4) actorInfo[4] = -1;
        int actorMapX = actorInfo[0];
        int actorMapY = actorInfo[1];
        int actorLocalId = actorInfo[2];
        int mapKey = actorInfo[3];
        if (activeMap != mapKey) {
            actorSlots.clear();
            frameSlotOwners.clear();
            lastPositions.clear();
            currentFrame = null;
            activeMap = mapKey;
        }
        // A known event outside OAM retains its last observed world location.
        // Never reuse its former slot, which may now belong to another actor.
        if (actorSlot == -2) return lastPositions.get(actorLocalId);
        if (actorLocalId < 0 || oam == null || oam.length < 1024
                || playerSlot < 0 || playerSlot >= 128) return null;
        if (currentFrame != oam) {
            frameSlotOwners.clear();
            currentFrame = oam;
        }
        boolean hasLiveSlot = actorSlot >= 0 && actorSlot < 128;
        int preferred = hasLiveSlot ? actorSlot : actorSlots.get(actorLocalId, -1);
        boolean hasBoundSlot = preferred >= 0 && preferred < 128;

        float expectedX = (actorMapX - playerMapX) * 16.0f;
        float expectedY = (actorMapY - playerMapY) * 16.0f;
        int matchedSlot = -1;
        float bestError = Float.MAX_VALUE;
        // The scene reader identifies an active event's OAM slot. Scanning other
        // nearby slots in that case can attach the actor to scenery or an NPC.
        for (int slot = hasBoundSlot ? preferred : 0;
                slot < (hasBoundSlot ? preferred + 1 : 128); slot++) {
            if (slot == playerSlot) continue;
            int owner = frameSlotOwners.get(slot, -1);
            if (owner >= 0 && owner != actorLocalId) continue;
            int offset = slot * 8;
            int attr0 = unsignedShort(oam, offset);
            if (hidden(attr0)) continue;
            int attr1 = unsignedShort(oam, offset + 2);
            int width = spriteWidth(attr0, attr1);
            int height = spriteHeight(attr0, attr1);
            if (width < 16 || height < 16 || width > 64 || height > 64) continue;
            if (Math.abs(width - actorWidth) > 16 || Math.abs(height - actorHeight) > 16) continue;
            PointF position = relativeWorldPosition(oam, slot, width, height,
                    playerSlot, playerWidth, playerHeight, playerMapX, playerMapY);
            if (position == null) continue;
            float dx = (position.x - playerMapX) * 16.0f - expectedX;
            float dy = (position.y - playerMapY) * 16.0f - expectedY;
            // The scene reader supplies an exact OAM slot for active events.
            // Scripted actors can travel far from their original map tile.
            if (!hasBoundSlot && (Math.abs(dx) > 24 || Math.abs(dy) > 24)) continue;
            float error = dx * dx + dy * dy;
            if (slot == preferred) error -= 300;
            if (slot == actorSlot) error -= 1000;
            if (error < bestError) {
                bestError = error;
                matchedSlot = slot;
            }
        }
        if (matchedSlot < 0) return lastPositions.get(actorLocalId);
        if (actorInfo.length > 4) actorInfo[4] = matchedSlot;
        actorSlots.put(actorLocalId, matchedSlot);
        frameSlotOwners.put(matchedSlot, actorLocalId);
        int offset = matchedSlot * 8;
        PointF position = relativeWorldPosition(oam, matchedSlot,
                spriteWidth(unsignedShort(oam, offset), unsignedShort(oam, offset + 2)),
                spriteHeight(unsignedShort(oam, offset), unsignedShort(oam, offset + 2)),
                playerSlot, playerWidth, playerHeight, playerMapX, playerMapY);
        if (position != null) lastPositions.put(actorLocalId, position);
        return position != null ? position : lastPositions.get(actorLocalId);
    }

    public static PointF relativeWorldPosition(
            byte[] oam,
            int actorSlot, int actorWidth, int actorHeight,
            int playerSlot, int playerWidth, int playerHeight,
            float playerMapX, float playerMapY) {
        if (oam == null || oam.length < 1024
                || actorSlot < 0 || actorSlot >= 128
                || playerSlot < 0 || playerSlot >= 128) {
            return null;
        }
        int actorOffset = actorSlot * 8;
        int playerOffset = playerSlot * 8;
        int actorAttribute0 = unsignedShort(oam, actorOffset);
        int playerAttribute0 = unsignedShort(oam, playerOffset);
        if (hidden(actorAttribute0) || hidden(playerAttribute0)) return null;

        int actorX = unsignedShort(oam, actorOffset + 2) & 511;
        int playerAttribute1 = unsignedShort(oam, playerOffset + 2);
        int playerX = playerAttribute1 & 511;
        int actorY = actorAttribute0 & 255;
        int playerY = playerAttribute0 & 255;
        if (actorX > 256) actorX -= 512;
        if (playerX > 256) playerX -= 512;
        if (actorY > 160) actorY -= 256;
        if (playerY > 160) playerY -= 256;
        int oamPlayerWidth = spriteWidth(playerAttribute0, playerAttribute1);
        int oamPlayerHeight = spriteHeight(playerAttribute0, playerAttribute1);
        if (oamPlayerWidth > 0) playerWidth = oamPlayerWidth;
        if (oamPlayerHeight > 0) playerHeight = oamPlayerHeight;

        float centerDifference = actorX + actorWidth * 0.5f
                - playerX - playerWidth * 0.5f;
        float feetDifference = actorY + actorHeight - playerY - playerHeight;
        if (Math.abs(centerDifference) > 240 || Math.abs(feetDifference) > 160) return null;
        return new PointF(playerMapX + centerDifference / 16.0f,
                playerMapY + feetDifference / 16.0f);
    }

    private static int unsignedShort(byte[] bytes, int offset) {
        return (bytes[offset] & 255) | ((bytes[offset + 1] & 255) << 8);
    }

    private static boolean hidden(int attribute0) {
        return (attribute0 & 0x100) == 0 && (attribute0 & 0x200) != 0;
    }

    private static int spriteWidth(int attr0, int attr1) {
        int shape = (attr0 >>> 14) & 3;
        int size = (attr1 >>> 14) & 3;
        if (shape == 0) return 8 << size;
        if (shape == 1) return size == 0 ? 16 : size == 3 ? 64 : 32;
        if (shape == 2) return size < 2 ? 8 : size == 2 ? 16 : 32;
        return 0;
    }

    private static int spriteHeight(int attr0, int attr1) {
        int shape = (attr0 >>> 14) & 3;
        int size = (attr1 >>> 14) & 3;
        if (shape == 0) return 8 << size;
        if (shape == 1) return size < 2 ? 8 : size == 2 ? 16 : 32;
        if (shape == 2) return size == 0 ? 16 : size == 3 ? 64 : 32;
        return 0;
    }
}
