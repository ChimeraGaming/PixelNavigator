package com.chimeragaming.pixelnavigator.games.jak;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

final class PrecursorWorldSeams {
    private PrecursorWorldSeams() {}

    static List<PrecursorWorldView.Entry> entries(List<PrecursorWorldView.Entry> tiles, JSONArray scenes,
            JSONObject routes, JSONObject legacy, String assetRoot) throws JSONException {
        Map<String, PrecursorWorldView.Entry> byId = new LinkedHashMap<>();
        for (PrecursorWorldView.Entry tile : tiles) byId.put(tile.id, tile);

        List<PrecursorWorldView.Entry> seams = new ArrayList<>();
        for (int i = 0; i < scenes.length(); i++) {
            JSONObject scene = scenes.getJSONObject(i);
            String id = scene.getString("id");
            PrecursorWorldView.Entry tile = byId.get(id);
            if (tile == null) continue;

            JSONObject transform = scene.getJSONObject("worldToPixel");
            float pixelsPerX = (float) transform.getDouble("pixelsPerX");
            float pixelsPerZ = (float) transform.getDouble("pixelsPerZ");
            JSONArray oldRect = legacy.optJSONArray(id);
            if (oldRect != null) {
                // These crops connect Sandover Village and Sentinel Beach.
                PrecursorWorldView.Entry other = byId.get("beach".equals(id) ? "village1" : "beach");
                if (sharesCoordinates(tile, other))
                    seams.add(entry(tile, id, oldRect, pixelsPerX, pixelsPerZ, assetRoot));
            }

            JSONArray neighbors = routes.optJSONArray(id);
            if (neighbors == null) continue;
            String prefix = id + "--";
            for (int j = 0; j < neighbors.length(); j++) {
                JSONObject route = neighbors.getJSONObject(j);
                String name = route.getString("name");
                JSONArray rect = route.optJSONArray("rect");
                if (rect == null || !name.startsWith(prefix)) continue;
                PrecursorWorldView.Entry other = byId.get(name.substring(prefix.length()));
                if (sharesCoordinates(tile, other))
                    seams.add(entry(tile, name, rect, pixelsPerX, pixelsPerZ, assetRoot));
            }
        }
        return seams;
    }

    private static boolean sharesCoordinates(PrecursorWorldView.Entry a, PrecursorWorldView.Entry b) {
        if (b == null) return false;
        // A seam connects areas on the same plane. Insets represent separate floors.
        return Math.abs((a.bounds.left - a.originX) - (b.bounds.left - b.originX)) < .01f
                && Math.abs((a.bounds.top - a.originZ) - (b.bounds.top - b.originZ)) < .01f;
    }

    private static PrecursorWorldView.Entry entry(PrecursorWorldView.Entry tile, String name, JSONArray rect,
            float pixelsPerX, float pixelsPerZ, String assetRoot) throws JSONException {
        int left = rect.getInt(0), top = rect.getInt(1), right = rect.getInt(2), bottom = rect.getInt(3);
        if (right <= left || bottom <= top) throw new JSONException("Invalid world seam bounds for " + name);
        float scaleX = tile.unitsToAtlasX / pixelsPerX;
        float scaleZ = tile.unitsToAtlasZ / pixelsPerZ;
        return new PrecursorWorldView.Entry("seam:" + name, "", assetRoot + name + ".png",
                tile.bounds.left + left * scaleX, tile.bounds.top + top * scaleZ,
                tile.bounds.left + right * scaleX, tile.bounds.top + bottom * scaleZ,
                tile.originX + left / pixelsPerX, tile.originZ + top / pixelsPerZ,
                tile.unitsToAtlasX, tile.unitsToAtlasZ);
    }
}
