package com.chimeragaming.pixelnavigator.ui;

public final class DownloadLabels {
    private DownloadLabels() {}

    public static String version(String value) {
        if (value == null || value.trim().isEmpty()
                || value.equalsIgnoreCase("provided-build")
                || value.equalsIgnoreCase("Provided build")) {
            return " - Version unknown";
        }
        value = value.trim();
        if (Character.isDigit(value.charAt(0))) value = "v" + value;
        return " - " + value;
    }
}
