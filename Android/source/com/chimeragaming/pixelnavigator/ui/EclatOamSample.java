package com.chimeragaming.pixelnavigator.ui;

/** One OAM frame and the player world position measured for that frame. */
public final class EclatOamSample {
    public final byte[] oam;
    public final float playerX;
    public final float playerY;

    public EclatOamSample(byte[] oam, float playerX, float playerY) {
        this.oam = oam;
        this.playerX = playerX;
        this.playerY = playerY;
    }
}
