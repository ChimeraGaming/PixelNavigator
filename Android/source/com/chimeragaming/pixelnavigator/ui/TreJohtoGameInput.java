package com.chimeragaming.pixelnavigator.ui;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Sends one GBA button press through the live TRE Johto cartridge callbacks. */
public final class TreJohtoGameInput implements AutoCloseable {
    public interface Memory {
        byte[] read(long address, int size) throws Exception;
        void write(long address, byte[] value) throws Exception;
        default Map<Long, byte[]> readBatch(long[] addresses, int[] sizes) throws Exception {
            Map<Long, byte[]> result = new HashMap<>();
            for (int index = 0; index < addresses.length; index++)
                result.put(addresses[index], read(addresses[index], sizes[index]));
            return result;
        }
        void close();
    }

    public static final int A = 1, B = 2, SELECT = 4, START = 8;
    public static final int RIGHT = 16, LEFT = 32, UP = 64, DOWN = 128;
    public static final int R = 256, L = 512;

    private static final long MAIN = 0x030032e0L;
    private static final long SCRATCH = 0x0203ff00L;
    private static final long MAILBOX = SCRATCH + 0x40;
    private static final int HOOK = (int) SCRATCH | 1;
    private static final byte[] GAME_CODE = {'B', 'P', 'E', 'E'};
    private static final byte[] MASTER_BALL = {
            (byte) 0xc7, (byte) 0xd5, (byte) 0xe7, (byte) 0xe8,
            (byte) 0xd9, (byte) 0xe6, 0, (byte) 0xbc,
            (byte) 0xd5, (byte) 0xe0, (byte) 0xe0, (byte) 0xff,
            0, 0, 4, 0};
    private static final byte[] RARE_CANDY = {
            (byte) 0xcc, (byte) 0xd5, (byte) 0xe6, (byte) 0xd9,
            0, (byte) 0xbd, (byte) 0xd5, (byte) 0xe2,
            (byte) 0xd8, (byte) 0xed, (byte) 0xff, 0,
            0, 0, 101, 0};
    private static final int[] CODE = {
            0xb4ff, 0x4809, 0x8801, 0x2900, 0xd009, 0x4a08,
            0x8813, 0x430b, 0x8013, 0x4a07, 0x8813, 0x430b,
            0x8013, 0x2100, 0x8001, 0x4b05, 0x469c, 0xbcff,
            0x4760, 0x46c0};

    private final Memory memory;
    private boolean closed;
    private long hookedCallback;
    private int originalCallback;
    private byte[] originalScratch;
    private long lastConsumedFrame;

    public TreJohtoGameInput() throws Exception {
        Object client = Class.forName("com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient")
                .getConstructor().newInstance();
        Method read = client.getClass().getMethod("read", long.class, int.class);
        Method write = client.getClass().getMethod("write", long.class, byte[].class);
        Method close = client.getClass().getMethod("close");
        Method batch = client.getClass().getMethod("readBatch", List.class, long.class);
        Constructor<?> pair = Class.forName("kotlin.Pair").getConstructor(Object.class, Object.class);
        memory = new Memory() {
            public byte[] read(long address, int size) throws Exception {
                return (byte[]) read.invoke(client, address, size);
            }
            public void write(long address, byte[] value) throws Exception {
                if (!Boolean.TRUE.equals(write.invoke(client, address, value)))
                    throw new IllegalStateException("Game input write failed.");
            }
            @SuppressWarnings("unchecked")
            public Map<Long, byte[]> readBatch(long[] addresses, int[] sizes) throws Exception {
                List<Object> requests = new ArrayList<>(addresses.length);
                for (int index = 0; index < addresses.length; index++)
                    requests.add(pair.newInstance(addresses[index], sizes[index]));
                return (Map<Long, byte[]>) batch.invoke(client, requests, 250L);
            }
            public void close() {
                try { close.invoke(client); } catch (Exception ignored) { }
            }
        };
    }

    public TreJohtoGameInput(Memory memory) {
        if (memory == null) throw new IllegalArgumentException("Memory is required.");
        this.memory = memory;
    }

    private byte[] read(long address, int size) throws Exception {
        Exception failure = null;
        for (int attempt = 0; attempt < 3; attempt++) {
            try {
                byte[] result = memory.read(address, size);
                if (result != null && result.length == size) return result;
                failure = new IllegalStateException("Game input read was incomplete.");
            } catch (Exception error) { failure = error; }
            if (attempt < 2) Thread.sleep(2);
        }
        throw new IllegalStateException("Game input read failed.", failure);
    }

    private static int word(byte[] data) {
        return (data[0] & 255) | ((data[1] & 255) << 8)
                | ((data[2] & 255) << 16) | ((data[3] & 255) << 24);
    }

    private static byte[] word(int value) {
        return new byte[]{(byte) value, (byte) (value >> 8),
                (byte) (value >> 16), (byte) (value >> 24)};
    }

    private static int half(byte[] data) {
        return (data[0] & 255) | ((data[1] & 255) << 8);
    }

    private static byte[] half(int value) {
        return new byte[]{(byte) value, (byte) (value >> 8)};
    }

    private static boolean cartridgePointer(int address) {
        long pointer = address & 0xffffffffL;
        return (pointer & 1) != 0 && pointer >= 0x08000001L && pointer < 0x0a000000L;
    }

    private Map<Long, byte[]> snapshot(long[] addresses, int[] sizes) throws Exception {
        Exception failure = null;
        for (int attempt = 0; attempt < 3; attempt++) {
            try {
                Map<Long, byte[]> result = memory.readBatch(addresses, sizes);
                boolean complete = result != null;
                if (complete) for (int index = 0; index < addresses.length; index++) {
                    byte[] value = result.get(addresses[index]);
                    if (value == null || value.length != sizes[index]) { complete = false; break; }
                }
                if (complete) return result;
                failure = new IllegalStateException("Game input snapshot was incomplete.");
            } catch (Exception error) { failure = error; }
            if (attempt < 2) Thread.sleep(2);
        }
        throw new IllegalStateException("Game input snapshot failed.", failure);
    }

    private static byte[] code(int original) {
        byte[] output = new byte[56];
        for (int i = 0; i < CODE.length; i++) {
            output[i * 2] = (byte) CODE[i];
            output[i * 2 + 1] = (byte) (CODE[i] >> 8);
        }
        System.arraycopy(word((int) MAILBOX), 0, output, 0x28, 4);
        System.arraycopy(word((int) MAIN + 0x2e), 0, output, 0x2c, 4);
        System.arraycopy(word((int) MAIN + 0x30), 0, output, 0x30, 4);
        System.arraycopy(word(original), 0, output, 0x34, 4);
        return output;
    }

    private void install() throws Exception {
        long[] addresses = {0x080000acL, 0x080001c4L, 0x08c835a0L,
                0x08c8464cL, MAIN, SCRATCH};
        int[] sizes = {4, 4, 16, 16, 8, 128};
        Map<Long, byte[]> state = snapshot(addresses, sizes);
        if (!Arrays.equals(state.get(0x080000acL), GAME_CODE)
                || word(state.get(0x080001c4L)) != 0x08c834f0
                || !Arrays.equals(state.get(0x08c835a0L), MASTER_BALL)
                || !Arrays.equals(state.get(0x08c8464cL), RARE_CANDY))
            throw new IllegalStateException("This TRE cartridge layout is unavailable.");
        byte[] callbacks = state.get(MAIN);
        int callback1 = word(Arrays.copyOfRange(callbacks, 0, 4));
        int callback2 = word(Arrays.copyOfRange(callbacks, 4, 8));
        int offset = cartridgePointer(callback1) ? 0 : cartridgePointer(callback2) ? 4 : -1;
        if (offset < 0) throw new IllegalStateException("Game input callback is unavailable.");
        long callbackAddress = MAIN + offset;
        int original = offset == 0 ? callback1 : callback2;
        byte[] scratch = state.get(SCRATCH);
        for (byte value : scratch) if (value != 0)
            throw new IllegalStateException("Game input scratch memory is in use.");
        byte[] stub = code(original);
        originalScratch = scratch;
        memory.write(SCRATCH, stub);
        Map<Long, byte[]> confirmation = snapshot(
                new long[]{MAIN, SCRATCH}, new int[]{8, stub.length});
        if (!Arrays.equals(confirmation.get(SCRATCH), stub))
            throw new IllegalStateException("Game input hook did not load.");
        if (!Arrays.equals(callbacks, confirmation.get(MAIN)))
            throw new IllegalStateException("Game callback changed before input.");
        hookedCallback = callbackAddress;
        originalCallback = original;
        memory.write(callbackAddress, word(HOOK));
        if (word(read(callbackAddress, 4)) != HOOK)
            throw new IllegalStateException("Game input hook did not start.");
    }

    private boolean consumed(int button) throws Exception {
        memory.write(MAILBOX, half(button));
        long deadline = System.nanoTime() + 400_000_000L;
        while (System.nanoTime() < deadline) {
            Map<Long, byte[]> frame = snapshot(
                    new long[]{MAILBOX, MAIN + 0x20, hookedCallback},
                    new int[]{2, 4, 4});
            if (half(frame.get(MAILBOX)) == 0) {
                lastConsumedFrame = word(frame.get(MAIN + 0x20)) & 0xffffffffL;
                return true;
            }
            if (word(frame.get(hookedCallback)) != HOOK) return false;
            Thread.sleep(2);
        }
        return false;
    }

    private boolean readyForNextFrame() throws Exception {
        long deadline = System.nanoTime() + 300_000_000L;
        while (System.nanoTime() < deadline) {
            Map<Long, byte[]> frame = snapshot(
                    new long[]{MAIN + 0x20, hookedCallback}, new int[]{4, 4});
            if (word(frame.get(hookedCallback)) != HOOK) return false;
            long now = word(frame.get(MAIN + 0x20)) & 0xffffffffL;
            if (now != lastConsumedFrame) return true;
            Thread.sleep(2);
        }
        return false;
    }

    private void restore() throws Exception {
        if (originalScratch == null) return;
        boolean callbackWasHooked = hookedCallback != 0;
        if (hookedCallback != 0) {
            int current = word(read(hookedCallback, 4));
            if (current == HOOK) {
                Exception failure = null;
                for (int attempt = 0; attempt < 3; attempt++) {
                    try { memory.write(hookedCallback, word(originalCallback)); }
                    catch (Exception error) { failure = error; }
                    current = word(read(hookedCallback, 4));
                    if (current == originalCallback) break;
                    if (current != HOOK) break;
                    if (attempt < 2) Thread.sleep(2);
                }
                if (current == HOOK)
                    throw new IllegalStateException("Game input callback did not restore.", failure);
            }
        }
        // The old callback can already be executing while its pointer is restored.
        // Leave the stub in place until two game frames have completed.
        if (callbackWasHooked) {
            long initial = word(read(MAIN + 0x20, 4)) & 0xffffffffL;
            long deadline = System.nanoTime() + 300_000_000L;
            boolean advanced = false;
            while (System.nanoTime() < deadline) {
                long now = word(read(MAIN + 0x20, 4)) & 0xffffffffL;
                if (((now - initial) & 0xffffffffL) >= 2) {
                    advanced = true;
                    break;
                }
                Thread.sleep(2);
            }
            if (!advanced) throw new IllegalStateException("Waiting for game frames before input cleanup.");
        }
        Exception failure = null;
        boolean cleaned = false;
        for (int attempt = 0; attempt < 3; attempt++) {
            try { memory.write(SCRATCH, originalScratch); }
            catch (Exception error) { failure = error; }
            if (Arrays.equals(read(SCRATCH, originalScratch.length), originalScratch)) {
                cleaned = true;
                break;
            }
            if (attempt < 2) Thread.sleep(2);
        }
        if (!cleaned)
            throw new IllegalStateException("Game input scratch memory did not restore.");
        originalScratch = null;
        hookedCallback = 0;
    }

    /** Returns true only after the live game consumes this one-shot input. */
    public synchronized boolean press(int gbaButton) throws Exception {
        return pressSequence(gbaButton);
    }

    /** Sends a short run of buttons on successive game frames, with one guarded hook. */
    public synchronized boolean pressSequence(int... gbaButtons) throws Exception {
        if (closed) throw new IllegalStateException("Game input has closed.");
        if (gbaButtons == null || gbaButtons.length == 0 || gbaButtons.length > 16)
            throw new IllegalArgumentException("One to sixteen GBA buttons are required.");
        for (int button : gbaButtons) {
            if (button < A || button > L || Integer.bitCount(button) != 1)
                throw new IllegalArgumentException("Each input must be one GBA button.");
        }
        Exception failure = null;
        boolean accepted = true;
        try {
            install();
            for (int index = 0; index < gbaButtons.length; index++) {
                if ((index > 0 && !readyForNextFrame()) || !consumed(gbaButtons[index])) {
                    accepted = false;
                    break;
                }
            }
        } catch (Exception error) {
            failure = error;
        } finally {
            try { restore(); }
            catch (Exception error) {
                if (failure != null) failure.addSuppressed(error);
                else failure = error;
            }
        }
        if (failure != null) throw failure;
        return accepted;
    }

    @Override public synchronized void close() throws Exception {
        if (closed) return;
        restore();
        memory.close();
        closed = true;
    }
}
