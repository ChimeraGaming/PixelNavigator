package com.chimeragaming.pixelnavigator.ui;

import com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient;

import java.util.Arrays;

/** Opens the cartridge's own TRE Party and Bag menus with verified button presses. */
public final class TreJohtoMenuLauncher {
    public enum Target { BAG, PARTY }
    private enum Scene { FIELD, START, BAG, PARTY, SUMMARY, UNKNOWN }

    private static final long FIELD_CALLBACK = 0x080bb7edL;
    private static final long MAIN = 0x030032e0L;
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

    private static final class Snapshot {
        final Scene scene;
        final TreJohtoStartMenuPixels.State start;
        final int menuHash;
        final int pocketTitleHash;
        final long callback2;

        Snapshot(Scene scene, TreJohtoStartMenuPixels.State start, int menuHash) {
            this(scene, start, menuHash, 0, 0);
        }

        Snapshot(Scene scene, TreJohtoStartMenuPixels.State start, int menuHash,
                 int pocketTitleHash, long callback2) {
            this.scene = scene;
            this.start = start;
            this.menuHash = menuHash;
            this.pocketTitleHash = pocketTitleHash;
            this.callback2 = callback2;
        }
    }

    private final TreJohtoGameInput input;
    private final RetroArchMemoryClient client;
    private volatile Target owned;


    public TreJohtoMenuLauncher(TreJohtoGameInput input, RetroArchMemoryClient client) {
        if (input == null || client == null)
            throw new IllegalArgumentException("TRE game input and memory client are required.");
        this.input = input;
        this.client = client;
    }

    public boolean isOwned() { return owned != null; }
    public Target ownedTarget() { return owned; }

    /** Returns true when the requested native menu is visible. */
    public synchronized boolean open(Target target) throws Exception {
        if (target == null) throw new IllegalArgumentException("TRE menu target is required.");
        verifyRom();
        Snapshot current = snapshot();
        if (owned != null) {
            if (current.scene == scene(target) && owned == target) return true;
            if (!closeOwned()) return false;
            current = snapshot();
        }
        // An already visible target is mirrored without claiming ownership.
        if (current.scene == scene(target)) return true;
        if (current.scene != Scene.FIELD && current.scene != Scene.START) return false;
        try {
            if (current.scene == Scene.FIELD) {
                if (!input.press(TreJohtoGameInput.START)) return false;
                current = awaitStart(1300);
            }
            if (current.scene != Scene.START) return false;

            for (int moved = 0; moved < 7; moved++) {
                int remaining = current.start.stepsTo(target == Target.BAG);
                if (remaining == Integer.MIN_VALUE) return false;
                if (remaining == 0) break;
                int button = remaining < 0 ? TreJohtoGameInput.UP : TreJohtoGameInput.DOWN;
                int wantedY = current.start.cursorY + (remaining < 0 ? -16 : 16);
                current = moveCursor(current, button, wantedY);
                if (current.scene != Scene.START || current.start.cursorY != wantedY) return false;
            }
            if (current.start.stepsTo(target == Target.BAG) != 0) return false;
            for (int attempt = 0; attempt < 2; attempt++) {
                if (!input.press(TreJohtoGameInput.A)) return false;
                Snapshot result = awaitTarget(target, current.start.cursorY, 2500);
                if (readyForTarget(target, result)) {
                    owned = target;
                    return true;
                }
                if (result.scene != Scene.START || result.start.cursorY != current.start.cursorY)
                    return false;
                current = result;
            }
            return false;
        } finally {
            if (owned == null) unwindFailedOpen(target);
        }
    }

    private void unwindFailedOpen(Target target) throws Exception {
        Snapshot current = snapshot();
        if (current.scene == Scene.UNKNOWN) current = awaitStart(800);
        if (current.scene == Scene.FIELD) return;
        if (current.scene == Scene.START) {
            if (!input.press(TreJohtoGameInput.B) || awaitField(1500).scene != Scene.FIELD)
                throw new IllegalStateException("TRE Start menu remains open after launch failed.");
            return;
        }
        if (current.scene == scene(target)) {
            owned = target;
            if (!closeOwned())
                throw new IllegalStateException("TRE native menu remains open after launch failed.");
            return;
        }
        throw new IllegalStateException("TRE menu changed while launch was incomplete.");
    }

    private Snapshot awaitField(int timeoutMs) throws Exception {
        long deadline = System.nanoTime() + timeoutMs * 1_000_000L;
        long fieldSince = 0;
        int fieldCaptures = 0;
        Snapshot last = new Snapshot(Scene.UNKNOWN, null, 0);
        while (System.nanoTime() < deadline) {
            last = snapshot();
            if (last.scene == Scene.FIELD) {
                if (fieldSince == 0) fieldSince = System.nanoTime();
                if (++fieldCaptures >= 8
                        && System.nanoTime() - fieldSince >= 180_000_000L) return last;
            } else {
                fieldSince = 0;
                fieldCaptures = 0;
            }
        }
        return last;
    }

    /** Closes only a menu opened by this launcher. */
    public synchronized boolean closeOwned() throws Exception {
        if (owned == null) return true;
        verifyRom();
        Snapshot current = snapshot();
        for (int pressed = 0; pressed < 8; pressed++) {
            if (pressed > 0) {
                Snapshot fresh = snapshot();
                if (fresh.scene != Scene.UNKNOWN) current = fresh;
            }
            if (current.scene == Scene.FIELD) {
                Snapshot confirm = awaitField(600);
                if (confirm.scene == Scene.FIELD) {
                    owned = null;
                    return true;
                }
                current = confirm;
            }
            if (current.scene != Scene.START && current.scene != Scene.BAG
                    && current.scene != Scene.PARTY && current.scene != Scene.SUMMARY)
                return false;
            if (current.scene == Scene.BAG && current.callback2 != TreJohtoNativeMenuDetector.BAG_CALLBACK) {
                current = awaitTarget(Target.BAG, 0, 1400);
                if (!readyForTarget(Target.BAG, current)) return false;
            }
            if (!input.press(TreJohtoGameInput.B)) return false;
            Snapshot next = awaitCloseChange(current, 1800);
            if (next.scene == Scene.UNKNOWN || next.scene == Scene.BAG
                    && current.scene == Scene.BAG
                    && next.pocketTitleHash != current.pocketTitleHash) return false;
            current = next;
        }
        return false;
    }

    private Snapshot moveCursor(Snapshot from, int button, int wantedY) throws Exception {
        for (int attempt = 0; attempt < 2; attempt++) {
            if (!input.press(button)) return new Snapshot(Scene.UNKNOWN, null, 0);
            long deadline = System.nanoTime() + 900_000_000L;
            Snapshot last = from;
            while (System.nanoTime() < deadline) {
                last = snapshot();
                if (last.scene == Scene.START && last.start.cursorY == wantedY) return last;
                if (last.scene != Scene.UNKNOWN && (last.scene != Scene.START
                        || last.start.cursorY != from.start.cursorY)) return last;
            }
            // The button reached the game during a menu animation. Retry only
            // after the same cursor is observed throughout the wait.
            if (last.scene != Scene.START || last.start.cursorY != from.start.cursorY)
                return last;
        }
        return new Snapshot(Scene.UNKNOWN, null, 0);
    }

    private Snapshot awaitStart(int timeoutMs) throws Exception {
        long deadline = System.nanoTime() + timeoutMs * 1_000_000L;
        Snapshot last = new Snapshot(Scene.UNKNOWN, null, 0);
        while (System.nanoTime() < deadline) {
            last = snapshot();
            if (last.scene == Scene.START) return last;
            if (last.scene == Scene.BAG || last.scene == Scene.PARTY
                    || last.scene == Scene.SUMMARY) return last;
        }
        return last;
    }

    private Snapshot awaitTarget(Target target, int cursorY, int timeoutMs) throws Exception {
        long deadline = System.nanoTime() + timeoutMs * 1_000_000L;
        Snapshot last = new Snapshot(Scene.UNKNOWN, null, 0);
        Snapshot previous = null;
        while (System.nanoTime() < deadline) {
            last = snapshot();
            if (readyForTarget(target, last)) {
                if (previous != null && previous.callback2 == last.callback2) return last;
                previous = last;
                continue;
            }
            previous = null;
            if (last.scene == Scene.START && last.start.cursorY != cursorY) return last;
            if (last.scene != Scene.UNKNOWN && last.scene != Scene.FIELD
                    && last.scene != Scene.START && last.scene != scene(target)) return last;
        }
        return last;
    }

    private static boolean readyForTarget(Target target, Snapshot state) {
        if (state.scene != scene(target)) return false;
        return target != Target.BAG
                || state.callback2 == TreJohtoNativeMenuDetector.BAG_CALLBACK;
    }

    private Snapshot awaitCloseChange(Snapshot before, int timeoutMs) throws Exception {
        long deadline = System.nanoTime() + timeoutMs * 1_000_000L;
        Snapshot last = new Snapshot(Scene.UNKNOWN, null, 0);
        Snapshot changed = null;
        long fieldSince = 0;
        int fieldCaptures = 0;
        while (System.nanoTime() < deadline) {
            Snapshot next = snapshot();
            if (next.scene == Scene.UNKNOWN) {
                fieldSince = 0;
                fieldCaptures = 0;
                continue;
            }
            last = next;
            if (next.scene != before.scene) {
                if (next.scene == Scene.FIELD) {
                    if (fieldSince == 0) fieldSince = System.nanoTime();
                    if (++fieldCaptures >= 8
                            && System.nanoTime() - fieldSince >= 180_000_000L) return next;
                    changed = null;
                    continue;
                }
                fieldSince = 0;
                fieldCaptures = 0;
                if (changed != null && changed.scene == next.scene
                        && changed.callback2 == next.callback2) return next;
                changed = next;
            } else {
                fieldSince = 0;
                fieldCaptures = 0;
                changed = null;
            }
        }
        return last;
    }

    private Snapshot snapshot() {
        long before = TreJohtoNativeMenuDetector.callback2(client);
        TreJohtoLiveFrame.Frame frame = TreJohtoLiveFrame.capture(client);
        long after = TreJohtoNativeMenuDetector.callback2(client);
        if (frame == null || !frame.isMode0() || before == 0 || before != after)
            return new Snapshot(Scene.UNKNOWN, null, 0);
        int[] pixels = TreJohtoLiveFrame.renderArgb(frame);
        if (pixels == null) return new Snapshot(Scene.UNKNOWN, null, 0);
        TreJohtoNativeMenuDetector.Kind nativeKind =
                TreJohtoNativeMenuDetector.detect(frame, after, pixels);
        if (nativeKind == TreJohtoNativeMenuDetector.Kind.BAG)
            return new Snapshot(Scene.BAG, null, menuHash(pixels),
                    pocketTitleHash(pixels), after);
        if (nativeKind == TreJohtoNativeMenuDetector.Kind.PARTY)
            return new Snapshot(Scene.PARTY, null, menuHash(pixels), 0, after);
        if (nativeKind == TreJohtoNativeMenuDetector.Kind.SUMMARY)
            return new Snapshot(Scene.SUMMARY, null, menuHash(pixels), 0, after);
        TreJohtoStartMenuPixels.State start = TreJohtoStartMenuPixels.detect(pixels);
        if (start != null) return new Snapshot(Scene.START, start, menuHash(pixels));
        if (TreJohtoStartMenuPixels.panelSuspected(pixels))
            return new Snapshot(Scene.UNKNOWN, null, 0);
        if (after == FIELD_CALLBACK) return new Snapshot(Scene.FIELD, null, 0);
        return new Snapshot(Scene.UNKNOWN, null, 0);
    }

    private static int menuHash(int[] pixels) {
        int hash = 1;
        for (int y = 0; y < 136; y++)
            for (int x = 112; x < 239; x++) hash = 31 * hash + pixels[y * 240 + x];
        return hash;
    }

    private static int pocketTitleHash(int[] pixels) {
        int hash = 1;
        for (int y = 9; y < 24; y++)
            for (int x = 32; x < 96; x++) hash = 31 * hash + pixels[y * 240 + x];
        return hash;
    }

    private static Scene scene(Target target) {
        return target == Target.BAG ? Scene.BAG : Scene.PARTY;
    }

    private void verifyRom() {

        byte[] code = client.read(0x080000acL, 4);
        byte[] pointer = client.read(0x080001c4L, 4);
        byte[] ball = client.read(0x08c835a0L, 16);
        byte[] candy = client.read(0x08c8464cL, 16);
        if (!Arrays.equals(code, GAME_CODE) || word(pointer) != 0x08c834f0
                || !Arrays.equals(ball, MASTER_BALL) || !Arrays.equals(candy, RARE_CANDY))
            throw new IllegalStateException("This TRE cartridge layout is unavailable.");

    }

    private static int word(byte[] bytes) {
        if (bytes == null || bytes.length < 4) return 0;
        return (bytes[0] & 255) | ((bytes[1] & 255) << 8)
                | ((bytes[2] & 255) << 16) | ((bytes[3] & 255) << 24);
    }
}
