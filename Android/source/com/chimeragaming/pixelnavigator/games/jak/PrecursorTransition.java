package com.chimeragaming.pixelnavigator.games.jak;

import android.graphics.Bitmap;
import android.graphics.Rect;
import org.json.JSONArray;
import org.json.JSONObject;

final class PrecursorTransition {
    static final PrecursorTransition[] NONE = new PrecursorTransition[0];

    final String name;
    final Rect placement;
    private final float minX, minY, minZ, maxX, maxY, maxZ;
    Bitmap art;

    PrecursorTransition(JSONObject json) throws Exception {
        name = json.getString("name");
        if (!name.matches("[a-z0-9]+--[a-z0-9]+")) throw new IllegalArgumentException("Invalid transition filename");
        JSONArray bounds = json.getJSONArray("bounds");
        minX = (float) bounds.getDouble(0);
        minZ = (float) bounds.getDouble(1);
        minY = (float) bounds.getDouble(2);
        maxX = (float) bounds.getDouble(3);
        maxZ = (float) bounds.getDouble(4);
        maxY = (float) bounds.getDouble(5);
        JSONArray rect = json.optJSONArray("rect");
        placement = rect == null ? null : new Rect(rect.getInt(0), rect.getInt(1), rect.getInt(2), rect.getInt(3));
    }

    boolean near(float x, float y, float z) {
        return x >= minX - 12 && x <= maxX + 12 && z >= minZ - 12 && z <= maxZ + 12
                && y >= minY - 16 && y <= maxY + 16;
    }
}
