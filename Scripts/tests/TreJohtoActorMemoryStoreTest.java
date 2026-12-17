import com.chimeragaming.pixelnavigator.ui.TreJohtoActorMemoryStore;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.Arrays;
import java.util.List;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

public final class TreJohtoActorMemoryStoreTest {
    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }

    private static void invalid(byte[] bytes) {
        try {
            TreJohtoActorMemoryStore.read(new ByteArrayInputStream(bytes));
            throw new AssertionError("Corrupt actor memory was accepted");
        } catch (IOException expected) {
            // A bad save is ignored rather than becoming a visible actor.
        }
    }

    private static void verifyArchive(String path) throws Exception {
        try (ZipFile zip = new ZipFile(path)) {
            ZipEntry romEntry = null;
            for (java.util.Enumeration<? extends ZipEntry> entries = zip.entries();
                    entries.hasMoreElements();) {
                ZipEntry entry = entries.nextElement();
                if (entry.getName().toLowerCase(java.util.Locale.ROOT).endsWith(".gba")) {
                    romEntry = entry;
                    break;
                }
            }
            check(romEntry != null && romEntry.getSize() >= 0xC835F0,
                    "The supplied TRE ROM is missing from the archive");
            ByteArrayOutputStream contents = new ByteArrayOutputStream((int) romEntry.getSize());
            try (InputStream input = zip.getInputStream(romEntry)) {
                byte[] chunk = new byte[8192];
                int count;
                while ((count = input.read(chunk)) != -1) contents.write(chunk, 0, count);
            }
            byte[] rom = contents.toByteArray();
            byte[] header = Arrays.copyOfRange(rom, 0, 256);
            byte[] front = Arrays.copyOfRange(rom, 0x561520, 0x561620);
            byte[] items = Arrays.copyOfRange(rom, 0xC834F0, 0xC835F0);
            check(TreJohtoActorMemoryStore.verifiedTreRomAnchor(header, front, items) != null,
                    "The bundled anchor digest must match the user's April 2025 ROM");
            front[0] ^= 1;
            check(TreJohtoActorMemoryStore.verifiedTreRomAnchor(header, front, items) == null,
                    "A modified cartridge anchor must disable remembered actors");
        }
    }

    public static void main(String[] args) throws Exception {
        if (args.length > 0) verifyArchive(args[0]);
        String game = "pokemon_team_rocket_edition_dragonsden";
        byte[] liveSaveHeader = new byte[] {(byte) 0xbb, (byte) 0xbb,
                (byte) 0xbb, (byte) 0xbb, (byte) 0xbb, (byte) 0xbb,
                (byte) 0xbb, (byte) 0xff, 0, 0, (byte) 0xe7, (byte) 0x91,
                0x15, 0x31, 2, 0};
        check("bbbbbbbbbbbbbbffe7911531".equals(
                TreJohtoActorMemoryStore.saveIdentity(liveSaveHeader)),
                "The Thor's live TRE SaveBlock2 header must yield the observed save identity");
        byte[] saveA = new byte[] {(byte) 0xcb, (byte) 0xd5, (byte) 0xd6,
                (byte) 0xff, (byte) 0xff, (byte) 0xff, (byte) 0xff, (byte) 0xff,
                0, 0, 1, 2, 3, 4};
        byte[] saveB = saveA.clone();
        saveB[10] = 5;
        String idA = TreJohtoActorMemoryStore.saveIdentity(saveA);
        String idB = TreJohtoActorMemoryStore.saveIdentity(saveB);
        check(idA != null && idB != null && !idA.equals(idB),
                "Different live save identities must remain separate");
        String romA = TreJohtoActorMemoryStore.scopeKey(game,
                "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
                "game.gba", idA);
        String romB = TreJohtoActorMemoryStore.scopeKey(game,
                "BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB",
                "game.gba", idA);
        check(romA != null && !romA.equals(romB), "ROM hashes must not share actor state");
        check(romA.equals(TreJohtoActorMemoryStore.scopeKey(game,
                "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa",
                "game.gba", idA)),
                "ROM hash case must not change the actor bucket");
        check(TreJohtoActorMemoryStore.scopeKey(game, null, null, idA) == null,
                "An unknown ROM must have no persistent actor bucket");
        check(TreJohtoActorMemoryStore.scopeKey(game, null, "one.gba", null) == null,
                "An unknown save must not restore actor memory");
        check(!TreJohtoActorMemoryStore.scopeKey(game, null, "one.gba", idA).equals(
                TreJohtoActorMemoryStore.scopeKey(game, null, "two.gba", idA)),
                "Separate selected paths must not share actor state");
        check(!TreJohtoActorMemoryStore.scopeKey(game, null, "one.gba", idA).equals(
                TreJohtoActorMemoryStore.scopeKey(game, null, "one.gba", idB)),
                "Separate saves of the same cartridge must not share actor state");
        saveA[8] = 17;
        check(TreJohtoActorMemoryStore.saveIdentity(saveA) == null,
                "Unvalidated SaveBlock2 must not be used as an identity");

        byte[] frameA = new byte[] {(byte) 137, 80, 78, 71, 1, 2, 3};
        byte[] frameB = new byte[] {(byte) 137, 80, 78, 71, 4, 5};
        ByteArrayOutputStream output = new ByteArrayOutputStream();
        TreJohtoActorMemoryStore.write(output, Arrays.asList(
                new TreJohtoActorMemoryStore.Actor(4, 555, 11, 20, 64, frameB),
                new TreJohtoActorMemoryStore.Actor(1, 32, 8, 19, 0, frameA)));
        byte[] bytes = output.toByteArray();
        List<TreJohtoActorMemoryStore.Actor> restored = TreJohtoActorMemoryStore.read(
                new ByteArrayInputStream(bytes));
        check(restored.size() == 2 && restored.get(0).localId == 1
                && restored.get(0).x == 8 && restored.get(0).y == 19
                && restored.get(1).graphicsId == 555 && restored.get(1).flag == 64
                && Arrays.equals(restored.get(1).png, frameB),
                "Actor identity, tile, flag and observed frame must round-trip");
        invalid(Arrays.copyOf(bytes, bytes.length - 1));
        byte[] trailing = Arrays.copyOf(bytes, bytes.length + 1);
        invalid(trailing);
        System.out.println("TRE actor memory store tests passed");
    }
}
