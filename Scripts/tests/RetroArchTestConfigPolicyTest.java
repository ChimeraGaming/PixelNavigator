import com.chimeragaming.pixelnavigator.ui.RetroArchTestConfigPolicy;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;

public final class RetroArchTestConfigPolicyTest {
    private static byte[] bytes(String value) { return value.getBytes(StandardCharsets.UTF_8); }
    private static final String REQUIRED = "network_cmd_enable = \"true\"\nnetwork_cmd_port = \"55355\"\nconfig_save_on_exit = \"true\"\n";
    private static void reject(String original, String saved) throws Exception {
        try { RetroArchTestConfigPolicy.verify(bytes(original), bytes(saved)); }
        catch (IOException expected) { return; }
        throw new AssertionError("Invalid configuration passed readback");
    }
    public static void main(String[] args) throws Exception {
        String unrelated = "# Profile\ninput_driver = \"android\"\n\nvideo_scale = \"3.0\"\n";
        String before = unrelated + "network_cmd_enable = \"false\"\nnetwork_cmd_port = \"12345\"\nconfig_save_on_exit = \"false\"\n";
        String saved = unrelated + REQUIRED;
        RetroArchTestConfigPolicy.verify(bytes(before), bytes(saved));
        RetroArchTestConfigPolicy.verify(bytes(before.replace("\n", "\r\n")), bytes(saved));
        RetroArchTestConfigPolicy.verify(new byte[0], bytes(saved));
        reject(before, saved.replace("55355", "12345"));
        reject(before, saved.replace("network_cmd_enable = \"true\"\n", ""));
        reject(before, saved + "network_cmd_port = \"55355\"\n");
        reject(before, saved.replace("video_scale = \"3.0\"", "video_scale = \"2.0\""));
        reject(before, REQUIRED);
        byte[] normalized = RetroArchTestConfigPolicy.normalize(bytes(saved + "\n\n"));
        if (!Arrays.equals(normalized, bytes(saved))) throw new AssertionError("Trailing blank lines remain");
        if (!Arrays.equals(normalized, RetroArchTestConfigPolicy.normalize(normalized))) throw new AssertionError("Repeat setup is not stable");
        RetroArchTestConfigPolicy.verify(bytes(before), normalized);
        System.out.println("PASS: required settings, unrelated settings, CRLF, new profiles, invalid readback rejection and repeat normalization");
    }
}
