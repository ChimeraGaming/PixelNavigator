package com.chimeragaming.pixelnavigator.games.dragonquestv;

/** Read-only authored animation ticks from the original PS2 scene data. */
public final class DragonQuestVCurves {
    private DragonQuestVCurves() { }

    public static final class Curve {
        public final int kind;
        public final int nativeBytes;
        public final long frames;
        private final boolean constant;
        private final int finalValue;
        private final long[] starts;
        private final int[] values;
        private final int[] deltas;

        private Curve(int kind, int bytes, long frames, boolean constant, int finalValue,
                long[] starts, int[] values, int[] deltas) {
            this.kind = kind;
            this.nativeBytes = bytes;
            this.frames = frames;
            this.constant = constant;
            this.finalValue = finalValue;
            this.starts = starts;
            this.values = values;
            this.deltas = deltas;
        }

        public boolean isConstant() { return constant; }

        public int valueAt(long frame) {
            if (frame < 0) throw new IllegalArgumentException("Negative animation tick");
            if (constant || frame >= frames) return finalValue;
            int low = 0, high = starts.length - 1;
            while (low < high) {
                int middle = (low + high + 1) >>> 1;
                if (starts[middle] <= frame) low = middle;
                else high = middle - 1;
            }
            long steps = frame - starts[low] + 1;
            return (int) (values[low] + steps * deltas[low]);
        }

        public float fixedAt(long frame) { return valueAt(frame) / 4096f; }
    }

    private static int half(byte[] data, int offset) {
        return (data[offset] & 255) | ((data[offset + 1] & 255) << 8);
    }

    private static int word(byte[] data, int offset) {
        return half(data, offset) | (half(data, offset + 2) << 16);
    }

    public static Curve read(byte[] data, int offset, int limit) {
        if (data == null || offset < 0 || limit < 0 || limit > data.length || offset > limit - 4)
            throw new IllegalArgumentException("Curve header bounds");
        int count = half(data, offset), kind = half(data, offset + 2);
        if (kind == 4) {
            if (count != 1 || offset > limit - 8)
                throw new IllegalArgumentException("Constant curve bounds");
            return new Curve(kind, 8, 0, true, word(data, offset + 4), null, null, null);
        }
        if (kind < 0 || kind > 2 || count == 0)
            throw new IllegalArgumentException("Unsupported curve encoding");
        int stride = 2 << kind;
        long bytes = 4L + (long) stride * count;
        if ((long) offset + bytes > limit)
            throw new IllegalArgumentException("Curve block bounds");
        long[] starts = new long[count];
        int[] values = new int[count], deltas = new int[count];
        long frames = 0;
        int accumulator = 0;
        for (int index = 0; index < count; index++) {
            int at = offset + 4 + stride * index;
            int run = kind == 0 ? data[at] & 255 : half(data, at);
            int delta = kind == 0 ? data[at + 1]
                    : kind == 1 ? (short) half(data, at + 2) : word(data, at + 4);
            if (run == 0) throw new IllegalArgumentException("Zero-length curve run");
            starts[index] = frames;
            values[index] = accumulator;
            deltas[index] = delta;
            frames += run;
            accumulator = (int) (accumulator + (long) delta * run);
        }
        return new Curve(kind, (int) bytes, frames, false, accumulator, starts, values, deltas);
    }
}
