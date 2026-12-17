package com.chimeragaming.pixelnavigator.ui;

import android.util.Log;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** A fresh batched snapshot shared by the Unbound readers during one poll. */
public final class UnboundMemoryFrame {
    private static final ThreadLocal<Frame> CURRENT = new ThreadLocal<>();
    private static final long SAVE_POINTER = 0x03005008L;

    private static final class Frame {
        final Object client;
        final Method batch;
        final Constructor<?> pair;
        final LinkedHashMap<Long,Integer> learned = new LinkedHashMap<>();
        final LinkedHashMap<Long,Integer> needed = new LinkedHashMap<>();
        Map<Long,Integer> fixed;
        Map<Long,byte[]> bytes = new LinkedHashMap<>();
        long save;
        boolean active;
        int hits, misses;
        Frame(Object client) throws Exception {
            this.client = client;
            batch = client.getClass().getMethod("readBatch", List.class, long.class);
            pair = Class.forName("kotlin.Pair").getConstructor(Object.class, Object.class);
        }
        Map<Long,byte[]> fetch(Map<Long,Integer> ranges) throws Exception {
            List<Object> requests = new ArrayList<>();
            for (Map.Entry<Long,Integer> range : ranges.entrySet())
                requests.add(pair.newInstance(range.getKey(), range.getValue()));
            return (Map<Long,byte[]>) batch.invoke(client, requests, 100L);
        }
    }

    private UnboundMemoryFrame() {}

    private static byte[] slice(Frame frame, long address, int count) {
        if (count < 0) return null;
        for (Map.Entry<Long,byte[]> range : frame.bytes.entrySet()) {
            long offset = address - range.getKey();
            byte[] data = range.getValue();
            if (offset >= 0 && offset <= data.length && count <= data.length-offset)
                return Arrays.copyOfRange(data, (int) offset, (int) offset+count);
        }
        return null;
    }

    private static long pointer(byte[] data) {
        if (data == null || data.length != 4) return 0;
        return (data[0]&255L) | ((data[1]&255L)<<8) | ((data[2]&255L)<<16) | ((data[3]&255L)<<24);
    }

    public static void begin(Object client) {
        Frame frame = CURRENT.get();
        try {
            if (frame == null || frame.client != client) {
                frame = new Frame(client);
                CURRENT.set(frame);
            }
            frame.active = false;
            frame.bytes.clear();
            frame.hits = frame.misses = 0;
            frame.needed.clear();
            Map<Long,Integer> ranges = new LinkedHashMap<>();
            ranges.put(0x03005000L, 32);
            ranges.put(0x02036DFCL, 1024);
            ranges.put(0x0202063CL, 4352);
            ranges.put(0x07000000L, 1024);
            ranges.put(0x05000200L, 512);
            ranges.put(0x02024029L, 1);
            ranges.put(0x02024284L, 600);
            ranges.put(0x0203B174L, 512);
            ranges.put(0x0203B3A6L, 2);
            if (frame.save >= 0x02000000L && frame.save+4096 <= 0x02040000L)
                ranges.put(frame.save, 4096);
            frame.fixed = new LinkedHashMap<>(ranges);
            for (Map.Entry<Long,Integer> range : frame.learned.entrySet())
                ranges.put(range.getKey(), Math.max(range.getValue(), ranges.containsKey(range.getKey()) ? ranges.get(range.getKey()) : 0));
            frame.bytes = frame.fetch(ranges);
            long save = pointer(slice(frame, SAVE_POINTER, 4));
            if (save != frame.save && save >= 0x02000000L && save+4096 <= 0x02040000L) {
                Map<Long,Integer> changed = new LinkedHashMap<>();
                changed.put(save, 4096);
                changed.put(SAVE_POINTER, 4);
                Map<Long,byte[]> fetched = frame.fetch(changed);
                if (pointer(fetched.get(SAVE_POINTER)) != save) {
                    frame.bytes.clear();
                    frame.save = 0;
                    return;
                }
                frame.bytes.putAll(fetched);
            }
            frame.save = save;
            frame.active = true;
        } catch (Exception error) {
            if (frame != null) { frame.active = false; frame.bytes.clear(); }
            Log.w("UnboundMemoryFrame", "Unable to batch current game memory", error);
        }
    }

    public static void end() {
        Frame frame = CURRENT.get();
        if (frame != null) {
            frame.active = false;
            frame.bytes.clear();
            frame.learned.clear();
            frame.learned.putAll(frame.needed);
            frame.needed.clear();
        }
    }

    /** Null means the normal client must perform a fresh read. Other games bypass this. */
    public static byte[] read(Object client, long address, int count) {
        Frame frame = CURRENT.get();
        if (frame == null || !frame.active || frame.client != client) return null;
        byte[] result = slice(frame, address, count);
        boolean fixed = false;
        for (Map.Entry<Long,Integer> range : frame.fixed.entrySet()) {
            if (address >= range.getKey() && address+count <= range.getKey()+range.getValue()) {
                fixed = true;
                break;
            }
        }
        if (!fixed && count > 0 && count <= 16384 && address >= 0x02000000L && address+count <= 0x0A000000L) {
            long start = address & ~127L;
            int length = (int) Math.min(16384L, ((address+count-start+127)/128)*128);
            if (address+count <= start+length) {
                frame.needed.put(start, Math.max(length, frame.needed.containsKey(start) ? frame.needed.get(start) : 0));
                while (frame.needed.size() > 64) frame.needed.remove(frame.needed.keySet().iterator().next());
            }
        }
        if (result != null) frame.hits++; else frame.misses++;
        return result;
    }

    public static void written(Object client, long address, byte[] value) {
        Frame frame = CURRENT.get();
        if (frame == null || frame.client != client || !frame.active || value == null) return;
        frame.bytes.entrySet().removeIf(range -> address < range.getKey()+range.getValue().length && address+value.length > range.getKey());
    }

    public static int hits() { Frame frame = CURRENT.get(); return frame == null ? 0 : frame.hits; }
    public static int misses() { Frame frame = CURRENT.get(); return frame == null ? 0 : frame.misses; }
}
