import com.chimeragaming.pixelnavigator.ui.CrownRamActions;
import com.chimeragaming.pixelnavigator.ui.GbaPokemonText;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Arrays;
import java.util.List;

/**
 * Replays Crown Bag actions on copied memory captured just before the game performed them, then
 * compares the party, Bag and registered item bytes with the game's own result captures.
 * Nothing here touches a running game.
 */
public final class CrownRamActionsFixtureTests {
    static final class Copy implements CrownRamActions.Memory {
        final byte[] rom, ram, iram;
        Copy(byte[] rom, Path folder) throws Exception {
            this.rom = rom; ram = Files.readAllBytes(folder.resolve("0-ram.bin")); iram = Files.readAllBytes(folder.resolve("0-iram.bin"));
            // The captures were taken inside the Bag. Present the idle field state the guard expects.
            put(iram, 0x30f0, 0x08056535L); put(iram, 0x30f4, 0x080565b5L); iram[0xf9c] = 0;
        }
        static void put(byte[] data, int at, long value) { for (int n = 0; n < 4; n++) data[at + n] = (byte) (value >>> (8 * n)); }
        byte[] region(long at) {
            if (at >= 0x08000000L && at < 0x0a000000L) return rom;
            if (at >= 0x02000000L && at < 0x02040000L) return ram;
            if (at >= 0x03000000L && at < 0x03008000L) return iram;
            throw new IllegalArgumentException("Unmapped " + Long.toHexString(at));
        }
        long base(long at) { return at >= 0x08000000L ? 0x08000000L : at >= 0x03000000L ? 0x03000000L : 0x02000000L; }
        public byte[] read(long at, int size) { byte[] data = region(at); int from = (int) (at - base(at)); return Arrays.copyOfRange(data, from, from + size); }
        public void write(long at, byte[] value) { byte[] data = region(at); System.arraycopy(value, 0, data, (int) (at - base(at)), value.length); }
        public void close() {}
    }
    static int failures;
    static void check(String name, boolean ok) { System.out.println((ok ? "PASS " : "FAIL ") + name); if (!ok) failures++; }
    static boolean same(Copy result, Path after, int from, int to) throws Exception {
        byte[] expected = Files.readAllBytes(after.resolve("0-ram.bin"));
        return Arrays.equals(Arrays.copyOfRange(result.ram, from, to), Arrays.copyOfRange(expected, from, to));
    }

    public static void main(String[] args) throws Exception {
        Path root = Paths.get(args.length > 0 ? args[0] : ".");
        byte[] rom = Files.readAllBytes(root.resolve("build/gba-party-comparisons/roms/pokemon_crown.gba"));
        Path live = root.resolve("build/crown-bag/live");
        int party = 0x3b788, partyEnd = party + 36 * 9, bag = 0x3b9c8, bagEnd = bag + 0x508;

        Copy give = new Copy(rom, live.resolve("step2-before-give"));
        String gave = new CrownRamActions(give).apply("give", 41, 0, 0);
        check("Give message is Crown's own text", gave.equals("Totodile was given the\nFresh Water to hold."));
        check("Give matches the game's party record", same(give, live.resolve("step2-after-give"), party, partyEnd));
        check("Give matches the game's Bag", same(give, live.resolve("step2-after-give"), bag, bagEnd));

        Copy register = new Copy(rom, live.resolve("step3-before-register"));
        String registered = new CrownRamActions(register).apply("register", 33, 0, 0);
        check("Register message", registered.equals("Potion was registered to "));
        check("Register matches the game's registered item", same(register, live.resolve("step3-after-register"), 0x3c102, 0x3c104));

        Copy toss = new Copy(rom, live.resolve("step4-before-toss"));
        String tossed = new CrownRamActions(toss).apply("toss", 33, 0, 1);
        check("Toss returns to the Bag without a message", tossed.isEmpty());
        check("Toss matches the game's Bag", same(toss, live.resolve("toss-result"), bag, bagEnd));

        // Use: Crown refused Fresh Water while the whole party was healthy ("No one needs healing!").
        Copy use = new Copy(rom, live.resolve("step1-before-use"));
        CrownRamActions actions = new CrownRamActions(use);
        List<CrownRamActions.Member> members = actions.party();
        boolean anyHurt = false;
        for (CrownRamActions.Member member : members) anyHurt |= member.hp != 0 && member.hp != member.maxHp;
        check("Party decodes Totodile at 67/67 HP, Lv8", !members.isEmpty() && members.get(0).name.equals("Totodile") && members.get(0).hp == 67 && members.get(0).maxHp == 67 && members.get(0).level == 8);
        check("Healthy party matches the game's no-healing check", !anyHurt);
        check("Healing a full-HP Pokemon would not benefit", actions.apply("use", 41, 0, 0).equals("Totodile would not benefit."));

        // Guards: a menu open in the game blocks every edit.
        Copy busy = new Copy(rom, live.resolve("step4-before-toss")); busy.iram[0xf9c] = 1;
        boolean blocked; try { new CrownRamActions(busy).apply("toss", 33, 0, 1); blocked = false; } catch (IllegalStateException expected) { blocked = true; }
        check("Edits wait while a script holds the game", blocked);
        Copy renamed = new Copy(rom, live.resolve("step2-before-give"));
        String renameResult = new CrownRamActions(renamed).rename(0, "Tester");
        check("Nickname action reports the new name", renameResult.equals("Tester was nicknamed."));
        check("Nickname writes only the selected name field",
                GbaPokemonText.text(renamed.ram, party + 18, 10).equals("Tester") &&
                Arrays.equals(Arrays.copyOfRange(renamed.ram, party, party + 18),
                        Arrays.copyOfRange(Files.readAllBytes(live.resolve("step2-before-give/0-ram.bin")), party, party + 18)));
        System.out.println(failures == 0 ? "All Crown Bag action checks passed" : failures + " check(s) failed");
        if (failures != 0) System.exit(1);
    }
}
