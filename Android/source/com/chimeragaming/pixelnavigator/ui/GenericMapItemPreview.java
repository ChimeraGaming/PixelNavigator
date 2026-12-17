package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import java.io.InputStream;
import java.io.ByteArrayOutputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;
import org.json.JSONObject;

/** Item targets use the same unclaimed records and transform as the map markers. */
public final class GenericMapItemPreview {
    private static final Map<View, State> states = new WeakHashMap<>();
    private static final class Target {
        final float x, y, radius;
        final String name;
        final int itemId;
        Target(float x, float y, float radius, String name, int itemId) {
            this.x = x; this.y = y; this.radius = radius; this.name = name; this.itemId = itemId;
        }
    }
    private static final class State {
        final List<Target> targets = new ArrayList<>();
        final Rect bounds = new Rect();
        final Map<String, Bitmap> icons = new HashMap<>();
        Map<String, String> iconIds;
        String gameId;
        Target pressed, shown;
        Bitmap label;
        float downX, downY;
        boolean moved;
        long expires;
    }
    private GenericMapItemPreview() {}

    public static void update(View view, Canvas canvas, List<?> items, float left, float top, float scale) {
        State state = states.get(view);
        if (state == null) { state = new State(); states.put(view, state); }
        state.targets.clear();
        canvas.getClipBounds(state.bounds);
        if (items == null) return;
        boolean showPickups = setting(view, "show_pickup_items");
        boolean showHidden = setting(view, "show_hidden_items");
        float radius = Math.max(12f * view.getResources().getDisplayMetrics().density, 8f * scale);
        for (Object item : items) {
            try {
                Class<?> type = item.getClass();
                String kind = (String) type.getMethod("getKind").invoke(item);
                if (!(showPickups && "pickup".equals(kind) || showHidden && "hidden".equals(kind))) continue;
                String name = (String) type.getMethod("getName").invoke(item);
                int identifier = ((Number) type.getMethod("getItemId").invoke(item)).intValue();
                if (name == null || name.trim().isEmpty() || identifier == 32781 || name.matches("Item [0-9]+")) name = "Item";
                int tileX = ((Number) type.getMethod("getX").invoke(item)).intValue();
                int tileY = ((Number) type.getMethod("getY").invoke(item)).intValue();
                float x = left + (tileX + .5f) * 16f * scale;
                float y = top + (tileY + .5f) * 16f * scale;
                if (state.bounds.contains((int) x, (int) y)) state.targets.add(new Target(x, y, radius, name.trim(), identifier));
            } catch (Exception ignored) {
                // An older map record without item metadata has no preview.
            }
        }
        if (state.shown != null && !state.targets.contains(state.shown)) {
            boolean found = false;
            for (Target target : state.targets) {
                if (target.name.equals(state.shown.name) && Math.abs(target.x-state.shown.x)<1 && Math.abs(target.y-state.shown.y)<1) { found = true; break; }
            }
            if (!found) state.shown = null;
        }
    }

    private static boolean setting(View view, String key) {
        try {
            Class<?> type = Class.forName("com.chimeragaming.pixelnavigator.PixelNavigatorSettings");
            Object instance = type.getField("INSTANCE").get(null);
            return (Boolean) type.getMethod("boolean", android.content.Context.class, String.class, boolean.class)
                    .invoke(instance, view.getContext(), key, true);
        } catch (Exception unavailable) {
            return true;
        }
    }

    public static boolean touch(View view, MotionEvent event) {
        State state = states.get(view);
        if (state == null) return false;
        int action = event.getActionMasked();
        float x = event.getX(), y = event.getY();
        if (action == MotionEvent.ACTION_DOWN) {
            state.pressed = null;
            float best = Float.MAX_VALUE;
            for (Target target : state.targets) {
                float distance = (float) Math.hypot(x-target.x, y-target.y);
                if (distance <= target.radius && distance < best) { state.pressed = target; best = distance; }
            }
            state.downX = x; state.downY = y; state.moved = false;
            return state.pressed != null;
        }
        if (state.pressed == null) return false;
        if (action == MotionEvent.ACTION_MOVE) {
            if (Math.hypot(x-state.downX, y-state.downY) > ViewConfiguration.get(view.getContext()).getScaledTouchSlop()) state.moved = true;
            return true;
        }
        if (action == MotionEvent.ACTION_UP) {
            if (!state.moved) {
                state.shown = state.pressed;
                Bitmap picture = icon(view, state, state.shown.name, state.shown.itemId);
                if (picture == null) picture = icon(view, state,
                        isTreJohto(view, state) ? "Item" : "Poké Ball", 0);
                try { state.label = MapItemTapLabels.nativeLabel(view, state.shown.name, picture); }
                catch (Exception unavailable) { state.label = null; }
                state.expires = android.os.SystemClock.uptimeMillis() + 2000;
                view.invalidate();
                view.postInvalidateDelayed(2000);
                view.performClick();
            }
            state.pressed = null;
            return true;
        }
        state.pressed = null;
        return action == MotionEvent.ACTION_CANCEL;
    }

    private static String key(String text) { return text.toLowerCase(java.util.Locale.ROOT).replaceAll("[^a-z0-9]", ""); }
    private static String gameId(View view, State state) {
        if (state.gameId != null) return state.gameId;
        try {
            java.lang.reflect.Field field = view.getClass().getDeclaredField("config");
            field.setAccessible(true);
            Object config = field.get(view);
            state.gameId = String.valueOf(config.getClass().getMethod("getGameId").invoke(config));
        } catch (Exception unavailable) {
            state.gameId = "";
        }
        return state.gameId;
    }

    private static boolean isTreJohto(View view, State state) {
        return "pokemon_team_rocket_edition_dragonsden".equals(gameId(view, state));
    }

    private static Bitmap icon(View view, State state, String name, int itemId) {
        if (isTreJohto(view, state)) {
            String ownKey = "tre:" + itemId;
            if (!state.icons.containsKey(ownKey)) {
                Bitmap own = null;
                if (itemId >= 0) {
                    try (InputStream input = PokemonBundleInput.open(view.getContext().getAssets(),
                            "games/pokemon_team_rocket_edition_dragonsden/hud/native/items/" + itemId + ".png")) {
                        own = BitmapFactory.decodeStream(input);
                    } catch (Exception unavailable) {
                        // A scripted or unused item may not have cartridge artwork.
                    }
                }
                state.icons.put(ownKey, own);
            }
            return state.icons.get(ownKey);
        }
        if (itemId > 0 && "pokemon_lazarus".equals(gameId(view, state))) {
            String ownKey = "lazarus:" + itemId;
            if (!state.icons.containsKey(ownKey)) {
                Bitmap own = null;
                try (InputStream input = PokemonBundleInput.open(view.getContext().getAssets(),
                        "games/pokemon_lazarus/hud/native/items/" + itemId + ".png")) {
                    own = BitmapFactory.decodeStream(input);
                } catch (Exception unavailable) {
                    // Some scripted objects have no item artwork in the cartridge.
                }
                state.icons.put(ownKey, own);
            }
            Bitmap own = state.icons.get(ownKey);
            if (own != null) return own;
        }
        String normalized = key(name);
        if (state.icons.containsKey(normalized)) return state.icons.get(normalized);
        try {
            if (state.iconIds == null) {
                state.iconIds = new HashMap<>();
                try (InputStream input = PokemonBundleInput.open(view.getContext().getAssets(), "games/pokemon_unbound/hud/native/native.json")) {
                    ByteArrayOutputStream out = new ByteArrayOutputStream();
                    byte[] chunk = new byte[4096];
                    for (int read; (read = input.read(chunk)) != -1;) out.write(chunk, 0, read);
                    JSONObject items = new JSONObject(new String(out.toByteArray(), "UTF-8")).getJSONObject("items");
                    java.util.Iterator<String> ids = items.keys();
                    while (ids.hasNext()) {
                        String id = ids.next();
                        String itemName = items.getJSONObject(id).optString("name", "");
                        if (!itemName.isEmpty()) state.iconIds.put(key(itemName), id);
                    }
                }
            }
            String id = state.iconIds.get(normalized);
            if (id != null) {
                try (InputStream input = PokemonBundleInput.open(view.getContext().getAssets(), "games/pokemon_unbound/hud/native/items/"+id+".png")) {
                    Bitmap bitmap = BitmapFactory.decodeStream(input);
                    state.icons.put(normalized, bitmap);
                    return bitmap;
                }
            }
        } catch (Exception ignored) {
            // The verified name remains useful when matching artwork is unavailable.
        }
        state.icons.put(normalized, null);
        return null;
    }

    public static void draw(View view, Canvas canvas) {
        State state = states.get(view);
        if (state == null || state.label == null || android.os.SystemClock.uptimeMillis() >= state.expires) return;
        float density = view.getResources().getDisplayMetrics().density;
        float scale = Math.min(4*density/2.3f, state.bounds.width()*.85f/state.label.getWidth());
        float width = state.label.getWidth()*scale, height = state.label.getHeight()*scale;
        Paint paint = new Paint();
        paint.setFilterBitmap(false);
        canvas.drawBitmap(state.label, null, new RectF(state.bounds.exactCenterX()-width/2,
                state.bounds.exactCenterY()-height/2, state.bounds.exactCenterX()+width/2,
                state.bounds.exactCenterY()+height/2), paint);
    }
}
