import com.chimeragaming.pixelnavigator.ui.CrownPartyReader;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Arrays;
import java.util.List;

/** Checks Crown's fixed party slots against RAM captured while Totodile was visible in-game. */
public final class CrownPartyCapturedFixtureTests {
    private static final int PARTY = 0x3b788;

    private static List<CrownPartyReader.Record> read(byte[] ram) throws Exception {
        return CrownPartyReader.readRecords((address, length) ->
                Arrays.copyOfRange(ram, (int) address - 0x02000000,
                        (int) address - 0x02000000 + length));
    }

    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }

    public static void main(String[] args) throws Exception {
        byte[] ram = Files.readAllBytes(Paths.get(args[0]));
        List<CrownPartyReader.Record> party = read(ram);
        check(party != null && party.size() == 1, "One live party member");
        CrownPartyReader.Record first = party.get(0);
        check(first.name.equals("Totodile") && first.species == 4 &&
                first.level == 8 && first.hp == 67, "Totodile matches the game screen");

        byte[] changedBag = ram.clone();
        changedBag[PARTY + 0x380] = (byte) 255;
        check(read(changedBag).size() == 1, "Bag bytes cannot change party count");

        byte[] fainted = ram.clone();
        fainted[PARTY + 6] = 0;
        fainted[PARTY + 7] = 0;
        check(read(fainted).get(0).hp == 0, "Fainted member remains in party");

        byte[] incomplete = ram.clone();
        incomplete[PARTY + 18] = (byte) 0xf8;
        check(read(incomplete) == null, "Incomplete record waits for a valid update");
        if(args.length>1){
            List<CrownPartyReader.Record> expanded=read(Files.readAllBytes(Paths.get(args[1])));
            check(expanded!=null&&expanded.size()==3,"Three live party members");
            check(expanded.get(0).hp==28&&expanded.get(0).gender==0,"Totodile live HP and gender");
            check(expanded.get(1).name.equals("Wooper")&&expanded.get(1).hp==0&&expanded.get(1).gender==0,
                    "Fainted Wooper remains in the second slot");
            check(expanded.get(2).name.equals("Natu")&&expanded.get(2).hp==39&&expanded.get(2).gender==254,
                    "Natu appears in the third slot");
        }
        System.out.println("Crown captured party checks passed");
    }
}
