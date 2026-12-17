package com.chimeragaming.pixelnavigator.games.castlevaniadsv;

import java.lang.reflect.Constructor;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** Reads the active room and camera-relative player position in the original USA GBA games. */
public final class DsvCoordinates {
    private DsvCoordinates() {}

    public static Frame frame(Object client, boolean harmony) {
        try {
            long mode = harmony ? 0x0200000cL : 0x02000010L;
            long room = harmony ? 0x02000068L : 0x02000088L;
            long player = harmony ? 0x02000460L : 0x02000524L;
            long camera = harmony ? 0x0200a446L : 0x0200a09aL;
            long pickups = harmony ? 0x02000314L : 0x0200033cL;
            Constructor<?> pair = Class.forName("kotlin.Pair").getConstructor(Object.class, Object.class);
            List<Object> requests = new ArrayList<>();
            requests.add(pair.newInstance(0x080000a0L, 30));
            requests.add(pair.newInstance(mode, harmony ? 2 : 86));
            requests.add(pair.newInstance(room, 4));
            requests.add(pair.newInstance(player, 25));
            requests.add(pair.newInstance(camera, 6));
            requests.add(pair.newInstance(pickups, harmony ? 64 : 68));
            if (!harmony) { requests.add(pair.newInstance(0x020000a1L, 1)); requests.add(pair.newInstance(0x02013266L, 1)); }
            else { requests.add(pair.newInstance(0x03002b38L, 16)); requests.add(pair.newInstance(0x020184f8L, 4)); }
            @SuppressWarnings("unchecked")
            Map<Long, byte[]> bytes = (Map<Long, byte[]>)client.getClass()
                    .getMethod("readBatch", List.class, long.class).invoke(client, requests, 100L);
            byte[] header = bytes.get(0x080000a0L), state = bytes.get(mode);
            if (header == null || header.length != 30 || state == null || state.length != (harmony ? 2 : 86)
                    || state[0] != (harmony ? 3 : 4) || state[1] != 0
                    || (!harmony && state[0x54] != 1)
                    || !new String(header, 0, 16, StandardCharsets.US_ASCII)
                        .equals(harmony ? "CASTLEVANIA1ACHE" : "CASTLEVANIA2A2CE")
                    || (header[18] & 255) != 150 || header[28] != 0) return null;
            byte[] r = bytes.get(room), p = bytes.get(player), c = bytes.get(camera);
            byte[] flags = bytes.get(pickups), gameMode = harmony ? new byte[]{1} : bytes.get(0x020000a1L);
            if (r == null || r.length != 4 || p == null || p.length != 25 || c == null || c.length != 6) return null;
            if (flags == null || flags.length != (harmony ? 64 : 68) || gameMode == null || gameMode.length != 1) return null;
            long pointer = i32(r, 0) & 0xffffffffL;
            if (pointer < 0x08000000L || pointer > 0x087ffffcL || (pointer & 3) != 0) return null;
            float cameraX = s16(c, 0), cameraY = s16(c, 4);
            float x = i32(p, 0) / 65536f + cameraX;
            float y = i32(p, 4) / 65536f + cameraY;
            byte[] matrix = harmony ? bytes.get(0x03002b38L) : null;
            byte[] character = bytes.get(harmony ? 0x020184f8L : 0x02013266L);
            if (character == null || character.length != (harmony ? 4 : 1)) return null;
            int activeCharacter = harmony ? i32(character, 0) : character[0] & 255;
            if (activeCharacter < 0 || activeCharacter > (harmony ? 2 : 1)) return null;
            return new Frame(pointer, x, y, cameraX, cameraY, flags, gameMode[0], activeCharacter, p[24],
                    matrix == null || matrix.length != 16 ? null : affineTransform(matrix, cameraX, cameraY));
        } catch (Exception disconnected) {
            return null;
        }
    }

    private static int s16(byte[] bytes, int offset) {
        return (short)((bytes[offset] & 255) | ((bytes[offset + 1] & 255) << 8));
    }
    private static int i32(byte[] bytes, int offset) {
        return (s16(bytes, offset) & 65535) | (s16(bytes, offset + 2) << 16);
    }
    public static float[] affineTransform(byte[] bytes, float cameraX, float cameraY) {
        float a = s16(bytes, 0), b = s16(bytes, 2), c = s16(bytes, 4), d = s16(bytes, 6);
        float determinant = a * d - b * c;
        if (Math.abs(determinant) < 1) return null;
        float x = i32(bytes, 8), y = i32(bytes, 12);
        return new float[]{256 * d / determinant, -256 * b / determinant, (-d * x + b * y) / determinant + cameraX,
                -256 * c / determinant, 256 * a / determinant, (c * x - a * y) / determinant + cameraY, 0, 0, 1};
    }
    public static final class Frame {
        public final long room;
        public final float x, y, cameraX, cameraY;
        public final boolean hardMode, julius, flipX, flipY;
        public final int character;
        public final float[] affine;
        private final byte[] pickups;
        private final byte[] events;
        private final int defeatedBosses;
        Frame(long room, float x, float y, float cameraX, float cameraY, byte[] pickups, int mode, int character, int facing, float[] affine) {
            this.room = room;
            this.x = x;
            this.y = y;
            this.cameraX = cameraX;
            this.cameraY = cameraY;
            boolean harmony = pickups.length == 64;
            this.events = java.util.Arrays.copyOfRange(pickups, 0, harmony ? 12 : 8);
            this.pickups = java.util.Arrays.copyOfRange(pickups, harmony ? 28 : 36, harmony ? 64 : 56);
            defeatedBosses = harmony ? 0 : (pickups[66] & 255) | ((pickups[67] & 255) << 8);
            hardMode = (mode & 0x10) != 0;
            this.character = character;
            julius = !harmony && character == 1;
            this.affine = affine;
            flipX = (facing & 0x40) != 0; flipY = (facing & 0x80) != 0;
        }
        public boolean collected(int flag) {
            return flag >= 0 && flag < pickups.length * 8 && (pickups[flag / 8] & (1 << (flag & 7))) != 0;
        }
        public boolean event(int flag) {
            return flag >= 0 && flag < events.length * 8 && (events[flag / 8] & (1 << (flag & 7))) != 0;
        }
        public boolean bossDefeated(int flag) {
            return flag >= 0 && flag < 16 && (defeatedBosses & (1 << flag)) != 0;
        }
    }
}
