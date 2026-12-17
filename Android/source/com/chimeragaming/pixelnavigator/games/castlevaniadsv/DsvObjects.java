package com.chimeragaming.pixelnavigator.games.castlevaniadsv;

/** Resolves native gate movement while keeping unloaded objects at their ROM placement. */
public final class DsvObjects {
    private DsvObjects() {}
    public static float[] unloadedAffine(int subtype, boolean changed) {
        // Native GBA pivots and final angles for the ramp and Entrance drawbridge.
        int angle = changed ? (subtype == 0x27 ? 0xc000 : 0x2000) : 0;
        double radians = angle * Math.PI * 2 / 65536;
        float a = Math.round(Math.cos(radians) * 256), b = Math.round(Math.sin(radians) * 256);
        float determinant = a * a + b * b;
        float c = a * 256 / determinant, s = b * 256 / determinant;
        float x = subtype == 0x27 ? 192 : 104, y = subtype == 0x27 ? 128 : 0;
        float targetX = subtype == 0x27 ? 1440 : 512, targetY = subtype == 0x27 ? 144 : 64;
        return new float[]{c,s,targetX-c*x-s*y,-s,c,targetY+s*x-c*y,0,0,1};
    }
    public static Pose gate(int subtype, int closedFrame, float x, float y, boolean open,
            DsvEntities.Entity live, float cameraX, float cameraY) {
        boolean loaded = live != null && live.x >= cameraX - 32 && live.x <= cameraX + 272
                && live.y >= cameraY - 112 && live.y <= cameraY + 272;
        if (loaded && live.hidden) return null;
        int frame = loaded ? live.spriteFrame : closedFrame;
        if (subtype == 0x0a) return new Pose(x, loaded ? live.y : y - (open ? 96 : 0), frame, false);
        int motion = loaded ? Math.max(0, Math.min(48, live.motion)) : open ? 48 : 0;
        if (motion == 48) return null;
        return new Pose(x, y - motion, frame, true);
    }
    public static final class Pose {
        public final float x, y;
        public final int frame;
        public final boolean clipped;
        Pose(float x, float y, int frame, boolean clipped) {
            this.x = x; this.y = y; this.frame = frame; this.clipped = clipped;
        }
    }
}
