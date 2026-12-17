package com.chimeragaming.pixelnavigator.ui;

import java.util.HashMap;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

/** Host checks for the one-shot TRE input hook and its rollback. */
public final class TreJohtoGameInputTest {
    private static final long MAIN = 0x030032e0L, SCRATCH = 0x0203ff00L;
    private static final int HOOK = 0x0203ff01;

    private static final class Memory implements TreJohtoGameInput.Memory {
        final Map<Long, Byte> bytes = new HashMap<>();
        boolean closed;
        int callbackOffset;
        final List<Integer> consumedButtons = new ArrayList<>();
        final List<Integer> consumedFrames = new ArrayList<>();

        Memory() {
            set(0x080000acL, new byte[]{'B', 'P', 'E', 'E'});
            word(0x080001c4L, 0x08c834f0);
            set(0x08c835a0L, new byte[]{(byte) 0xc7, (byte) 0xd5, (byte) 0xe7,
                    (byte) 0xe8, (byte) 0xd9, (byte) 0xe6, 0, (byte) 0xbc,
                    (byte) 0xd5, (byte) 0xe0, (byte) 0xe0, (byte) 0xff, 0, 0, 4, 0});
            set(0x08c8464cL, new byte[]{(byte) 0xcc, (byte) 0xd5, (byte) 0xe6,
                    (byte) 0xd9, 0, (byte) 0xbd, (byte) 0xd5, (byte) 0xe2,
                    (byte) 0xd8, (byte) 0xed, (byte) 0xff, 0, 0, 0, 101, 0});
            word(MAIN, 0x080bb795);
            word(MAIN + 4, 0x081f7311);
        }

        void set(long address, byte[] value) {
            for (int index = 0; index < value.length; index++) bytes.put(address + index, value[index]);
        }

        int word(long address) {
            return (bytes.getOrDefault(address, (byte) 0) & 255)
                    | ((bytes.getOrDefault(address + 1, (byte) 0) & 255) << 8)
                    | ((bytes.getOrDefault(address + 2, (byte) 0) & 255) << 16)
                    | ((bytes.getOrDefault(address + 3, (byte) 0) & 255) << 24);
        }

        void word(long address, int value) {
            set(address, new byte[]{(byte) value, (byte) (value >> 8),
                    (byte) (value >> 16), (byte) (value >> 24)});
        }

        int half(long address) {
            return (bytes.getOrDefault(address, (byte) 0) & 255)
                    | ((bytes.getOrDefault(address + 1, (byte) 0) & 255) << 8);
        }

        public byte[] read(long address, int size) {
            if (address == MAIN + 0x20) word(MAIN + 0x20, word(MAIN + 0x20) + 1);
            if (address == SCRATCH + 0x40 && word(MAIN + callbackOffset) == HOOK) {
                int input = half(SCRATCH + 0x40);
                if (input != 0) {
                    consumedButtons.add(input);
                    consumedFrames.add(word(MAIN + 0x20));
                    set(MAIN + 0x2e, new byte[]{(byte) input, (byte) (input >> 8)});
                    set(MAIN + 0x30, new byte[]{(byte) input, (byte) (input >> 8)});
                    set(SCRATCH + 0x40, new byte[2]);
                }
            }
            byte[] result = new byte[size];
            for (int index = 0; index < size; index++)
                result[index] = bytes.getOrDefault(address + index, (byte) 0);
            return result;
        }

        public void write(long address, byte[] data) { set(address, data); }
        public void close() { closed = true; }
    }

    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }

    private static void expectFailure(Runnable action) {
        try { action.run(); } catch (Exception expected) { return; }
        throw new AssertionError("Expected rejection");
    }

    public static void main(String[] args) throws Exception {
        Memory bag = new Memory();
        try (TreJohtoGameInput input = new TreJohtoGameInput(bag)) {
            check(input.press(TreJohtoGameInput.LEFT), "LEFT was not consumed");
            check(bag.word(MAIN) == 0x080bb795, "callback1 was not restored");
            check(bag.half(MAIN + 0x2e) == TreJohtoGameInput.LEFT, "newKeys missing");
            check(bag.half(MAIN + 0x30) == TreJohtoGameInput.LEFT, "repeat keys missing");
            for (byte value : bag.read(SCRATCH, 128)) check(value == 0, "scratch retained code");
            expectFailure(() -> {
                try { input.press(TreJohtoGameInput.LEFT | TreJohtoGameInput.RIGHT); }
                catch (Exception error) { throw new IllegalStateException(error); }
            });
        }
        check(bag.closed, "client did not close");

        Memory sequence = new Memory();
        try (TreJohtoGameInput input = new TreJohtoGameInput(sequence)) {
            check(input.pressSequence(TreJohtoGameInput.LEFT, TreJohtoGameInput.RIGHT),
                    "two-button sequence was not consumed");
        }
        check(sequence.consumedButtons.equals(Arrays.asList(
                TreJohtoGameInput.LEFT, TreJohtoGameInput.RIGHT)), "sequence order changed");
        check(!sequence.consumedFrames.get(0).equals(sequence.consumedFrames.get(1)),
                "sequence sent two buttons in one frame");
        check(sequence.word(MAIN) == 0x080bb795, "sequence callback did not restore");

        Memory fallback = new Memory();
        fallback.word(MAIN, 0);
        fallback.callbackOffset = 4;
        try (TreJohtoGameInput input = new TreJohtoGameInput(fallback)) {
            check(input.press(TreJohtoGameInput.R), "callback2 input was not consumed");
        }
        check(fallback.word(MAIN + 4) == 0x081f7311, "callback2 was not restored");

        Memory busy = new Memory();
        busy.set(SCRATCH + 9, new byte[]{7});
        try (TreJohtoGameInput input = new TreJohtoGameInput(busy)) {
            try { input.press(TreJohtoGameInput.A); throw new AssertionError("Busy scratch accepted"); }
            catch (IllegalStateException expected) { }
        }
        check(busy.word(MAIN) == 0x080bb795, "busy scratch changed callback");

        Memory otherRom = new Memory();
        otherRom.set(0x080000acL, new byte[]{'B', 'P', 'R', 'E'});
        try (TreJohtoGameInput input = new TreJohtoGameInput(otherRom)) {
            try { input.press(TreJohtoGameInput.A); throw new AssertionError("Wrong ROM accepted"); }
            catch (IllegalStateException expected) { }
        }
        System.out.println("TRE input hook rollback and guards passed");
    }
}
