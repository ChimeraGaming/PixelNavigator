package com.chimeragaming.pixelnavigator.ui;

import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.List;

/** Bounded on-disk records for actors actually observed in TRE Johto. */
public final class TreJohtoActorMemoryStore {
    private static final int MAGIC = 0x544a414d;
    private static final int VERSION = 1;
    private static final int MAX_ACTORS = 128;
    private static final int MAX_PNG_BYTES = 128 * 1024;
    private static final String JOHTO_ROM_ANCHOR_SHA256 =
            "c7aeae7eadba1c4b0f914a199bdb9b25b7e7c0f6710aff59a363d8bfd7e4d47b";

    public static final class Actor {
        public final int localId;
        public final int graphicsId;
        public final int x;
        public final int y;
        public final int flag;
        public final byte[] png;

        public Actor(int localId, int graphicsId, int x, int y, int flag, byte[] png) {
            this.localId = localId;
            this.graphicsId = graphicsId;
            this.x = x;
            this.y = y;
            this.flag = flag;
            this.png = png;
        }
    }

    private TreJohtoActorMemoryStore() {}

    /** Three separated 256-byte blocks must match the supplied April 2025 ROM. */
    public static String verifiedTreRomAnchor(byte[] header, byte[] frontSprites,
                                              byte[] items) {
        if (header == null || header.length != 256
                || frontSprites == null || frontSprites.length != 256
                || items == null || items.length != 256) return null;
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            digest.update(header);
            digest.update(frontSprites);
            digest.update(items);
            String actual = hex(digest.digest());
            return JOHTO_ROM_ANCHOR_SHA256.equals(actual) ? actual : null;
        } catch (NoSuchAlgorithmException unavailable) {
            throw new IllegalStateException(unavailable);
        }
    }

    /** A save needs both its selected cartridge and its live player identity. */
    public static String scopeKey(String gameId, String romSha256, String romPath,
                                  String saveIdentity) {
        if (saveIdentity == null || !saveIdentity.matches("[0-9a-f]{24}")) return null;
        StringBuilder identity = new StringBuilder();
        if (romSha256 != null && romSha256.matches("(?i)[0-9a-f]{64}"))
            identity.append("sha256:").append(romSha256.toLowerCase(java.util.Locale.ROOT));
        if (romPath != null && !romPath.trim().isEmpty())
            identity.append("\npath:").append(romPath.trim());
        if (identity.length() == 0) return null;
        identity.append("\nsave:").append(saveIdentity);
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hash = digest.digest((gameId + "\n" + identity)
                    .getBytes(StandardCharsets.UTF_8));
            return hex(hash);
        } catch (NoSuchAlgorithmException unavailable) {
            throw new IllegalStateException(unavailable);
        }
    }

    private static String hex(byte[] bytes) {
        StringBuilder result = new StringBuilder(bytes.length * 2);
        for (byte value : bytes) {
            int unsigned = value & 255;
            result.append(Character.forDigit(unsigned >>> 4, 16));
            result.append(Character.forDigit(unsigned & 15, 16));
        }
        return result.toString();
    }

    /** SaveBlock2 begins with an eight-byte player name and a four-byte trainer ID. */
    public static String saveIdentity(byte[] saveBlock2) {
        if (saveBlock2 == null || saveBlock2.length < 14
                || GbaPokemonText.text(saveBlock2, 0, 8) == null
                || (saveBlock2[8] & 255) > 1) return null;
        int trainerId = (saveBlock2[10] & 255) | (saveBlock2[11] & 255) << 8
                | (saveBlock2[12] & 255) << 16 | (saveBlock2[13] & 255) << 24;
        if (trainerId == 0 || trainerId == -1) return null;
        StringBuilder identity = new StringBuilder(24);
        for (int index = 0; index < 8; index++) {
            int value = saveBlock2[index] & 255;
            identity.append(Character.forDigit(value >>> 4, 16));
            identity.append(Character.forDigit(value & 15, 16));
        }
        for (int index = 10; index < 14; index++) {
            int value = saveBlock2[index] & 255;
            identity.append(Character.forDigit(value >>> 4, 16));
            identity.append(Character.forDigit(value & 15, 16));
        }
        return identity.toString();
    }

    public static void write(OutputStream output, Collection<Actor> actors) throws IOException {
        if (actors == null || actors.size() > MAX_ACTORS) throw new IOException("Invalid actor count");
        for (Actor actor : actors) if (actor == null) throw new IOException("Invalid actor record");
        List<Actor> ordered = new ArrayList<>(actors);
        Collections.sort(ordered, (a, b) -> Integer.compare(a.localId, b.localId));
        DataOutputStream data = new DataOutputStream(output);
        data.writeInt(MAGIC);
        data.writeInt(VERSION);
        data.writeInt(ordered.size());
        int previousId = 0;
        for (Actor actor : ordered) {
            if (actor == null || actor.localId <= previousId || actor.localId > 255
                    || actor.graphicsId < 0 || actor.graphicsId > 65535
                    || actor.flag < 0 || actor.flag > 65535
                    || actor.png == null || actor.png.length == 0
                    || actor.png.length > MAX_PNG_BYTES) throw new IOException("Invalid actor record");
            data.writeInt(actor.localId);
            data.writeInt(actor.graphicsId);
            data.writeInt(actor.x);
            data.writeInt(actor.y);
            data.writeInt(actor.flag);
            data.writeInt(actor.png.length);
            data.write(actor.png);
            previousId = actor.localId;
        }
        data.flush();
    }

    public static List<Actor> read(InputStream input) throws IOException {
        DataInputStream data = new DataInputStream(input);
        if (data.readInt() != MAGIC || data.readInt() != VERSION)
            throw new IOException("Unknown actor memory format");
        int count = data.readInt();
        if (count < 0 || count > MAX_ACTORS) throw new IOException("Invalid actor count");
        List<Actor> result = new ArrayList<>(count);
        int previousId = 0;
        for (int index = 0; index < count; index++) {
            int localId = data.readInt();
            int graphicsId = data.readInt();
            int x = data.readInt();
            int y = data.readInt();
            int flag = data.readInt();
            int size = data.readInt();
            if (localId <= previousId || localId > 255 || graphicsId < 0
                    || graphicsId > 65535 || flag < 0 || flag > 65535
                    || size <= 0 || size > MAX_PNG_BYTES) throw new IOException("Invalid actor record");
            byte[] png = new byte[size];
            data.readFully(png);
            result.add(new Actor(localId, graphicsId, x, y, flag, png));
            previousId = localId;
        }
        if (data.read() != -1) throw new IOException("Trailing actor memory bytes");
        return result;
    }
}
