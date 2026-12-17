package com.chimeragaming.pixelnavigator.games.castlevaniadsv;

import java.lang.reflect.Constructor;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** Reads active enemy and pickup slots without treating effects or projectiles as actors. */
public final class DsvEntities {
    private DsvEntities() {}

    public static List<Entity> read(Object client, boolean harmony, long expectedRoom, Map<Integer, Long> enemies) {
        try {
            int stride = harmony ? 0x80 : 0x84, first = harmony ? 0x14 : 0x1b, limit = harmony ? 0xf0 : 0xe0;
            long base = (harmony ? 0x02000418L : 0x020004e4L) + first * stride;
            long room = harmony ? 0x02000068L : 0x02000088L;
            long camera = harmony ? 0x0200a446L : 0x0200a09aL;
            int length = (limit - first) * stride;
            Constructor<?> pair = Class.forName("kotlin.Pair").getConstructor(Object.class, Object.class);
            List<Object> requests = new ArrayList<>();
            requests.add(pair.newInstance(room, 4));
            requests.add(pair.newInstance(camera, 6));
            for (int offset = 0; offset < length; offset += 4096)
                requests.add(pair.newInstance(base + offset, Math.min(4096, length - offset)));
            @SuppressWarnings("unchecked")
            Map<Long, byte[]> data = (Map<Long, byte[]>)client.getClass()
                    .getMethod("readBatch", List.class, long.class).invoke(client, requests, 100L);
            byte[] r = data.get(room), c = data.get(camera), bytes = new byte[length];
            if (r == null || r.length != 4 || (i32(r, 0) & 0xffffffffL) != expectedRoom
                    || c == null || c.length != 6) return null;
            for (int offset = 0; offset < length; offset += 4096) {
                byte[] chunk = data.get(base + offset);
                int count = Math.min(4096, length - offset);
                if (chunk == null || chunk.length != count) return null;
                System.arraycopy(chunk, 0, bytes, offset, count);
            }
            return parse(bytes, harmony, s16(c, 0), s16(c, 4), enemies);
        } catch (Exception disconnected) { return null; }
    }

    public static List<Entity> parse(byte[] bytes, boolean harmony, float cameraX, float cameraY, Map<Integer, Long> enemies) {
        List<Entity> result = new ArrayList<>();
        int stride = harmony ? 0x80 : 0x84;
        for (int at = 0; at + stride <= bytes.length; at += stride) {
            long update = (i32(bytes, at) & 0xffffffffL) & ~1L;
            if (update == 0) continue;
            int subtype = bytes[at + (harmony ? 0x3e : 0x36)] & 255;
            Long enemy = enemies.get(subtype);
            boolean isEnemy = enemy != null && (enemy & ~1L) == update;
            boolean boss = !harmony && isEnemy && ariaBoss(subtype);
            boolean dead = !harmony && isEnemy && (bytes[at + 0x3e] & 2) != 0;
            boolean placed = !harmony && (bytes[at + 0x59] & 2) != 0;
            boolean isPickup = harmony ? update == 0x080193b0L || update == 0x080192acL
                    : update == 0x08043dd0L || update == 0x080446d4L || update == 0x08044840L || update == 0x080d61f4L;
            boolean candle = harmony ? update == 0x08018f1cL : update == 0x08045ee0L;
            boolean platform = harmony && (subtype == 0x1e && update == 0x08021d44L
                    || subtype == 0x27 && update == 0x080241dcL);
            boolean gate = harmony && (subtype == 0x0a && update == 0x0801db38L
                    || subtype == 0x0d && update == 0x0801d6ccL || subtype == 0x14 && update == 0x0801dd10L);
            if (!isEnemy && !isPickup && !candle && !platform && !gate) continue;
            // Invisible spawn controllers are not enemies on the map.
            if (isEnemy && i32(bytes, at + 4) == 0 && !boss && !dead) continue;
            // Skeletal bosses intentionally hide their controller and draw separate body parts.
            if (boss && s16(bytes, at + 0x34) <= 0 && !dead) continue;
            if (!harmony && ((!dead && (bytes[at + 0x59] & 8) != 0)
                    || (!dead && !boss && (bytes[at + 0x58] & 0x20) != 0) || dead && !placed)) continue;
            if (harmony && (bytes[at + 0x61] & 8) != 0) continue;
            int position = at + (harmony ? 0x48 : 0x40);
            float x = i32(bytes, position) / 65536f + cameraX;
            float y = i32(bytes, position + 4) / 65536f + cameraY;
            int index = u16(bytes, at + (harmony ? 0x3a : 0x32));
            // SpawnSoul stores a zero-based soul index; placed pickups use one-based indices.
            if (!harmony && update == 0x080446d4L) index++;
            if (!harmony && update == 0x080d61f4L) { subtype = 0xfe; index = 0; }
            // Aria LoadRoomEntity copies the ROM placement ID to slot +0x37.
            result.add(new Entity(isEnemy, candle, platform, gate, subtype, index, x, y,
                    bytes[at + (harmony ? 0x3f : 0x37)] & 255,
                    bytes[at + 0x0a] & 255, harmony ? bytes[at + 0x67] & 255 : 0,
                    i32(bytes, at + 4) != 0, i32(bytes, at + 0x14), harmony ? (bytes[at + 0x60] & 0x20) != 0 : false,
                    !harmony && isEnemy ? Math.max(0, s16(bytes, at + 0x34)) : -1, dead, bytes[at + (harmony ? 0x60 : 0x58)]));
        }
        return result;
    }
    private static int u16(byte[] bytes, int at) { return (bytes[at] & 255) | ((bytes[at + 1] & 255) << 8); }
    public static boolean ariaBoss(int subtype) {
        return subtype == 0x21 || subtype == 0x36 || subtype == 0x3c || subtype == 0x45
                || subtype >= 0x6a && subtype <= 0x70;
    }
    private static int s16(byte[] bytes, int at) { return (short)u16(bytes, at); }
    private static int i32(byte[] bytes, int at) { return u16(bytes, at) | (u16(bytes, at + 2) << 16); }
    public static final class Entity {
        public final boolean enemy, candle, platform, gate, drawing, hidden, dead, flipX, flipY;
        public final int subtype, index, uniqueId, state, spriteFrame, motion, hp;
        public final float x, y;
        Entity(boolean enemy, boolean candle, boolean platform, boolean gate, int subtype, int index, float x, float y,
                int uniqueId, int state, int spriteFrame, boolean drawing, int motion, boolean hidden, int hp, boolean dead, int facing) {
            this.enemy = enemy; this.candle = candle; this.platform = platform; this.gate = gate;
            this.subtype = subtype; this.index = index; this.x = x; this.y = y;
            this.uniqueId = uniqueId; this.state = state; this.spriteFrame = spriteFrame; this.drawing = drawing;
            this.motion = motion; this.hidden = hidden;
            this.hp = hp;
            this.dead = dead;
            flipX = (facing & 0x40) != 0; flipY = (facing & 0x80) != 0;
        }
    }
}
