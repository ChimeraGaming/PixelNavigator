import com.chimeragaming.pixelnavigator.ui.RetroArchStartupGuard;

public final class RetroArchStartupGuardTest {
    private static void expect(int wanted, int actual, String situation) {
        if (wanted != actual) throw new AssertionError(situation + ": " + actual);
    }

    public static void main(String[] args) {
        String tre = "/storage/emulated/0/ROMs/TRE Johto Release April 30, 2025.gba";
        expect(RetroArchStartupGuard.ATTACH,
                RetroArchStartupGuard.actionForStatus(tre,
                        "GET_STATUS PLAYING game_boy_advance,TRE Johto Release April 30, 2025"),
                "Restoring the same ROM must preserve its session");
        expect(RetroArchStartupGuard.DIFFERENT_GAME,
                RetroArchStartupGuard.actionForStatus(tre,
                        "GET_STATUS PLAYING game_boy_advance,Pokemon Unbound"),
                "Automatic restore must not replace another game's session");
        expect(RetroArchStartupGuard.ATTACH,
                RetroArchStartupGuard.actionForStatus(tre, null),
                "A temporarily unavailable status must fail safe");
        expect(RetroArchStartupGuard.ATTACH,
                RetroArchStartupGuard.actionForStatus(tre, "GET_STATUS UNKNOWN"),
                "An unknown status must not authorize a replacement launch");
        expect(RetroArchStartupGuard.ATTACH,
                RetroArchStartupGuard.actionForStatus(tre, "unexpected reply"),
                "A malformed status must not authorize a replacement launch");
        expect(RetroArchStartupGuard.ATTACH,
                RetroArchStartupGuard.actionForStatus(tre, "GET_STATUS PAUSED game_boy_advance,TRE Johto Release April 30, 2025"),
                "A paused game may have unsaved play");
        expect(RetroArchStartupGuard.LAUNCH,
                RetroArchStartupGuard.actionForStatus(tre, "GET_STATUS MENU"),
                "An empty RetroArch menu may accept a launch");
        System.out.println("PASS: RetroArch startup session decisions");
    }
}
