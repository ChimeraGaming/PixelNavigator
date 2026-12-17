package com.chimeragaming.pixelnavigator.ui;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

/** Readback checks for the experimental configuration setup. */
public final class RetroArchTestConfigPolicy {
    private RetroArchTestConfigPolicy() {}

    private static boolean managed(String line) {
        String key = line.split("=", 2)[0].trim();
        return key.equals("network_cmd_enable") || key.equals("network_cmd_port")
                || key.equals("config_save_on_exit");
    }

    private static List<String> unrelated(byte[] bytes) {
        List<String> lines = new ArrayList<>();
        for (String line : new String(bytes, StandardCharsets.UTF_8).split("\\r?\\n")) {
            if (!managed(line)) lines.add(line);
        }
        return lines;
    }

    public static byte[] normalize(byte[] bytes) {
        String text = new String(bytes, StandardCharsets.UTF_8);
        return (text.replaceAll("[\\r\\n]+$", "") + "\n").getBytes(StandardCharsets.UTF_8);
    }

    public static void verify(byte[] original, byte[] saved) throws IOException {
        String text = new String(saved, StandardCharsets.UTF_8);
        for (String setting : new String[] {"network_cmd_enable", "network_cmd_port", "config_save_on_exit"}) {
            int count = 0;
            String wanted = setting.equals("network_cmd_port") ? "55355" : "true";
            for (String line : text.split("\\r?\\n")) {
                String[] parts = line.split("=", 2);
                if (parts.length != 2 || !parts[0].trim().equals(setting)) continue;
                count++;
                if (!parts[1].trim().equals("\"" + wanted + "\"")) {
                    throw new IOException("Required setting was not saved: " + setting);
                }
            }
            if (count != 1) throw new IOException("Required setting is missing or duplicated: " + setting);
        }
        if (original.length != 0 && !unrelated(original).equals(unrelated(saved))) {
            throw new IOException("Unrelated RetroArch settings changed during setup");
        }
    }
}
