package com.chimeragaming.pixelnavigator.games.jak;

import android.graphics.Rect;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

final class PrecursorWorldLayout {
    static final String SURFACE_ROOT = "jak_precursor_world/";

    private PrecursorWorldLayout() {}

    static final class Surface {
        final Set<String> covered = new HashSet<>();
        final List<PrecursorWorldView.Entry> tiles = new ArrayList<>();
        final List<PrecursorWorldView.Entry> water = new ArrayList<>();

        Surface(JSONObject index) throws JSONException {
            JSONArray scenes = index.getJSONArray("covered");
            for (int i = 0; i < scenes.length(); i++) covered.add(scenes.getString(i));
            readTiles(index.getJSONArray("tiles"), tiles);
            JSONArray waterDefinitions = index.optJSONArray("water");
            if (waterDefinitions != null) readTiles(waterDefinitions, water);
            if (covered.isEmpty() || tiles.isEmpty()) throw new JSONException("Empty native world surface");
        }

        private static void readTiles(JSONArray definitions, List<PrecursorWorldView.Entry> entries)
                throws JSONException {
            for (int i = 0; i < definitions.length(); i++) {
                JSONObject tile = definitions.getJSONObject(i);
                String image = tile.getString("image");
                if (!image.matches("[a-z0-9_-]+\\.webp")) throw new JSONException("Invalid world tile asset");
                JSONArray bounds = tile.getJSONArray("boundsXZ");
                float left = (float) bounds.getDouble(0), top = (float) bounds.getDouble(1);
                float right = (float) bounds.getDouble(2), bottom = (float) bounds.getDouble(3);
                if (!Float.isFinite(left) || !Float.isFinite(top) || !Float.isFinite(right)
                        || !Float.isFinite(bottom) || left >= right || top >= bottom) {
                    throw new JSONException("Invalid world tile bounds for " + image);
                }
                entries.add(new PrecursorWorldView.Entry("surface:" + tile.getString("id"), "", SURFACE_ROOT + image,
                        left, top, right, bottom, left, top, 1, 1));
            }
        }
    }

    static PrecursorWorldView.Entry layer(PrecursorWorldView.Entry terrain, String root, Rect placement,
            float pixelsPerX, float pixelsPerZ, int ocean) {
        float left = terrain.bounds.left + placement.left / pixelsPerX;
        float top = terrain.bounds.top + placement.top / pixelsPerZ;
        float right = terrain.bounds.left + placement.right / pixelsPerX;
        float bottom = terrain.bounds.top + placement.bottom / pixelsPerZ;
        return new PrecursorWorldView.Entry("layer:" + root + terrain.id, "", root + terrain.id + ".png",
                left, top, right, bottom, left, top, 1, 1, ocean);
    }

    static List<PrecursorWorldView.Entry> entries(JSONArray scenes, String assetRoot) throws JSONException {
        List<PrecursorWorldView.Entry> entries = new ArrayList<>(scenes.length());
        Set<String> ids = new HashSet<>();
        for (int index = 0; index < scenes.length(); index++) {
            JSONObject scene = scenes.getJSONObject(index);
            String id = scene.getString("id");
            if (!ids.add(id)) throw new JSONException("Duplicate world scene " + id);
            JSONObject transform = scene.getJSONObject("worldToPixel");
            float originX = (float) transform.getDouble("originX");
            float originZ = (float) transform.getDouble("originZ");
            float width = scene.getInt("width") / (float) transform.getDouble("pixelsPerX");
            float height = scene.getInt("height") / (float) transform.getDouble("pixelsPerZ");
            if (!Float.isFinite(originX) || !Float.isFinite(originZ) || !Float.isFinite(width)
                    || !Float.isFinite(height) || width <= 0 || height <= 0) {
                throw new JSONException("Invalid world bounds for " + id);
            }

            float left = originX + insetOffsetX(id);
            entries.add(new PrecursorWorldView.Entry(id, name(id), assetRoot + scene.getString("image"),
                    left, originZ, left + width, originZ + height, originX, originZ, 1f, 1f));
        }
        return entries;
    }

    private static float insetOffsetX(String id) {
        // These floors share X/Z with surface terrain. Move their overview tiles into free space.
        switch (id) {
            case "jungleb": return 435f;
            case "sunken": return 650f;
            case "sunkenb": return 1150f;
            case "finalboss": return -2200f;
            default: return 0f;
        }
    }

    private static String name(String id) {
        switch (id) {
            case "beach": return "Sentinel Beach";
            case "citadel": return "Gol and Maia's Citadel";
            case "darkcave": return "Dark Eco Cave";
            case "finalboss": return "Final Battle";
            case "firecanyon": return "Fire Canyon";
            case "jungle": return "Forbidden Jungle";
            case "jungleb": return "Jungle Temple";
            case "lavatube": return "Lava Tube";
            case "maincave": return "Spider Cave";
            case "misty": return "Misty Island";
            case "ogre": return "Mountain Pass";
            case "robocave": return "Precursor Robot Cave";
            case "rolling": return "Precursor Basin";
            case "snow": return "Snowy Mountain";
            case "sunken": return "Lost Precursor City";
            case "sunkenb": return "Lost Precursor City Lower Level";
            case "swamp": return "Boggy Swamp";
            case "training": return "Geyser Rock";
            case "village1": return "Sandover Village";
            case "village2": return "Rock Village";
            case "village3": return "Volcanic Crater";
            default: return id;
        }
    }
}
