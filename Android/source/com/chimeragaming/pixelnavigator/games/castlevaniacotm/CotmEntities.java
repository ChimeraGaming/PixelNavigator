package com.chimeragaming.pixelnavigator.games.castlevaniacotm;

import java.lang.reflect.Constructor;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Reads the native object pool and its allocated gameplay records in one batch. */
public final class CotmEntities {
    private CotmEntities() {}
    public static Map<Long, byte[]> snapshot(Object client) {
        try {
            Constructor<?> pair = Class.forName("kotlin.Pair").getConstructor(Object.class, Object.class);
            List<Object> requests = new ArrayList<>();
            requests.add(pair.newInstance(0x080000a0L, 30));
            requests.add(pair.newInstance(0x02025368L, 0x818));
            requests.add(pair.newInstance(0x02023130L, 64));
            requests.add(pair.newInstance(0x02020bd8L, 2048));
            for (int offset = 0; offset < 0x4000; offset += 4096)
                requests.add(pair.newInstance(0x03000000L + offset, 4096));
            for (int offset = 0; offset < 0xa260; offset += 4096)
                requests.add(pair.newInstance(0x02000000L + offset, Math.min(4096, 0xa260 - offset)));
            @SuppressWarnings("unchecked") Map<Long, byte[]> result = (Map<Long, byte[]>)client.getClass()
                    .getMethod("readBatch", List.class, long.class).invoke(client, requests, 100L);
            if (result == null) return null;
            byte[] pool = new byte[0xa260];
            for (int offset = 0; offset < pool.length; offset += 4096) {
                int count = Math.min(4096, pool.length - offset);
                byte[] chunk = result.get(0x02000000L + offset);
                if (chunk == null || chunk.length != count) return null;
                System.arraycopy(chunk, 0, pool, offset, count);
            }
            byte[] flags = result.get(0x02025368L), layer = result.get(0x02023130L);
            byte[] placements = result.get(0x02020bd8L);
            if (flags == null || flags.length != 0x818 || layer == null || layer.length != 64
                    || placements == null || placements.length != 2048) return null;
            Map<Long, byte[]> joined = new HashMap<>(result);
            byte[] graphics = new byte[0x4000];
            for (int offset = 0; offset < graphics.length; offset += 4096) {
                byte[] chunk = result.get(0x03000000L + offset);
                if (chunk == null || chunk.length != 4096) return null;
                System.arraycopy(chunk, 0, graphics, offset, 4096);
            }
            joined.put(0x03000000L, graphics);
            joined.put(0x02000000L, pool);
            joined.put(0x02000034L, slice(pool, 0x34, 8));
            joined.put(0x020045d8L, slice(pool, 0x45d8, 1));
            joined.put(0x020253fcL, slice(flags, 0x94, 2));
            return joined;
        } catch (Exception disconnected) { return null; }
    }
    public static List<Entity> parse(Map<Long, byte[]> snapshot, Map<Integer, Integer> types) {
        byte[] pool = snapshot.get(0x02000000L), globals = snapshot.get(0x02025368L);
        byte[] references = snapshot.get(0x02020bd8L);
        List<Entity> result = new ArrayList<>();
        if (pool == null || globals == null || references == null) return result;
        long first = u32(globals, 0x814), end = u32(globals, 0x80c);
        if (first != 0x02004460L || end < first || end > 0x0200a260L
                || (end - first) % 0xbc != 0) return result;
        // The second allocation pool holds boss body controllers and additional actors.
        long secondaryEnd = u32(globals, 0x810);
        if (secondaryEnd >= end && secondaryEnd <= 0x0200a260L && (secondaryEnd - first) % 0xbc == 0)
            end = secondaryEnd;
        for (int at = 0x4460; at + 0xbc <= end - 0x02000000L; at += 0xbc) {
            int type = u16(pool, at) & 0x3fff;
            if (type == 0) continue;
            long dataPointer = u32(pool, at + 0x3c);
            if (dataPointer < 0x02000158L || dataPointer + 0x30 > 0x02004000L) continue;
            int data = (int)(dataPointer - 0x02000000L);
            Integer expected = types.get(type);
            boolean enemy = expected != null;
            boolean candle = type == 0x1de || type == 0x1df;
            boolean item = type >= 0x1e2 && type <= 0x1e8;
            if (!enemy && !candle && !item) continue;
            int id = enemy ? u16(pool, data + 0x1c) : -1;
            if (enemy && id != expected) continue;
            int hp = enemy ? i32(pool, data + 0x18) : -1;
            if (enemy && (hp < -65535 || hp > 65535)) continue;
            int xy = data + (candle ? 0 : 8);
            float x = i32(pool, xy) / 65536f, y = i32(pool, xy + 4) / 65536f;
            if (x < -128 || y < -128 || x > 16384 || y > 16384) continue;
            long placement = 0;
            long link = u32(pool, at + 0xac);
            if (link >= 0x02020bd8L && link + 8 <= 0x02020bd8L + references.length && (link - 0x02020bd8L) % 8 == 0)
                placement = u32(references, (int)(link - 0x02020bd8L) + 4);
            byte[] graphicsPool = snapshot.get(0x03000000L);
            int graphics = (int)(u32(pool, at + 0x38) - 0x03000000L);
            int facing = graphicsPool != null && graphics >= 0 && graphics + 4 <= graphicsPool.length ? u16(graphicsPool, graphics + 2) : 0;
            result.add(new Entity(type, id, hp, u16(pool, at + 0x54), enemy, candle, x, y, placement,
                    (facing & 0x10) != 0, (facing & 0x20) != 0));
        }
        return result;
    }
    public static boolean playerFacing(Map<Long, byte[]> snapshot, boolean fallback) {
        byte[] pool = snapshot.get(0x02000000L), graphics = snapshot.get(0x03000000L);
        if (pool == null || graphics == null) return fallback;
        for (int at = 0x4460; at + 0xbc <= pool.length; at += 0xbc) if ((u16(pool, at) & 0x3fff) == 0x0b) {
            int pointer = (int)(u32(pool, at + 0x38) - 0x03000000L);
            if (pointer >= 0 && pointer + 4 <= graphics.length) return (u16(graphics, pointer + 2) & 0x10) != 0;
        }
        return fallback;
    }
    /** Mask 0x04 consumes a room placement; 0x02 alone means camera unload. */
    public static java.util.Set<Long> consumed(Map<Long, byte[]> snapshot) {
        java.util.Set<Long> result = new java.util.HashSet<>();
        byte[] references = snapshot.get(0x02020bd8L);
        if (references != null) for (int at = 0; at + 8 <= references.length; at += 8) {
            long pointer = u32(references, at + 4);
            if ((u16(references, at) & 4) != 0 && pointer >= 0x08000000L && pointer < 0x08800000L)
                result.add(pointer);
        }
        return result;
    }
    public static boolean event(byte[] globals, int flag) {
        int at = 12 + flag / 8;
        return flag >= 0 && globals != null && at < 0x80 && (globals[at] & (1 << (flag & 7))) != 0;
    }
    public static int u16(byte[] b, int at) { return (b[at] & 255) | ((b[at + 1] & 255) << 8); }
    public static int i32(byte[] b, int at) { return u16(b, at) | (u16(b, at + 2) << 16); }
    private static long u32(byte[] b, int at) { return i32(b, at) & 0xffffffffL; }
    private static byte[] slice(byte[] b, int at, int count) { return java.util.Arrays.copyOfRange(b, at, at + count); }
    public static final class Entity {
        public final int type, id, hp, variant;
        public final boolean enemy, candle, flipX, flipY;
        public final float x, y;
        public final long placement;
        Entity(int type, int id, int hp, int variant, boolean enemy, boolean candle, float x, float y, long placement, boolean flipX, boolean flipY) {
            this.type = type; this.id = id; this.hp = hp; this.variant = variant; this.enemy = enemy; this.candle = candle;
            this.x = x; this.y = y; this.placement = placement; this.flipX = flipX; this.flipY = flipY;
        }
    }
}
