package com.chimeragaming.pixelnavigator.games.castlevaniacotm;

import android.graphics.Bitmap;
import android.util.Log;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/** Places Nathan on the castle sheet using the game's room grid and world coordinates. */
public final class CotmCoordinates {
    private static final Map<Object, Session> SESSIONS = new WeakHashMap<>();
    private static volatile boolean left;
    public static boolean facingLeft() { return left; }
    private static final int[] ROOM_COUNTS = {6, 26, 8, 25, 4, 26, 9, 28, 26, 24, 20, 6, 21, 3, 25};
    private static final float SCALE = 0.25f;
    private CotmCoordinates() {}

    public static synchronized float[] frame(Object client, Bitmap castle) {
        return frame(client, castle, null);
    }

    public static synchronized float[] frame(Object client, Bitmap castle, Map<Long, byte[]> initial) {
        try {
            Map<Long, byte[]> snapshot = initial == null ? readBatch(client) : initial;
            if (!playing(snapshot)) return null;
            Session session = SESSIONS.get(client);
            if (session == null) {
                session = loadRooms(client);
                if (session == null) return null;
                // Loading the immutable room table can span frames. Use the current game state.
                snapshot = readBatch(client);
                if (!playing(snapshot)) return null;
                SESSIONS.put(client, session);
            }
            byte[] location = snapshot.get(0x020253fcL);
            byte[] player = snapshot.get(0x02000034L);
            byte[] layer = snapshot.get(0x02023130L);
            if (location == null || location.length != 2 || player == null || player.length != 8
                    || layer == null || layer.length != 64) return null;
            int area = location[0] & 255, room = location[1] & 255;
            if (area >= ROOM_COUNTS.length || room >= ROOM_COUNTS[area]) return null;
            float x = i32(player, 0) / 65536f, y = i32(player, 4) / 65536f;
            int width = u16(layer, 16) * 32, height = u16(layer, 18) * 32;
            if (width <= 0 || height <= 0 || x < -32 || y < -32
                    || x > width + 32 || y > height + 32) return null;
            // Each castle-grid cell is 256 game pixels. The sheet crops three columns and one row,
            // then adds a four-pixel border. This fixes the origin even for identical corridors.
            int originX = session.x[area][room] * 64 - 188;
            int originY = session.y[area][room] * 64 - 60;
            int key = (area << 8) | room;
            if (session.room == key && session.hasPosition && Math.abs(x - session.playerX) > .1f) left = x < session.playerX;
            if (initial != null) left = CotmEntities.playerFacing(initial, left);
            session.playerX = x; session.hasPosition = true;
            if (session.room != key) {
                session.room = key;
                Log.i("CotmCoordinates", "Room " + area + "/" + room + " at " + originX + "," + originY);
            }
            return new float[]{area, room, originX + x * SCALE, originY + y * SCALE,
                    originX + u16(layer, 60) * SCALE, originY + u16(layer, 62) * SCALE};
        } catch (Exception e) {
            // A disconnected or closed memory socket is a waiting state, not an app crash.
            return null;
        }
    }

    private static boolean playing(Map<Long, byte[]> snapshot) {
        byte[] header = snapshot.get(0x080000a0L);
        byte[] flags = snapshot.get(0x020045d8L);
        return header != null && header.length == 30 && flags != null && flags.length == 1 && flags[0] == 6
                && "DRACULA AGB1".equals(new String(header, 0, 12, StandardCharsets.US_ASCII))
                && "AAME".equals(new String(header, 12, 4, StandardCharsets.US_ASCII)) && (header[18] & 255) == 150;
    }

    private static Session loadRooms(Object client) throws Exception {
        byte[] pointers = read(client, 0x0866eb08L, 60);
        if (pointers == null) return null;
        long base = u32(pointers, 0);
        long end = u32(pointers, 56) + ROOM_COUNTS[14] * 2;
        if (base < 0x08000000L || end > 0x08800000L || end <= base || end - base > 16384) return null;
        byte[] origins = read(client, base, (int)(end - base));
        if (origins == null) return null;
        Session session = new Session();
        for (int area = 0; area < ROOM_COUNTS.length; area++) {
            long offset = u32(pointers, area * 4) - base;
            if (offset < 0 || offset + ROOM_COUNTS[area] * 2 > origins.length) return null;
            session.x[area] = new int[ROOM_COUNTS[area]];
            session.y[area] = new int[ROOM_COUNTS[area]];
            for (int room = 0; room < ROOM_COUNTS[area]; room++) {
                int at = (int)offset + room * 2;
                int x = origins[at] & 255, y = origins[at + 1] & 255;
                if (x < 3 || x > 49 || y < 1 || y > 40) return null;
                session.x[area][room] = x;
                session.y[area][room] = y;
            }
        }
        return session;
    }

    private static byte[] read(Object client, long address, int count) throws Exception {
        Method method = client.getClass().getMethod("read", long.class, int.class);
        byte[] bytes = (byte[]) method.invoke(client, address, count);
        return bytes != null && bytes.length == count ? bytes : null;
    }
    @SuppressWarnings("unchecked")
    private static Map<Long, byte[]> readBatch(Object client) throws Exception {
        Constructor<?> pair = Class.forName("kotlin.Pair").getConstructor(Object.class, Object.class);
        List<Object> requests = new ArrayList<>();
        requests.add(pair.newInstance(0x080000a0L, 30));
        requests.add(pair.newInstance(0x020045d8L, 1));
        requests.add(pair.newInstance(0x020253fcL, 2));
        requests.add(pair.newInstance(0x02000034L, 8));
        requests.add(pair.newInstance(0x02023130L, 64));
        Method method = client.getClass().getMethod("readBatch", List.class, long.class);
        return (Map<Long, byte[]>) method.invoke(client, requests, 100L);
    }
    private static int u16(byte[] b, int i) { return (b[i] & 255) | ((b[i + 1] & 255) << 8); }
    private static int i32(byte[] b, int i) { return u16(b, i) | (u16(b, i + 2) << 16); }
    private static long u32(byte[] b, int i) { return i32(b, i) & 0xffffffffL; }
    private static final class Session {
        final int[][] x = new int[15][], y = new int[15][];
        int room = -1;
        float playerX;
        boolean hasPosition;
    }
}
