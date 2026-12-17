package com.chimeragaming.pixelnavigator.ui;

// Compilation signatures only. The app retains its recovered implementations.
public interface HudTelemetrySource {
    HudTelemetry hudTelemetry();
    void setHudEmbedded(boolean enabled);
    void onCompanionSettingsChanged();
}
