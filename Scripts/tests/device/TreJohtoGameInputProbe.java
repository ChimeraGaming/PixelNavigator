import com.chimeragaming.pixelnavigator.ui.TreJohtoGameInput;
import java.lang.reflect.Field;
import java.util.Map;

/** One guarded game button for validating the TRE one-shot input bridge. */
public final class TreJohtoGameInputProbe {
    private static final class ProfileMemory implements TreJohtoGameInput.Memory {
        final TreJohtoGameInput.Memory inner;
        long readNs, batchNs, writeNs;
        int reads, batches, writes;
        ProfileMemory(TreJohtoGameInput.Memory inner) { this.inner = inner; }
        public byte[] read(long address, int size) throws Exception {
            long start = System.nanoTime();
            try { return inner.read(address, size); }
            finally { readNs += System.nanoTime() - start; reads++; }
        }
        public Map<Long, byte[]> readBatch(long[] addresses, int[] sizes) throws Exception {
            long start = System.nanoTime();
            try { return inner.readBatch(addresses, sizes); }
            finally { batchNs += System.nanoTime() - start; batches++; }
        }
        public void write(long address, byte[] value) throws Exception {
            long start = System.nanoTime();
            try { inner.write(address, value); }
            finally { writeNs += System.nanoTime() - start; writes++; }
        }
        public void close() { inner.close(); }
        void report() {
            System.out.println("read " + reads + " calls " + readNs / 1_000_000L
                    + "ms; batch " + batches + " calls " + batchNs / 1_000_000L
                    + "ms; write " + writes + " calls " + writeNs / 1_000_000L + "ms");
        }
    }
    public static void main(String[] args) throws Exception {
        if (args.length != 1) throw new IllegalArgumentException("LEFT, RIGHT, BOTH, SEQUENCE, or PROFILE required");
        if (args[0].startsWith("NAV:")) {
            String[] names = args[0].substring(4).split(",");
            int[] buttons = new int[names.length];
            for (int index = 0; index < names.length; index++) {
                switch (names[index]) {
                    case "A": buttons[index] = TreJohtoGameInput.A; break;
                    case "B": buttons[index] = TreJohtoGameInput.B; break;
                    case "START": buttons[index] = TreJohtoGameInput.START; break;
                    case "LEFT": buttons[index] = TreJohtoGameInput.LEFT; break;
                    case "RIGHT": buttons[index] = TreJohtoGameInput.RIGHT; break;
                    case "UP": buttons[index] = TreJohtoGameInput.UP; break;
                    case "DOWN": buttons[index] = TreJohtoGameInput.DOWN; break;
                    default: throw new IllegalArgumentException("Unsafe navigation button: " + names[index]);
                }
            }
            try (TreJohtoGameInput input = new TreJohtoGameInput()) {
                long start = System.nanoTime();
                boolean consumed = input.pressSequence(buttons);
                System.out.println(args[0] + " consumed=" + consumed + " elapsedMs="
                        + (System.nanoTime() - start) / 1_000_000L);
                if (!consumed) throw new IllegalStateException("Game did not consume navigation");
            }
            return;
        }
        if (args[0].equals("BOTH") || args[0].equals("SEQUENCE") || args[0].equals("PROFILE")) {
            TreJohtoGameInput owner = new TreJohtoGameInput();
            ProfileMemory profile = null;
            TreJohtoGameInput input = owner;
            if (args[0].equals("PROFILE")) {
                Field field = TreJohtoGameInput.class.getDeclaredField("memory");
                field.setAccessible(true);
                profile = new ProfileMemory((TreJohtoGameInput.Memory) field.get(owner));
                input = new TreJohtoGameInput(profile);
            }
            try (TreJohtoGameInput active = input) {
                if (args[0].equals("SEQUENCE")) {
                    long start = System.nanoTime();
                    boolean consumed = active.pressSequence(TreJohtoGameInput.LEFT, TreJohtoGameInput.RIGHT);
                    System.out.println("SEQUENCE consumed=" + consumed + " elapsedMs="
                            + (System.nanoTime() - start) / 1_000_000L);
                    if (!consumed) throw new IllegalStateException("Game did not consume sequence");
                } else {
                    for (int button : new int[]{TreJohtoGameInput.LEFT, TreJohtoGameInput.RIGHT}) {
                        long start = System.nanoTime();
                        boolean consumed = active.press(button);
                        System.out.println((button == TreJohtoGameInput.LEFT ? "LEFT" : "RIGHT")
                                + " consumed=" + consumed + " elapsedMs="
                                + (System.nanoTime() - start) / 1_000_000L);
                        if (!consumed) throw new IllegalStateException("Game did not consume input");
                    }
                }
            }
            if (profile != null) profile.report();
            return;
        }
        int button;
        if (args[0].equals("LEFT")) button = TreJohtoGameInput.LEFT;
        else if (args[0].equals("RIGHT")) button = TreJohtoGameInput.RIGHT;
        else throw new IllegalArgumentException("Only safe Bag pocket directions are allowed");
        long start = System.nanoTime();
        try (TreJohtoGameInput input = new TreJohtoGameInput()) {
            boolean consumed = input.press(button);
            long elapsed = (System.nanoTime() - start) / 1_000_000L;
            System.out.println(args[0] + " consumed=" + consumed + " elapsedMs=" + elapsed);
            if (!consumed) throw new IllegalStateException("Game did not consume input");
        }
    }
}
