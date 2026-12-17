package com.chimeragaming.pixelnavigator.games.jak;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.LightingColorFilter;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.view.GestureDetector;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;
import com.chimeragaming.pixelnavigator.games.dragonquestv.DragonQuestVMemory;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import com.chimeragaming.pixelnavigator.ui.PopupTheme;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONArray;
import org.json.JSONObject;

/*
 * Contents
 * [01] View state and controls
 * [02] Memory polling and state changes
 * [03] Map presentation and settings
 * [04] Collection summary and map markers
 */
/* [01] View state and controls */
public final class PrecursorTrackingView extends FrameLayout {
    static final String LIQUID_ROOT = "jak_precursor_liquids/";
    static final String STRUCTURE_ROOT = "jak_precursor_structures/";
    static final String TRANSITION_ROOT = "jak_precursor_transitions/";
    private static final String MAP_ROOT = "games/jak_precursor_legacy_ps2/maps/";
    private static final String[] FILTERS = {
            "Precursor orbs", "Power cells", "Scout flies", "NPCs", "Enemies", "Show collected",
            "Yellow Eco", "Red Eco", "Blue Eco", "Green Eco", "Eco vents", "Doors", "Reward events"
    };
    private static final String[] HUD_OPTIONS = {
            "Precursor orb count", "Power cell count", "Scout fly count", "Map name", "Switch Map", "Player marker"
    };
    private static final int HUD_MAP_NAME = 3;
    private static final int HUD_SWITCH_MAP = 4;
    private static final int HUD_PLAYER = 5;
    private static final int HUD_ALL = (1 << HUD_OPTIONS.length) - 1;
    private static final int SHOW_COLLECTED = 1 << 5;
    private static final int COLLECTIBLE_CATEGORY_COUNT = 3;
    private static final int FIRST_ECO = 6;
    private static final int BLUE_ECO = FIRST_ECO + 2;
    private static final int GREEN_ECO = FIRST_ECO + 3;
    private static final int BLUE_VENT_VALVE_TASK = 2;
    private static final PorterDuffColorFilter BLUE_VENT_GLOW = new PorterDuffColorFilter(0xff589cff, PorterDuff.Mode.SRC_IN);
    private static final PorterDuffColorFilter BLUE_VENT_SPARK = new PorterDuffColorFilter(0xffe6f6ff, PorterDuff.Mode.SRC_IN);
    private static final PorterDuffColorFilter GREEN_VENT_GLOW = new PorterDuffColorFilter(0xff53c824, PorterDuff.Mode.SRC_IN);
    private static final PorterDuffColorFilter GREEN_VENT_SPARK = new PorterDuffColorFilter(0xffbaff51, PorterDuff.Mode.SRC_IN);
    private static final PorterDuffXfermode VENT_ADDITIVE = new PorterDuffXfermode(PorterDuff.Mode.ADD);
    private static final float MIN_TOP_DOWN_ZOOM = .5f;
    private static final String TOP_DOWN_ZOOM_PREF = "top_down_zoom";
    private static final String TERRAIN_ZOOM_PREF = "terrain_zoom";
    private static final int ECO_FILTERS = 15 << FIRST_ECO;
    private static final int VENT_CATEGORY = 10;
    private static final int DOOR_CATEGORY = 11;
    private static final int REWARD_EVENTS = 1 << 12;
    private static final int GEYSER_PERIOD = 4800;
    private static final int GEYSER_BURST = 1350;
    private static final int GEYSER_LIFETIME = 600;
    // Training particle actors and first rising-water launcher offset in native 300 Hz ticks.
    private static final Geyser[] GEYSERS = {
            new Geyser(-1138.0146f, 7.523421f, 910.01556f, 4650),
            new Geyser(-1240.0172f, 15.593744f, 949.7642f, 3450),
            new Geyser(-1319.7031f, 17.947119f, 1076.7571f, 1050),
            new Geyser(-1100.7557f, 1.4300936f, 1066.0323f, 2250)
    };
    private static final int LOCATION_FILTERS = (1 << VENT_CATEGORY) | (1 << DOOR_CATEGORY);
    private static final int[] COLORS = {
            0xffffb158, 0xff6ce2fa, 0xffffd879, 0, 0, 0, 0xffffd94c, 0xffff6470, 0xff58c5ff, 0xff6be36f, 0, 0xffedcf9e
    };
    private static final PorterDuffColorFilter[] ECO_TINTS = {
            ecoTint(FIRST_ECO), ecoTint(FIRST_ECO + 1), ecoTint(FIRST_ECO + 2), ecoTint(FIRST_ECO + 3)
    };
    private static final long POSITION_PERIOD_NANOS = 16_666_667L;
    private static final float POSITION_EPSILON_METERS = .015f;
    private static final float FOLLOW_DISTANCE_METERS = .04f;
    private static final long FOLLOW_SAMPLE_NANOS = 250_000_000L;
    private final SharedPreferences preferences;
    private final MapCanvas map;
    private final PrecursorWorldView world;
    private PrecursorTerrainView terrain;
    private final TextView viewMode, worldMode, regionPicker, worldItems;
    private boolean worldReady, preferWorld;
    private boolean preferTerrain, showingTerrain;
    private volatile boolean turnWithCamera;
    private Bitmap[] sprites;
    private Bitmap[] ventSprites;
    private final FrameLayout heading;
    private final TextView regionName, counts;
    private final AtomicBoolean posted = new AtomicBoolean();
    private final RectF bitmapBounds = new RectF();
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private volatile Session active;
    private volatile Update pending;
    private Update shown;
    private PrecursorState.Frame followPosition;
    private long followPositionAt;
    private String previousSummary = "";
    private String previousTitle = "";
    private volatile int filters;
    private int hudParts;
    private int playerMarkerSize;
    private volatile boolean dotPlayerMarker;
    private boolean clearForeground;
    private float zoom, dragX, dragY;
    private PointF zoomAnchor;
    private boolean detected, touchingMap;

    public PrecursorTrackingView(Context context) {
        super(context);
        preferences = context.getSharedPreferences("jak_precursor_companion", Context.MODE_PRIVATE);
        zoom = savedZoom(TOP_DOWN_ZOOM_PREF, MIN_TOP_DOWN_ZOOM);
        filters = (preferences.getInt("categories", 7) & 7)
                | (preferences.getInt("actor_categories", 24) & 24)
                | (preferences.getBoolean("show_collected", false) ? SHOW_COLLECTED : 0)
                | (preferences.getInt("eco_categories", ECO_FILTERS) & ECO_FILTERS)
                | (preferences.getInt("location_categories", LOCATION_FILTERS) & LOCATION_FILTERS)
                | (preferences.getBoolean("reward_events", true) ? REWARD_EVENTS : 0);
        hudParts = preferences.getInt("hud_parts", HUD_ALL);
        playerMarkerSize = Math.max(1, Math.min(3, preferences.getInt("player_marker_size", 3)));
        dotPlayerMarker = preferences.getBoolean("player_marker_dot", false);
        clearForeground = preferences.getBoolean("clear_foreground", true);
        preferTerrain = preferences.getBoolean("terrain", false);
        preferWorld = preferences.getBoolean("world_map", true);
        turnWithCamera = preferences.getBoolean("turn_with_camera", false);
        setBackgroundColor(0xff020711);
        map = new MapCanvas(context);
        addView(map, new FrameLayout.LayoutParams(-1, -1));
        world = new PrecursorWorldView(context, new PrecursorWorldView.Listener() {
            @Override public void cameraChanged() { updateSummary(); }
            @Override public void drawLiveDetail(Canvas canvas) { map.drawWorldOverlays(canvas); }
            @Override public void inspect(float x, float y) {
                Point point = map.hit(x, y);
                if (point != null) showPoint(point);
            }
        });
        world.setTag("map_direct_control");
        world.setVisibility(GONE);
        addView(world, new FrameLayout.LayoutParams(-1, -1));

        heading = new FrameLayout(context);
        addView(heading, new FrameLayout.LayoutParams(-1, -1));

        counts = label(context, 13, Color.WHITE);
        counts.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
        counts.setPadding(dp(8), dp(5), dp(8), dp(5));
        counts.setShadowLayer(dp(2), 0, dp(1), 0xe6020711);
        FrameLayout.LayoutParams countPosition = new FrameLayout.LayoutParams(-2, -2, Gravity.TOP | Gravity.LEFT);
        countPosition.setMargins(dp(8), dp(8), dp(148), 0);
        heading.addView(counts, countPosition);

        regionName = label(context, 16, Color.WHITE);
        regionName.setSingleLine();
        regionName.setEllipsize(android.text.TextUtils.TruncateAt.END);
        regionName.setPadding(dp(8), dp(4), dp(8), dp(4));
        regionName.setShadowLayer(dp(2), 0, dp(1), 0xe6020711);
        FrameLayout.LayoutParams namePosition = new FrameLayout.LayoutParams(-2, -2, Gravity.BOTTOM | Gravity.LEFT);
        namePosition.setMargins(dp(8), 0, dp(8), dp(8));
        heading.addView(regionName, namePosition);

        viewMode = label(context, 13, 0xffc6e7ff);
        viewMode.setText("Switch Map");
        viewMode.setMaxLines(2);
        viewMode.setContentDescription("Switch Map");
        viewMode.setTag("map_direct_control");
        viewMode.setGravity(Gravity.CENTER);
        android.util.TypedValue tapBackground = new android.util.TypedValue();
        if (context.getTheme().resolveAttribute(android.R.attr.selectableItemBackground, tapBackground, true)) {
            viewMode.setBackgroundResource(tapBackground.resourceId);
        }
        viewMode.setVisibility(GONE);
        viewMode.setOnClickListener(view -> switchMap());
        FrameLayout.LayoutParams switchPosition = new FrameLayout.LayoutParams(dp(60), dp(60), Gravity.TOP | Gravity.RIGHT);
        switchPosition.setMargins(0, dp(8), dp(8), 0);
        heading.addView(viewMode, switchPosition);

        worldMode = label(context, 13, 0xffc6e7ff);
        worldMode.setText("World Map");
        worldMode.setContentDescription("World Map");
        worldMode.setTag("map_direct_control");
        worldMode.setGravity(Gravity.CENTER);
        worldMode.setMaxLines(2);
        if (tapBackground.resourceId != 0) worldMode.setBackgroundResource(tapBackground.resourceId);
        worldMode.setOnClickListener(view -> {
            if (isWorldShown()) world.findPlayer();
            else showWorldMap();
        });
        worldMode.setVisibility(GONE);
        FrameLayout.LayoutParams worldPosition = new FrameLayout.LayoutParams(dp(72), dp(60), Gravity.TOP | Gravity.RIGHT);
        worldPosition.setMargins(0, dp(8), dp(68), 0);
        heading.addView(worldMode, worldPosition);

        regionPicker = label(context, 13, 0xffc6e7ff);
        regionPicker.setText("Regions");
        regionPicker.setTag("map_direct_control");
        regionPicker.setGravity(Gravity.CENTER);
        if (tapBackground.resourceId != 0) regionPicker.setBackgroundResource(tapBackground.resourceId);
        regionPicker.setOnClickListener(view -> pickWorldRegion());
        regionPicker.setVisibility(GONE);
        FrameLayout.LayoutParams pickerPosition = new FrameLayout.LayoutParams(dp(72), dp(48), Gravity.BOTTOM | Gravity.RIGHT);
        pickerPosition.setMargins(0, 0, dp(8), dp(8));
        heading.addView(regionPicker, pickerPosition);

        worldItems = label(context, 13, 0xffc6e7ff);
        worldItems.setText("Items");
        worldItems.setTag("map_direct_control");
        worldItems.setGravity(Gravity.CENTER);
        if (tapBackground.resourceId != 0) worldItems.setBackgroundResource(tapBackground.resourceId);
        worldItems.setOnClickListener(view -> showMapItems());
        worldItems.setVisibility(GONE);
        FrameLayout.LayoutParams itemsPosition = new FrameLayout.LayoutParams(dp(56), dp(48), Gravity.BOTTOM | Gravity.RIGHT);
        itemsPosition.setMargins(0, 0, dp(80), dp(8));
        heading.addView(worldItems, itemsPosition);
        heading.setVisibility(GONE);
        counts.setVisibility(GONE);
    }

    private static PorterDuffColorFilter ecoTint(int category) {
        return new PorterDuffColorFilter(COLORS[category], PorterDuff.Mode.SRC_IN);
    }

    private int dp(float amount) {
        return Math.round(amount * getResources().getDisplayMetrics().density);
    }

    private static TextView label(Context context, int size, int color) {
        TextView label = new TextView(context);
        label.setTextSize(size);
        label.setTextColor(color);
        label.setGravity(Gravity.CENTER_VERTICAL);
        return label;
    }

    public boolean hasDetectedGame() {
        return detected;
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        Session session = new Session();
        active = session;
        session.worker.execute(() -> {
            try {
                session.atlas = new Atlas(getContext());
                session.memory = new DragonQuestVMemory();
                session.state = new PrecursorState(session.memory::readMany);
                pollAtFrameRate(session);
            } catch (Exception failure) {
                android.util.Log.e("PrecursorMap", "Could not start companion", failure);
            }
        });
    }

    @Override protected void onDetachedFromWindow() {
        Session session = active;
        active = null;
        pending = null;
        if (session != null) {
            session.worker.execute(() -> {
                if (session.memory != null) session.memory.close();
            });
            session.worker.shutdown();
        }
        if (terrain != null && showingTerrain) terrain.onPause();
        super.onDetachedFromWindow();
    }

    /* [02] Memory polling and state changes */
    private void pollAtFrameRate(Session session) {
        if (session != active) return;
        long start = System.nanoTime();
        poll(session);
        if (session != active) return;
        long delay = Math.max(1_000_000L, POSITION_PERIOD_NANOS - (System.nanoTime() - start));
        try {
            session.worker.schedule(() -> pollAtFrameRate(session), delay, TimeUnit.NANOSECONDS);
        } catch (java.util.concurrent.RejectedExecutionException closing) {
            if (!session.worker.isShutdown()) throw closing;
        }
    }

    private void poll(Session session) {
        if (session != active || !isShown()) return;
        try {
            boolean trackBlueVents = (filters & (1 << VENT_CATEGORY)) != 0;
            PrecursorState.Frame frame = session.state.read(turnWithCamera,
                    session.scene != null && ((trackBlueVents && session.scene.blueVentIds.length > 0) || session.scene.waterfalls.length > 0),
                    !dotPlayerMarker, true);
            if (frame == null) return;
            Scene scene = session.atlas.scenes.get(frame.scene);
            if (scene == null) return;
            float x = scene.px(frame.x), z = scene.pz(frame.z);
            if (x < -scene.width * .1f || z < -scene.height * .1f
                    || x > scene.width * 1.1f || z > scene.height * 1.1f) return;
            if (scene != session.scene) {
                session.bitmap = session.atlas.bitmap(scene);
                session.scene = scene;
                session.inactiveEco = Collections.emptySet();
                session.blueVentStates = Collections.emptyMap();
                session.brokenCrates = Collections.emptySet();
                session.nextCrateRead = session.nextRewards = 0;
                session.rewardPositions = Collections.emptyMap();
                session.nextEco = session.nextBlueVentRead = 0;
            }
            PrecursorState.OrbSnapshot claimed = session.state.readOrbs(frame);
            Update old = session.last;
            long now = System.nanoTime();
            if (scene.actorIds.length > 0 && claimed != null && (session.actorScene != scene || now >= session.nextActors)) {
                try {
                    List<PrecursorState.Actor> actors = session.state.readActors(frame, claimed, scene.actorIds);
                    if (!sameActors(session.actors, actors)) session.actors = actors;
                } catch (IOException unavailable) {
                    if (session.actorScene != scene) session.actors = Collections.emptyList();
                }
                session.actorScene = scene;
                session.nextActors = now + 100_000_000L;
            } else if (scene.actorIds.length == 0 || claimed == null) {
                session.actors = Collections.emptyList();
            }
            if ((filters & ECO_FILTERS) != 0 && scene.ecoIds.length > 0 && now >= session.nextEco) {
                session.nextEco = now + 125_000_000L;
                try {
                    Set<Integer> inactive = session.state.readInactiveEco(claimed, scene.ecoIds);
                    if (!inactive.equals(session.inactiveEco)) session.inactiveEco = inactive;
                } catch (IOException unavailable) {
                    // Keep the last Eco state until the next native read succeeds.
                }
            }
            if (trackBlueVents && scene.blueVentIds.length > 0 && now >= session.nextBlueVentRead) {
                session.nextBlueVentRead = now + 125_000_000L;
                try {
                    Map<Integer, Boolean> states = session.state.readBlueVentStates(frame, claimed, scene.blueVentIds);
                    if (!states.equals(session.blueVentStates)) session.blueVentStates = states;
                } catch (IOException unavailable) {
                    // Use the last live vent states until the next native read succeeds.
                }
            }
            if (claimed != null && !scene.crates.isEmpty() && now >= session.nextCrateRead) {
                session.nextCrateRead = now + 100_000_000L;
                try {
                    Set<Integer> broken = session.state.readBrokenNearbyCrates(frame, claimed, scene.crates);
                    if (!broken.equals(session.brokenCrates)) session.brokenCrates = broken;
                } catch (IOException unavailable) {
                    // Keep the last crate state until the next native read succeeds.
                }
            }
            if ((filters & REWARD_EVENTS) != 0 && scene.rewardActors.length > 0 && now >= session.nextRewards) {
                session.nextRewards = now + 250_000_000L;
                try {
                    Map<Integer, PrecursorState.Actor> positions = session.state.readRewardPositions(frame, claimed, scene.rewardActors);
                    if (!positions.isEmpty()) {
                        Map<Integer, PrecursorState.Actor> updated = new LinkedHashMap<>(session.rewardPositions);
                        updated.putAll(positions);
                        if (!sameActors(new ArrayList<>(session.rewardPositions.values()), new ArrayList<>(updated.values())))
                            session.rewardPositions = updated;
                    }
                } catch (IOException unavailable) {
                    // Keep the last verified reward position while the scene is active.
                }
            }
            if (old != null && old.scene == scene && near(old.frame.x, frame.x) && near(old.frame.y, frame.y)
                    && near(old.frame.z, frame.z) && sameHeading(old.frame.cameraYaw, frame.cameraYaw)
                    && sameHeading(old.frame.facingYaw, frame.facingYaw)
                    && old.claimed == claimed && old.actors == session.actors && old.inactiveEco == session.inactiveEco
                    && old.blueVentStates == session.blueVentStates && old.brokenCrates == session.brokenCrates
                    && old.rewardPositions == session.rewardPositions
                    && (scene.blueVentIds.length == 0 || old.frame.cell(BLUE_VENT_VALVE_TASK) == frame.cell(BLUE_VENT_VALVE_TASK))
                    && old.frame.light == frame.light
                    && (frame.pose == null ? old.frame.pose == null : frame.pose.same(old.frame.pose))
                    && old.frame.particleTicks / 10 == frame.particleTicks / 10
                    && old.frame.orbCount(scene.regionIndex) == frame.orbCount(scene.regionIndex)
                    && old.frame.flies(scene.region.flyTask) == frame.flies(scene.region.flyTask)) {
                boolean unchanged = true;
                for (int task : scene.region.cells)
                    if (old.frame.cell(task) != frame.cell(task)) unchanged = false;
                if (unchanged) return;
            }
            Update next = new Update(scene, frame, session.bitmap, claimed, session.atlas.sprites,
                    session.actors, session.inactiveEco, session.atlas.ventSprites,
                    session.blueVentStates, dotPlayerMarker ? null : session.atlas.animation(frame.pose), session.brokenCrates);
            next.rewardPositions = session.rewardPositions;
            session.last = next;
            pending = next;
            if (posted.compareAndSet(false, true)) post(this::present);
        } catch (IOException unavailable) {
            session.state.reset();
            // Hold the last map through room loads and brief transport interruptions.
        }
    }

    private static boolean sameActors(List<PrecursorState.Actor> previous, List<PrecursorState.Actor> next) {
        if (previous.size() != next.size()) return false;
        for (int i = 0; i < next.size(); i++) {
            PrecursorState.Actor a = previous.get(i), b = next.get(i);
            if (a.id != b.id || !near(a.x, b.x) || !near(a.y, b.y) || !near(a.z, b.z)) return false;
        }
        return true;
    }

    private static boolean near(float first, float second) {
        return Math.abs(first - second) < POSITION_EPSILON_METERS;
    }

    private static boolean sameHeading(float a, float b) {
        return Float.compare(a, b) == 0 || Math.abs(Math.IEEEremainder(a - b, 360)) < .25;
    }

    private float cameraHeading() {
        return turnWithCamera && shown != null ? shown.frame.cameraYaw : Float.NaN;
    }

    /* [03] Map presentation and settings */
    private void present() {
        posted.set(false);
        Update next = pending;
        Session session = active;
        if (session == null || next == null) return;
        boolean newWorld = !worldReady && session.atlas != null;
        if (newWorld) {
            world.setWorld(session.atlas.worldEntries, session.atlas.worldArt);
            worldReady = !session.atlas.worldEntries.isEmpty();
        }
        boolean changed = shown == null || shown.scene != next.scene;
        boolean actorsChanged = changed || shown.actors != next.actors;
        long now = System.nanoTime();
        boolean moved = changed || followPosition == null
                || Math.hypot(next.frame.x - followPosition.x, next.frame.z - followPosition.z) >= FOLLOW_DISTANCE_METERS;
        // Rebase small changes so water drift never accumulates into a pan reset.
        if (moved || now - followPositionAt >= FOLLOW_SAMPLE_NANOS) {
            followPosition = next.frame;
            followPositionAt = now;
        }
        boolean recenter = moved && !touchingMap;
        if (changed || (recenter && zoom > 1)) {
            dragX = dragY = 0;
            zoomAnchor = null;
        }
        shown = next;
        sprites = next.sprites;
        ventSprites = next.ventSprites;
        updateWorldPlayer();
        if (newWorld && preferWorld && worldReady) showWorldMap();
        else if (changed) showMapStyle();
        else if (showingTerrain) {
            terrain.followPlayer(next.frame.x, next.frame.y + 1, next.frame.z, recenter);
            terrain.setGameYaw(cameraHeading());
            terrain.setLight(next.frame.light);
            if (actorsChanged) updatePracticeDummies();
        }
        detected = true;
        heading.setVisibility(VISIBLE);
        updateSummary();
        if (!isWorldShown()) map.invalidate();
    }

    private boolean isWorldShown() {
        return world.getVisibility() == VISIBLE;
    }

    private void updateWorldPlayer() {
        if (!isWorldShown() || shown == null) return;
        world.setPlayerMarkerVisible(showHudPart(HUD_PLAYER));
        world.setPlayer(shown.scene.id, shown.frame.x, shown.frame.z);
    }

    private void showWorldMap() {
        if (!worldReady) return;
        if (!preferWorld) preferences.edit().putBoolean("world_map", true).apply();
        preferWorld = true;
        map.setVisibility(INVISIBLE);
        world.setVisibility(VISIBLE);
        updateWorldPlayer();
        showMapStyle();
        updateSummary();
    }

    private void showLiveMap() {
        preferWorld = false;
        preferences.edit().putBoolean("world_map", false).apply();
        dragX = dragY = 0;
        zoomAnchor = null;
        world.setVisibility(GONE);
        map.setVisibility(VISIBLE);
        showMapStyle();
        updateSummary();
    }

    private void pickWorldRegion() {
        Session session = active;
        if (session == null || session.atlas == null || !isWorldShown()) return;
        List<PrecursorWorldView.Entry> entries = new ArrayList<>(session.atlas.worldEntries);
        entries.sort((first, second) -> first.name.compareToIgnoreCase(second.name));
        CharSequence[] names = new CharSequence[entries.size()];
        for (int index = 0; index < entries.size(); index++) names[index] = entries.get(index).name;
        PopupTheme.show(new AlertDialog.Builder(getContext())
                .setTitle("Regions")
                .setItems(names, (dialog, index) -> world.focusScene(entries.get(index).id))
                .setNegativeButton("Cancel", null)
                .create());
    }

    public boolean canSwitchMap() {
        return shown != null && !shown.scene.terrain.isEmpty()
                && ((android.app.ActivityManager) getContext().getSystemService(Context.ACTIVITY_SERVICE))
                .getDeviceConfigurationInfo().reqGlEsVersion >= 0x30000;
    }

    public void switchMap() {
        if (!canSwitchMap()) return;
        if (isWorldShown()) {
            preferTerrain = true;
            preferences.edit().putBoolean("terrain", true).apply();
            showLiveMap();
            return;
        }
        preferTerrain = !showingTerrain;
        preferences.edit().putBoolean("terrain", preferTerrain).apply();
        showMapStyle();
    }

    private void showMapStyle() {
        boolean available = canSwitchMap();
        boolean show = available && preferTerrain && !isWorldShown();
        updateMapControls();
        if (show) {
            if (terrain == null) {
                terrain = new PrecursorTerrainView(getContext(), map::invalidate, () -> {
                    preferTerrain = false;
                    preferences.edit().putBoolean("terrain", false).apply();
                    showMapStyle();
                });
                terrain.resetCamera(savedZoom(TERRAIN_ZOOM_PREF, PrecursorTerrainView.MIN_ZOOM));
                addView(terrain, 0, new FrameLayout.LayoutParams(-1, -1));
            }
            if (!showingTerrain) {
                terrain.setVisibility(VISIBLE);
                terrain.onResume();
            }
            terrain.setGameYaw(cameraHeading());
            terrain.showScene(shown.scene.terrain, shown.scene.oceanColor, shown.scene.transitionRoutes);
            terrain.setLight(shown.frame.light);
            terrain.setLamps(shown.scene.lamps);
            terrain.setClearForeground(clearForeground);
            updatePracticeDummies();
            terrain.followPlayer(shown.frame.x, shown.frame.y + 1, shown.frame.z);
        } else if (showingTerrain && terrain != null) {
            terrain.setVisibility(GONE);
            terrain.onPause();
        }
        showingTerrain = show;
        map.invalidate();
    }

    private void updateMapControls() {
        boolean switchVisible = canSwitchMap() && showHudPart(HUD_SWITCH_MAP);
        viewMode.setVisibility(switchVisible ? VISIBLE : GONE);
        String style = isWorldShown() ? "3D Area" : "Switch Map";
        viewMode.setText(style);
        viewMode.setContentDescription(style);
        String action = isWorldShown() ? "Find Jak" : "World Map";
        worldMode.setText(action);
        worldMode.setContentDescription(action);
        FrameLayout.LayoutParams position = (FrameLayout.LayoutParams) worldMode.getLayoutParams();
        int margin = dp(switchVisible ? 68 : 8);
        if (position.rightMargin != margin) {
            position.rightMargin = margin;
            worldMode.setLayoutParams(position);
        }
        worldMode.setVisibility(worldReady ? VISIBLE : GONE);
        regionPicker.setVisibility(isWorldShown() ? VISIBLE : GONE);
        worldItems.setVisibility(isWorldShown() ? VISIBLE : GONE);
    }

    private float savedZoom(String key, float minimum) {
        float value = preferences.getFloat(key, 1);
        return Float.isFinite(value) ? Math.max(minimum, Math.min(PrecursorTerrainView.MAX_ZOOM, value)) : 1;
    }

    private void saveZoom() {
        String key = showingTerrain ? TERRAIN_ZOOM_PREF : TOP_DOWN_ZOOM_PREF;
        float current = showingTerrain ? terrain.zoom() : zoom;
        if (preferences.getFloat(key, 1) != current) preferences.edit().putFloat(key, current).apply();
    }

    private void updatePracticeDummies() {
        List<PrecursorTerrainView.Dummy> dummies = Collections.emptyList();
        for (PrecursorState.Actor actor : shown.actors) {
            ActorArt art = shown.scene.actorArt.get(actor.id);
            if (art == null || !art.practiceDummy) continue;
            if (dummies.isEmpty()) dummies = new ArrayList<>();
            dummies.add(new PrecursorTerrainView.Dummy(art.image, actor.x, actor.y, actor.z, art.height));
        }
        terrain.setPracticeDummies(shown.scene.terrain, dummies);
    }

    public void addMapSettings(LinearLayout settings) {
        Switch turn = new Switch(getContext());
        turn.setText("Turn with camera");
        turn.setTextColor(Color.WHITE);
        turn.setTextSize(16);
        turn.setPadding(0, dp(8), 0, dp(16));
        turn.setChecked(turnWithCamera);
        settings.addView(turn, 3);
        turn.setOnCheckedChangeListener((button, enabled) -> {
            turnWithCamera = enabled;
            preferences.edit().putBoolean("turn_with_camera", enabled).apply();
            if (showingTerrain) terrain.setGameYaw(cameraHeading());
            map.invalidate();
        });
        Switch cutaway = new Switch(getContext());
        cutaway.setText("Clear foreground when zoomed");
        cutaway.setTextColor(Color.WHITE);
        cutaway.setTextSize(16);
        cutaway.setPadding(0, dp(8), 0, dp(16));
        cutaway.setChecked(clearForeground);
        settings.addView(cutaway, 4);
        cutaway.setOnCheckedChangeListener((button, enabled) -> {
            clearForeground = enabled;
            preferences.edit().putBoolean("clear_foreground", enabled).apply();
            if (terrain != null) terrain.setClearForeground(enabled);
        });

        TextView markerSize = new TextView(getContext());
        markerSize.setText(playerMarkerSizeText());
        markerSize.setTextColor(Color.WHITE);
        markerSize.setTextSize(16);
        markerSize.setPadding(dp(8), dp(12), dp(8), dp(12));
        markerSize.setOnClickListener(view -> showPlayerMarkerSize(markerSize));
        settings.addView(markerSize, 5);
    }

    private String playerMarkerSizeText() {
        return "Player icon size  " + playerMarkerSize + "×";
    }

    private void showPlayerMarkerSize(TextView label) {
        AlertDialog dialog = new AlertDialog.Builder(getContext())
                .setTitle("Player icon size")
                .setSingleChoiceItems(new String[]{"1×", "2×", "3×"}, playerMarkerSize - 1, (window, index) -> {
                    playerMarkerSize = index + 1;
                    preferences.edit().putInt("player_marker_size", playerMarkerSize).apply();
                    label.setText(playerMarkerSizeText());
                    map.invalidate();
                    window.dismiss();
                })
                .setNegativeButton("Cancel", null)
                .create();
        PopupTheme.show(dialog);
    }

    private boolean showHudPart(int part) {
        return (hudParts & (1 << part)) != 0;
    }

    public void showHudSettings() {
        boolean[] selected = new boolean[HUD_OPTIONS.length];
        for (int i = 0; i < selected.length; i++) selected[i] = showHudPart(i);
        AlertDialog dialog = new AlertDialog.Builder(getContext())
                .setTitle("HUD")
                .setMultiChoiceItems(HUD_OPTIONS, selected, (window, index, value) -> {
                    int flag = 1 << index;
                    hudParts = value ? hudParts | flag : hudParts & ~flag;
                    preferences.edit().putInt("hud_parts", hudParts).apply();
                    updateMapControls();
                    updateWorldPlayer();
                    updateSummary();
                    map.invalidate();
                })
                .setNeutralButton("Marker style", (window, button) -> showPlayerMarkerSettings())
                .setPositiveButton("Done", null)
                .create();
        PopupTheme.show(dialog);
    }

    private void showPlayerMarkerSettings() {
        AlertDialog dialog = new AlertDialog.Builder(getContext())
                .setTitle("Player marker style")
                .setSingleChoiceItems(new String[]{"Dot", "Jak"}, dotPlayerMarker ? 0 : 1, (window, index) -> {
                    dotPlayerMarker = index == 0;
                    preferences.edit().putBoolean("player_marker_dot", dotPlayerMarker).apply();
                    map.invalidate();
                    window.dismiss();
                })
                .setNegativeButton("Cancel", null)
                .create();
        PopupTheme.show(dialog);
    }

    public void showMapItems() {
        if (!(getContext() instanceof Activity)) return;
        boolean[] selected = new boolean[FILTERS.length];
        for (int i = 0; i < selected.length; i++) selected[i] = (filters & (1 << i)) != 0;
        AlertDialog dialog = new AlertDialog.Builder(getContext())
                .setTitle("Map items")
                .setMultiChoiceItems(FILTERS, selected, (window, index, value) -> {
                    int flag = 1 << index;
                    filters = value ? filters | flag : filters & ~flag;
                    preferences.edit().putInt("categories", filters & 7)
                            .putInt("actor_categories", filters & 24)
                            .putInt("eco_categories", filters & ECO_FILTERS)
                            .putInt("location_categories", filters & LOCATION_FILTERS)
                            .putBoolean("reward_events", (filters & REWARD_EVENTS) != 0)
                            .putBoolean("show_collected", (filters & SHOW_COLLECTED) != 0).apply();
                    map.invalidate();
                    world.invalidate();
                })
                .setPositiveButton("Done", null)
                .create();
        PopupTheme.show(dialog);
    }

    /* [04] Collection summary and map markers */
    private void updateSummary() {
        if (shown == null) return;
        if (isWorldShown() && !world.showsLiveDetail(shown.scene.id)) {
            counts.setVisibility(GONE);
            regionName.setVisibility(GONE);
            return;
        }
        Scene scene = shown.scene;
        Region region = scene.region;
        StringBuilder summary = new StringBuilder();
        if (!scene.collectibleFree) {
            int orbs = shown.frame.orbCount(scene.regionIndex);
            int flyBits = shown.frame.flies(region.flyTask);
            int cells = 0;
            boolean known = true;
            for (int task : scene.cellTasks) {
                int cell = shown.frame.cell(task);
                if (cell < 0) known = false;
                else cells += cell;
            }
            if (showHudPart(0)) {
                if (scene.wholeRegion) {
                    line(summary, FILTERS[0], region.orbs, orbs);
                } else {
                    int collected = orbs == region.orbs ? scene.orbTotal : localOrbs(scene);
                    line(summary, FILTERS[0], scene.orbTotal, collected);
                }
            }
            if (showHudPart(1)) line(summary, FILTERS[1], scene.cellTasks.length, known ? cells : -1);
            if (showHudPart(2)) line(summary, FILTERS[2], Integer.bitCount(scene.flyMask),
                    flyBits >= 0 ? Integer.bitCount(flyBits & scene.flyMask) : -1);
        }
        String value = summary.toString();
        if (!value.equals(previousSummary)) {
            counts.setText(value);
            previousSummary = value;
        }
        counts.setVisibility(value.isEmpty() ? GONE : VISIBLE);
        regionName.setVisibility(showHudPart(HUD_MAP_NAME) ? VISIBLE : GONE);
        if (!previousTitle.equals(region.name)) {
            regionName.setText(region.name);
            previousTitle = region.name;
        }
    }

    private int localOrbs(Scene scene) {
        if (shown.claimed == null) return -1;
        int collected = 0;
        for (Point point : scene.orbSources) {
            int amount = shown.claimed.collected(point.id, point.kind, point.count, point.bit);
            if (amount < 0) return -1;
            collected += amount;
        }
        return collected;
    }

    private static void line(StringBuilder text, String label, int total, int collected) {
        if (total == 0) return;
        if (text.length() > 0) text.append('\n');
        if (collected < 0 || collected > total) text.append(label).append(" remaining unavailable");
        else if (collected == total) text.append("All ").append(label.toLowerCase(java.util.Locale.ROOT)).append(" collected");
        else text.append(label).append(" remaining: ").append(total - collected);
    }

    private int status(Point point) {
        switch (point.kind) {
            case "eco":
                return shown.inactiveEco.contains(point.id) ? 1 : 0;
            case "eco-vent":
                return 0;
            case "door":
                return point.persistentOpen && shown.claimed != null && shown.claimed.actorComplete(point.id) ? 1 : 0;
            case "orb":
            case "orb_crate":
            case "orb-cache-top":
                int amount = shown.claimed == null ? -1
                        : shown.claimed.collected(point.id, point.kind, point.count, point.bit);
                return amount < 0 ? -1 : amount == point.count ? 1 : 0;
            case "cell":
                return shown.frame.cell(point.task);
            case "reward":
                int remaining = remainingRewards(point);
                return remaining < 0 ? -1 : remaining == 0 ? 1 : 0;
            case "fly":
                int flies = shown.frame.flies(point.task);
                return flies < 0 ? -1 : (flies >> point.bit) & 1;
            default:
                return -1;
        }
    }

    private int remainingRewards(Point point) {
        int remaining = 0;
        for (int task : point.rewardTasks) {
            int state = shown.frame.cell(task);
            if (state < 0) return -1;
            remaining += 1 - state;
        }
        return remaining;
    }

    private boolean enabled(Point point) {
        return (filters & (1 << point.category)) != 0
                && (point.rewardTasks == null || (filters & REWARD_EVENTS) != 0);
    }

    private String manualKey(Point point) {
        return "manual_" + shown.scene.id + "_" + point.id;
    }

    private boolean collected(Point point, int status) {
        return status == 1 || status < 0 && preferences.getBoolean(manualKey(point), false);
    }

    private boolean showCollected() {
        return (filters & SHOW_COLLECTED) != 0;
    }

    private boolean markerVisible(Point point, int status) {
        return point.category >= FIRST_ECO ? status == 0 : showCollected() || !collected(point, status);
    }

    private void showPoint(Point point) {
        if (!(getContext() instanceof Activity) || shown == null) return;
        String key = manualKey(point);
        int status = status(point);
        boolean manual = preferences.getBoolean(key, false);
        PrecursorState.Actor reward = point.rewardTasks == null ? null : shown.rewardPositions.get(point.task);
        int height = Math.round((reward == null ? point.y : reward.y) - shown.frame.y);
        String heightLabel = height == 0 ? "At Jak's elevation"
                : Math.abs(height) + " m " + (height > 0 ? "above" : "below") + " Jak";
        String label = point.label.isEmpty() ? point.fallbackLabel() : point.label;
        String details = heightLabel;
        if (point.rewardTasks != null) {
            details = point.event + " reward\n" + details;
            if (point.orbCost > 0) details += "\n" + point.orbCost + " Precursor Orbs per Power Cell";
            int remaining = remainingRewards(point);
            if (remaining >= 0) details += "\n" + remaining + " of " + point.rewardTasks.length + " Power Cells remaining";
            else details += manual ? "\nMarked collected" : "\nCollection status unavailable";
        } else if (point.category < FIRST_ECO) {
            details += "\n" + (status == 1 ? "Collected"
                    : status == 0 ? "Uncollected" : manual ? "Marked collected" : "Collection status unavailable");
        }
        AlertDialog.Builder dialog = new AlertDialog.Builder(getContext())
                .setTitle(label).setMessage(details).setNegativeButton("Close", null);
        if (status < 0) {
            dialog.setPositiveButton(manual ? "Unmark" : "Mark collected", (window, selected) -> {
                preferences.edit().putBoolean(key, !manual).apply();
                map.invalidate();
            });
        }
        PopupTheme.show(dialog.create());
    }

    private final class MapCanvas extends View {
        private final GestureDetector touch;
        private final ScaleGestureDetector scale;
        private float pixels, left, top, pinchX, pinchY;
        private float worldPinchStart;
        private boolean worldPinch;
        private final float[] projected = new float[2];
        private final RectF iconBounds = new RectF();
        private final android.graphics.Matrix mapRotation = new android.graphics.Matrix();

        MapCanvas(Context context) {
            super(context);
            setContentDescription("Precursor Legacy map");
            scale = new ScaleGestureDetector(context, new ScaleGestureDetector.SimpleOnScaleGestureListener() {
                @Override public boolean onScaleBegin(ScaleGestureDetector detector) {
                    pinchX = detector.getFocusX();
                    pinchY = detector.getFocusY();
                    return shown != null && getWidth() > 0 && getHeight() > 0;
                }

                @Override public boolean onScale(ScaleGestureDetector detector) {
                    Update current = shown;
                    if (current == null) return false;
                    Scene scene = current.scene;
                    float nextZoom = Math.max(MIN_TOP_DOWN_ZOOM, Math.min(PrecursorTerrainView.MAX_ZOOM, zoom * detector.getScaleFactor()));
                    if (zoomAnchor == null) {
                        zoomAnchor = zoom > 1
                                ? new PointF(scene.px(current.frame.x), scene.pz(current.frame.z))
                                : new PointF(scene.width * .5f, scene.height * .5f);
                    }
                    float ratio = mapScale(scene, nextZoom) / mapScale(scene, zoom);
                    float centerX = getWidth() * .5f, centerY = getHeight() * .5f;
                    float focusX = detector.getFocusX(), focusY = detector.getFocusY();
                    dragX = focusX - centerX + (centerX + dragX - pinchX) * ratio;
                    dragY = focusY - centerY + (centerY + dragY - pinchY) * ratio;
                    pinchX = focusX;
                    pinchY = focusY;
                    zoom = nextZoom;
                    invalidate();
                    return true;
                }
            });
            touch = new GestureDetector(context, new GestureDetector.SimpleOnGestureListener() {
                @Override public boolean onDown(MotionEvent event) {
                    return true;
                }

                @Override public boolean onScroll(MotionEvent first, MotionEvent last, float x, float y) {
                    if (!showingTerrain && !scale.isInProgress() && zoom > 1) {
                        dragX -= x;
                        dragY -= y;
                        invalidate();
                    }
                    return true;
                }

                @Override public boolean onDoubleTap(MotionEvent event) {
                    if (showingTerrain) {
                        terrain.resetCamera();
                    } else {
                        zoom = 1;
                        dragX = dragY = 0;
                        zoomAnchor = null;
                    }
                    saveZoom();
                    invalidate();
                    return true;
                }

                @Override public void onLongPress(MotionEvent event) {
                    Point nearest = hit(event.getX(), event.getY());
                    if (nearest != null) showPoint(nearest);
                }
            });
        }

        @Override protected void onDetachedFromWindow() {
            touchingMap = false;
            super.onDetachedFromWindow();
        }

        private Point hit(float x, float y) {
            if (shown == null || (!showingTerrain && pixels <= 0)) return null;
            if (isWorldShown() && !world.showsLiveDetail(shown.scene.id)) return null;
            float closest = dp(20) * dp(20);
            Point nearest = null;
            for (int i = shown.scene.points.size() - 1; i >= 0; i--) {
                Point point = shown.scene.points.get(i);
                if (!enabled(point)) continue;
                if (!pointPosition(shown, point)) continue;
                float dx = x - projected[0], dy = y - projected[1];
                if (point.category == VENT_CATEGORY && point.tint != BLUE_ECO && point.tint != GREEN_ECO) {
                    Bitmap sprite = ventSprite(point);
                    if (sprite == null) continue;
                    ventBounds(sprite, projected[0], projected[1], dp(10));
                    if (!iconBounds.contains(x, y)) continue;
                    dx = x - iconBounds.centerX();
                    dy = (y - iconBounds.centerY()) * .8f;
                }
                float distance = dx * dx + dy * dy;
                if (distance < closest && markerVisible(point, status(point))) {
                    closest = distance;
                    nearest = point;
                }
            }
            return nearest;
        }

        @Override public boolean onTouchEvent(MotionEvent event) {
            int action = event.getActionMasked();
            switch (action) {
                case MotionEvent.ACTION_DOWN:
                    touchingMap = true;
                    worldPinch = false;
                    worldPinchStart = 0;
                    break;
                case MotionEvent.ACTION_POINTER_DOWN:
                    worldPinchStart = event.getPointerCount() == 2 ? fingerSpan(event) : 0;
                    worldPinch = false;
                    break;
                case MotionEvent.ACTION_POINTER_UP:
                    worldPinch = worldPinchStart > 0 && event.getPointerCount() == 2
                            && fingerSpan(event) < worldPinchStart * .75f;
                    break;
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    touchingMap = false;
                    if (shown != null) {
                        followPosition = shown.frame;
                        followPositionAt = System.nanoTime();
                    }
                    break;
            }
            if (showingTerrain && terrain != null) terrain.gesture(event);
            else scale.onTouchEvent(event);
            touch.onTouchEvent(event);
            if (action == MotionEvent.ACTION_UP && worldPinch && worldReady && atOverviewZoom()) {
                world.resetCamera();
                showWorldMap();
            } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                saveZoom();
            }
            return true;
        }

        private float fingerSpan(MotionEvent event) {
            return (float) Math.hypot(event.getX(1) - event.getX(0), event.getY(1) - event.getY(0));
        }

        private boolean atOverviewZoom() {
            if (showingTerrain) return terrain.zoom() <= PrecursorTerrainView.MIN_ZOOM + .01f;
            return zoom <= MIN_TOP_DOWN_ZOOM + .01f;
        }

        private boolean position(Scene scene, float x, float y, float z) {
            if (isWorldShown()) return world.project(scene.id, x, z, projected);
            if (showingTerrain) {
                PrecursorTerrainView.Projection projection = terrain.projection();
                return projection != null && projection.point(x, y + 1, z, projected);
            }
            projected[0] = left + scene.px(x) * pixels;
            projected[1] = top + scene.pz(z) * pixels;
            mapRotation.mapPoints(projected);
            return true;
        }

        private boolean pointPosition(Update update, Point point) {
            PrecursorState.Actor reward = point.rewardTasks == null ? null : update.rewardPositions.get(point.task);
            return reward == null ? position(update.scene, point.x, point.y, point.z)
                    : position(update.scene, reward.x, reward.y, reward.z);
        }

        private float pickupRadius(Point point, float activeZoom) {
            if (point.category >= VENT_CATEGORY) return dp(10);
            float baseRadius = dp(point.category == 1 ? 9 : point.category == 0 || point.category >= FIRST_ECO ? 5 : 6);
            return baseRadius * Math.max(1, Math.min(2.4f, (float) Math.sqrt(activeZoom)));
        }

        private void pickup(Canvas canvas, Point point, float x, float y, float radius, boolean collected, int status) {
            if (point.category >= VENT_CATEGORY) {
                drawLocation(canvas, point, x, y, radius);
                return;
            }
            if ("orb_crate".equals(point.kind) && shown.claimed != null) {
                ActorArt crate = shown.scene.actorArt.get(point.id);
                if (crate != null && crate.steelCrate && shown.claimed.crateIntact(point.id)
                        && !shown.brokenCrates.contains(point.id)) return;
            }
            Bitmap sprite = sprites != null && point.category < sprites.length ? sprites[point.category] : null;
            if (point.category == 1) {
                paint.setColor(collected ? 0x88020711 : 0xd9020711);
                canvas.drawCircle(x, y, radius + dp(1), paint);
            }
            if (sprite != null) {
                float ratio = sprite.getWidth() / (float) sprite.getHeight();
                float height = radius / Math.max(1, ratio);
                iconBounds.set(x - height * ratio, y - height, x + height * ratio, y + height);
                paint.setColor(Color.WHITE);
                if (collected) paint.setAlpha(100);
                canvas.drawBitmap(sprite, null, iconBounds, paint);
                paint.setAlpha(255);
            } else {
                paint.setColor(collected ? 0x88020711 : 0xee020711);
                canvas.drawCircle(x, y, radius + dp(1.4f), paint);
                paint.setColor(COLORS[point.tint]);
                if (collected) paint.setAlpha(100);
                if (status < 0 && !collected) {
                    paint.setStyle(Paint.Style.STROKE);
                    paint.setStrokeWidth(dp(1.2f));
                }
                canvas.drawCircle(x, y, radius, paint);
                paint.setStyle(Paint.Style.FILL);
            }
        }

        private void drawRewardLabel(Canvas canvas, Point point, float x, float y, boolean collected) {
            paint.setTextAlign(Paint.Align.CENTER);
            paint.setTextSize(dp(10));
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(dp(2.5f));
            paint.setColor(0xff020711);
            canvas.drawText(point.event, x, y, paint);
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(collected ? 0xffadb4bd : 0xffe1f7ff);
            canvas.drawText(point.event, x, y, paint);
            paint.setTextAlign(Paint.Align.LEFT);
        }

        private Bitmap ventSprite(Point point) {
            return ventSprites == null ? null : ventSprites[point.tint - FIRST_ECO];
        }

        private void ventBounds(Bitmap sprite, float x, float y, float radius) {
            float ratio = sprite.getWidth() / (float) sprite.getHeight();
            float height = Math.min(radius * 4.62f, radius * 4.08f / ratio);
            float halfWidth = height * ratio * .5f;
            float bottom = y + radius * .54f;
            iconBounds.set(x - halfWidth, bottom - height, x + halfWidth, bottom);
        }

        private void drawLocation(Canvas canvas, Point point, float x, float y, float radius) {
            if (point.category == VENT_CATEGORY && (point.tint == BLUE_ECO || point.tint == GREEN_ECO)) {
                drawBlueVent(canvas, point, x, y, radius);
                return;
            }
            if (point.category == VENT_CATEGORY) {
                Bitmap sprite = ventSprite(point);
                if (sprite != null) {
                    float zoom = activeZoom();
                    ventBounds(sprite, x, y, radius * Math.max(1, Math.min(2.4f, (float) Math.sqrt(zoom))));
                    paint.setColor(Color.WHITE);
                    paint.setColorFilter(ECO_TINTS[point.tint - FIRST_ECO]);
                    canvas.drawBitmap(sprite, null, iconBounds, paint);
                    paint.setColorFilter(null);
                }
                return;
            }
            paint.setColor(0xef020711);
            canvas.drawCircle(x, y, radius + dp(1.5f), paint);
            paint.setColor(COLORS[point.tint]);
            paint.setStrokeWidth(dp(1.4f));
            paint.setStyle(Paint.Style.STROKE);
            canvas.drawCircle(x, y, radius + dp(1.5f), paint);
            paint.setStyle(Paint.Style.FILL);
            if (point.artwork != null) {
                float ratio = point.artwork.getWidth() / (float) point.artwork.getHeight();
                float height = radius / Math.max(1, ratio);
                iconBounds.set(x - height * ratio, y - height, x + height * ratio, y + height);
                paint.setColor(Color.WHITE);
                canvas.drawBitmap(point.artwork, null, iconBounds, paint);
            }
        }

        private boolean blueVentOpen(Point vent, Update update) {
            Boolean live = update.blueVentStates.get(vent.id);
            if (live != null) return live;
            if (vent.blueVentValve) return update.frame.cell(BLUE_VENT_VALVE_TASK) == 1;
            if (vent.blueVentBlocker != 0)
                return update.claimed != null && update.claimed.actorComplete(vent.blueVentBlocker);
            return !vent.blueVentBlocked;
        }

        private void drawBlueVent(Canvas canvas, Point point, float x, float y, float radius) {
            Update update = shown;
            if (update == null || update.frame.particleTicks < 0 || !blueVentOpen(point, update)) return;
            boolean green = point.tint == GREEN_ECO;
            Bitmap[] art = green ? update.scene.greenVentArt : update.scene.blueVentArt;
            if (art == null) return;
            PorterDuffColorFilter glow = green ? GREEN_VENT_GLOW : BLUE_VENT_GLOW;
            PorterDuffColorFilter spark = green ? GREEN_VENT_SPARK : BLUE_VENT_SPARK;
            PrecursorTerrainView.Projection projection = showingTerrain ? terrain.projection() : null;
            float zoom = activeZoom();
            radius *= .8f * Math.max(1, Math.min(2.4f, (float) Math.sqrt(zoom)));
            float nativeRise = radius * 1.9f;
            if (projection != null && projection.point(point.x, point.y, point.z, projected)) {
                x = projected[0];
                y = projected[1];
                // The native one-second rising particles reach about 2.5 meters.
                if (projection.point(point.x, point.y + (green ? 3 : 2.5f), point.z, projected))
                    nativeRise = Math.max(dp(5), y - projected[1]);
                double heading = Math.toRadians(projection.heading);
                float rightX = (float) Math.cos(heading) * 1.25f;
                float rightZ = (float) -Math.sin(heading) * 1.25f;
                if (projection.point(point.x + rightX, point.y, point.z + rightZ, projected))
                    radius = Math.max(dp(3), Math.abs(projected[0] - x));
            }
            int ticks = update.frame.particleTicks;
            int life = green ? 600 : 300;
            int phase = (ticks % life + point.id % life) % life;
            float rise = nativeRise * 2;
            paint.setXfermode(VENT_ADDITIVE);
            paint.setColorFilter(glow);
            paint.setAlpha(230);
            iconBounds.set(x - radius, y - radius * .5f, x + radius, y + radius * .5f);
            canvas.drawBitmap(art[0], null, iconBounds, paint);
            for (int i = 0; i < 8; i++) {
                float age = (phase + i * (life / 8)) % life / (float) life;
                float centerX = x + (float) Math.sin(2.2f * i + age * 4) * radius * (.18f + age * .2f);
                float centerY = y - rise * (.05f + age * .95f);
                float size = radius * (.52f + age * .42f);
                paint.setColorFilter(glow);
                paint.setAlpha(Math.round(215 * (1 - .65f * age)));
                iconBounds.set(centerX - size, centerY - size, centerX + size, centerY + size);
                canvas.drawBitmap(art[1], null, iconBounds, paint);
                paint.setColorFilter(spark);
                paint.setAlpha(Math.round(240 * (1 - age)));
                size *= .66f;
                iconBounds.set(centerX - size, centerY - size, centerX + size, centerY + size);
                canvas.drawBitmap(art[0], null, iconBounds, paint);
            }
            for (int i = 2; i < art.length; i++) {
                int bolt = i - 2;
                int elapsed = (phase + bolt * 31) % 91;
                float age = elapsed / 91f;
                float centerX = x + (bolt - 1) * radius * .24f;
                float centerY = y - rise * (.18f + bolt * .23f + age * .1f);
                float width = Math.max(radius * 1.05f, nativeRise * .28f) * (1 - age * .3f);
                float angle = 54 + ((ticks / 91 + bolt * 2) % 5) * 18;
                int saved = canvas.save();
                canvas.rotate(angle, centerX, centerY);
                paint.setAlpha(Math.round(255 * (1 - age * .8f)));
                iconBounds.set(centerX - width, centerY - width * .25f, centerX + width, centerY + width * .25f);
                canvas.drawBitmap(art[i], null, iconBounds, paint);
                canvas.restoreToCount(saved);
            }
            paint.setXfermode(null);
            paint.setColorFilter(null);
            paint.setAlpha(255);
        }

        private void drawGeysers(Canvas canvas, Update view) {
            Bitmap sprite = view.scene.geyserSprite;
            int ticks = view.frame.particleTicks;
            if (sprite == null || ticks < 0) return;
            PrecursorTerrainView.Projection projection = showingTerrain ? terrain.projection() : null;
            double heading = projection == null ? 0 : Math.toRadians(projection.heading);
            float rightX = (float) Math.cos(heading) * 4;
            float rightZ = (float) -Math.sin(heading) * 4;
            for (Geyser geyser : GEYSERS) {
                int phase = geyser.phase(ticks);
                if (phase >= GEYSER_BURST + GEYSER_LIFETIME) continue;
                float intensity = Math.min(1, phase / 150f);
                if (phase > GEYSER_BURST) intensity *= (GEYSER_BURST + GEYSER_LIFETIME - phase) / (float) GEYSER_LIFETIME;
                if (projection == null) {
                    if (!position(view.scene, geyser.x, geyser.y, geyser.z)) continue;
                    float x = projected[0], y = projected[1];
                    float radius = Math.max(dp(3), pixels * view.scene.scaleX * 4);
                    iconBounds.set(x - radius, y - radius, x + radius, y + radius);
                } else {
                    if (!projection.point(geyser.x, geyser.y, geyser.z, projected)) continue;
                    float x = projected[0], bottom = projected[1];
                    if (!projection.point(geyser.x, geyser.y + 16, geyser.z, projected)) continue;
                    float top = projected[1];
                    if (bottom <= top || !projection.point(geyser.x + rightX, geyser.y, geyser.z + rightZ, projected))
                        continue;
                    float halfWidth = Math.max(dp(2), Math.abs(projected[0] - x));
                    iconBounds.set(x - halfWidth, top, x + halfWidth, bottom);
                }
                paint.setAlpha(Math.round(224 * intensity));
                canvas.drawBitmap(sprite, null, iconBounds, paint);
            }
            paint.setAlpha(255);
        }

        private void drawWaterfalls(Canvas canvas, Update view) {
            int ticks = view.frame.particleTicks;
            if (ticks < 0) return;
            for (Waterfall fall : view.scene.waterfalls) {
                if (!position(view.scene, fall.top[0], fall.top[1], fall.top[2])) continue;
                float startX = projected[0], startY = projected[1];
                if (!position(view.scene, fall.bottom[0], fall.bottom[1], fall.bottom[2])) continue;
                float endX = projected[0], endY = projected[1];
                float dx = endX - startX, dy = endY - startY;
                float length = (float) Math.hypot(dx, dy);
                if (length < 1) continue;
                float half = Math.max(dp(2), length * fall.width / (2 * (fall.top[1] - fall.bottom[1])));
                int saved = canvas.save();
                canvas.translate(startX, startY);
                canvas.rotate((float) Math.toDegrees(Math.atan2(-dx, dy)));
                for (int i = 0; i < 14; i++) {
                    float phase = (ticks % 495 + i * 35) % 495 / 495f;
                    float y = length * phase;
                    float width = half * (.68f + phase * .42f);
                    float spread = (i % 3 - 1) * width * .22f;
                    float height = length * .16f;
                    iconBounds.set(spread - width, y - height, spread + width, y + height);
                    paint.setAlpha(Math.round(128 * (1 - phase * .46f)));
                    canvas.drawBitmap(fall.stream, null, iconBounds, paint);
                }
                canvas.restoreToCount(saved);
                for (int i = 0; i < 3; i++) {
                    float phase = (ticks % 1050 + i * 350) % 1050 / 1050f;
                    float size = half * (1.05f + phase);
                    float centerY = endY - phase * half * .65f;
                    iconBounds.set(endX - size, centerY - size, endX + size, centerY + size);
                    paint.setAlpha(Math.round(90 * (1 - phase)));
                    canvas.drawBitmap(fall.mist, null, iconBounds, paint);
                }
            }
            paint.setAlpha(255);
        }

        private void drawWarpGate(Canvas canvas, Update view) {
            WarpGate gate = view.scene.warpGate;
            if (gate == null) return;
            boolean open = gate.open(view.claimed);
            Bitmap button = open ? gate.switchOpen : gate.switchClosed;
            if (placeWarpSprite(view.scene, gate.switchPosition, 1.5f,
                    (float) button.getWidth() / button.getHeight())) drawWarpSprite(canvas, button);
            if (!placeWarpSprite(view.scene, gate.center, gate.height * 2, gate.ringAspect)) return;
            float x = iconBounds.centerX(), y = iconBounds.centerY();
            float radiusX = iconBounds.width() * .41f, radiusY = iconBounds.height() * .41f;
            gate.placeFrame(iconBounds);
            if (!drawWarpSprite(canvas, gate.frame) || !open) return;
            float size = Math.min(radiusX, radiusY) * .19f;
            int ticks = Math.max(0, view.frame.particleTicks);
            float rotation = ticks % 450 / 450f * (float) (Math.PI * 2);
            paint.setXfermode(VENT_ADDITIVE);
            paint.setColorFilter(BLUE_VENT_GLOW);
            paint.setAlpha(235);
            iconBounds.set(x - radiusX, y - radiusY, x + radiusX, y + radiusY);
            canvas.drawBitmap(gate.glow, null, iconBounds, paint);
            paint.setColorFilter(BLUE_VENT_SPARK);
            float coreSize = size * 2.5f;
            iconBounds.set(x - coreSize, y - coreSize, x + coreSize, y + coreSize);
            canvas.drawBitmap(gate.spark, null, iconBounds, paint);
            paint.setColorFilter(BLUE_VENT_GLOW);
            for (int i = 0; i < 12; i++) {
                double angle = rotation + i * (Math.PI / 6);
                float dotX = x + radiusX * (float) Math.cos(angle);
                float dotY = y + radiusY * (float) Math.sin(angle);
                iconBounds.set(dotX - size, dotY - size, dotX + size, dotY + size);
                canvas.drawBitmap(gate.spark, null, iconBounds, paint);
            }
            paint.setXfermode(null);
            paint.setColorFilter(null);
            paint.setAlpha(255);
        }

        private boolean placeWarpSprite(Scene scene, float[] center, float height, float aspect) {
            PrecursorTerrainView.Projection projection = showingTerrain ? terrain.projection() : null;
            if (projection != null) {
                if (!projection.point(center[0], center[1], center[2], projected)) return false;
            } else if (!position(scene, center[0], center[1], center[2])) return false;
            float x = projected[0], y = projected[1];
            float halfHeight = pixels * scene.scaleZ * height * .5f;
            if (projection != null) {
                double heading = Math.toRadians(projection.heading);
                float rightX = (float) Math.cos(heading) * height * .5f;
                float rightZ = (float) -Math.sin(heading) * height * .5f;
                if (!projection.point(center[0] + rightX, center[1], center[2] + rightZ, projected)) return false;
                halfHeight = Math.abs(projected[0] - x);
            }
            float halfWidth = halfHeight * aspect;
            iconBounds.set(x - halfWidth, y - halfHeight, x + halfWidth, y + halfHeight);
            return true;
        }

        private boolean drawWarpSprite(Canvas canvas, Bitmap sprite) {
            if (iconBounds.right < 0 || iconBounds.bottom < 0 || iconBounds.left > getWidth()
                    || iconBounds.top > getHeight()) return false;
            paint.setColor(Color.WHITE);
            canvas.drawBitmap(sprite, null, iconBounds, paint);
            return true;
        }

        private void drawActors(Canvas canvas, Update frame) {
            if (frame.claimed != null) {
                for (PrecursorState.Actor crate : frame.scene.crates) {
                    if (frame.claimed.crateIntact(crate.id) && !frame.brokenCrates.contains(crate.id))
                        drawActor(canvas, frame, crate);
                }
            }
            for (PrecursorState.Actor actor : frame.actors) drawActor(canvas, frame, actor);
        }

        private void drawActor(Canvas canvas, Update frame, PrecursorState.Actor actor) {
            ActorArt art = frame.scene.actorArt.get(actor.id);
            if (art == null || (art.hideWhenComplete && frame.claimed != null && frame.claimed.actorComplete(actor.id))
                    || (art.practiceDummy && showingTerrain && terrain.projection() != null)
                    || (!art.scenery && (filters & (art.enemy ? 16 : 8)) == 0)
                    || !position(frame.scene, actor.x, actor.y, actor.z)) return;
            float x = projected[0], y = projected[1];
            if (x < 0 || y < 0 || x > getWidth() || y > getHeight()) return;
            float radius = dp(art.boss ? 14 : 8), ratio = art.image.getWidth() / (float) art.image.getHeight();
            if (art.scenery) {
                PrecursorTerrainView.Projection projection = showingTerrain ? terrain.projection() : null;
                float height = art.height * pixels * frame.scene.scaleZ;
                if (projection != null && projection.point(actor.x, actor.y, actor.z, projected)) {
                    x = projected[0];
                    y = projected[1];
                    if (projection.point(actor.x, actor.y + art.height, actor.z, projected))
                        height = Math.max(dp(6), y - projected[1]);
                }
                if (art.steelCrate) height = Math.max(dp(8), height);
                float halfWidth = height * ratio * .5f;
                iconBounds.set(x - halfWidth, y - height, x + halfWidth, y);
                paint.setColor(Color.WHITE);
                paint.setColorFilter(lightFilter(frame.frame.light));
                canvas.drawBitmap(art.image, null, iconBounds, paint);
                paint.setColorFilter(null);
                return;
            }
            if (!art.enemy) {
                float activeZoom = activeZoom();
                float height = dp(20) * Math.max(1, Math.min(1.8f, (float) Math.sqrt(activeZoom)));
                if (art.steelCrate) height = Math.max(dp(8), height);
                float halfWidth = height * ratio * .5f;
                iconBounds.set(x - halfWidth, y - height, x + halfWidth, y);
                paint.setColor(Color.WHITE);
                canvas.drawBitmap(art.image, null, iconBounds, paint);
                return;
            }
            paint.setColor(0xe8020711);
            canvas.drawCircle(x, y, radius + dp(1), paint);
            paint.setColor(0xffe78978);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(dp(1));
            canvas.drawCircle(x, y, radius + dp(1), paint);
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(Color.WHITE);
            iconBounds.set(x - radius*ratio, y-radius, x + radius*ratio, y+radius);
            canvas.drawBitmap(art.image, null, iconBounds, paint);
        }

        private final Rect animationCell = new Rect();
        private int lastLight = -1;
        private LightingColorFilter currentLight;

        private LightingColorFilter lightFilter(int rgb) {
            if (rgb != lastLight) {
                lastLight = rgb;
                currentLight = rgb == 0xffffff ? null : new LightingColorFilter(0xff000000 | rgb, 0);
            }
            return currentLight;
        }

        private float mapScale(Scene scene, float level) {
            float overview = Math.min(getWidth() / (float) scene.width, getHeight() / (float) scene.height);
            if (level >= 1) return level * overview;
            // Fit the diagonal inside the viewport's short side for a full-map view at any angle.
            float full = Math.min(getWidth(), getHeight()) / (float) Math.hypot(scene.width, scene.height);
            float towardFull = (1 - level) / (1 - MIN_TOP_DOWN_ZOOM);
            return overview + (full - overview) * towardFull;
        }

        @Override protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            Update view = shown;
            if (view == null) return;
            Scene scene = view.scene;
            if (getWidth() <= 0 || getHeight() <= 0) return;
            float heading = cameraHeading();
            if (!Float.isFinite(heading)) heading = 0;
            float centerX = getWidth() * .5f + dragX, centerY = getHeight() * .5f + dragY;
            pixels = mapScale(scene, zoom);
            float anchorX = zoom > 1 ? scene.px(view.frame.x) : scene.width * .5f;
            float anchorY = zoom > 1 ? scene.pz(view.frame.z) : scene.height * .5f;
            if (zoomAnchor != null) {
                anchorX = zoomAnchor.x;
                anchorY = zoomAnchor.y;
            }
            left = centerX - anchorX * pixels;
            top = centerY - anchorY * pixels;
            mapRotation.setRotate(heading, centerX, centerY);
            if (!showingTerrain || terrain.projection() == null) {
                bitmapBounds.set(left, top, left + scene.width * pixels, top + scene.height * pixels);
                paint.setColor(Color.WHITE);
                int saved = canvas.save();
                paint.setColorFilter(lightFilter(view.frame.light));
                if (scene.oceanColor != 0) {
                    paint.setColor(scene.oceanColor);
                    canvas.drawRect(0, 0, getWidth(), getHeight(), paint);
                    paint.setColor(Color.WHITE);
                }
                canvas.rotate(heading, centerX, centerY);
                canvas.drawBitmap(view.bitmap, null, bitmapBounds, paint);
                for (PrecursorTransition route : scene.transitionRoutes) {
                    if (route.art == null || !route.near(view.frame.x, view.frame.y, view.frame.z)) continue;
                    Rect placement = route.placement;
                    bitmapBounds.set(left + placement.left * pixels, top + placement.top * pixels,
                            left + placement.right * pixels, top + placement.bottom * pixels);
                    canvas.drawBitmap(route.art, null, bitmapBounds, paint);
                }
                if (scene.transitionArt != null) {
                    Rect placement = scene.transitionOverlay;
                    bitmapBounds.set(left + placement.left * pixels, top + placement.top * pixels,
                            left + placement.right * pixels, top + placement.bottom * pixels);
                    canvas.drawBitmap(scene.transitionArt, null, bitmapBounds, paint);
                }
                paint.setColorFilter(null);
                canvas.restoreToCount(saved);
            }
            drawLiveOverlays(canvas, view, heading);
        }

        void drawWorldOverlays(Canvas canvas) {
            Update view = shown;
            if (view == null || !world.showsLiveDetail(view.scene.id)) return;
            pixels = world.pixelsPerUnit() / view.scene.scaleX;
            drawLiveOverlays(canvas, view, 0);
        }

        private float activeZoom() {
            if (isWorldShown()) return world.markerZoom();
            return showingTerrain ? terrain.zoom() : zoom;
        }

        private void drawLiveOverlays(Canvas canvas, Update view, float heading) {
            Scene scene = view.scene;
            drawGeysers(canvas, view);
            drawWaterfalls(canvas, view);
            drawWarpGate(canvas, view);
            drawActors(canvas, view);
            float activeZoom = activeZoom();
            for (Point point : scene.points) {
                if (!enabled(point) || !pointPosition(view, point)) continue;
                float x = projected[0], y = projected[1];
                if (x < 0 || y < 0 || x > getWidth() || y > getHeight()) continue;
                int status = status(point);
                boolean collected = collected(point, status);
                if (!markerVisible(point, status)) continue;
                float radius = pickupRadius(point, activeZoom);
                pickup(canvas, point, x, y, radius, collected, status);
                if (point.rewardTasks != null) drawRewardLabel(canvas, point, x, y + radius + dp(11), collected);
                float height = point.y - view.frame.y;
                if (point.rewardTasks == null && !collected && activeZoom > 1.25f && Math.abs(height) >= 3) {
                    paint.setColor(COLORS[point.tint]);
                    float direction = height > 0 ? -1 : 1;
                    float tip = y + direction * (radius + dp(4));
                    float side = y + direction * (radius + dp(1));
                    paint.setStrokeWidth(dp(1.1f));
                    canvas.drawLine(x - dp(3), side, x, tip, paint);
                    canvas.drawLine(x + dp(3), side, x, tip, paint);
                }
            }
            if (!showHudPart(HUD_PLAYER)) return;
            PrecursorTerrainView.Projection projection = showingTerrain ? terrain.projection() : null;
            boolean playerVisible = projection == null ? position(scene, view.frame.x, view.frame.y, view.frame.z)
                    : projection.player(view.frame.x, view.frame.y + 1, view.frame.z, projected);
            if (!playerVisible) return;
            float x = projected[0], y = projected[1];
            float markerScale = playerMarkerSize / 3f;
            if (dotPlayerMarker) {
                paint.setColor(0xff020711);
                canvas.drawCircle(x, y, dp(7) * markerScale, paint);
                paint.setColor(Color.WHITE);
                canvas.drawCircle(x, y, dp(5.5f) * markerScale, paint);
                paint.setColor(0xff44e3a0);
                canvas.drawCircle(x, y, dp(3.5f) * markerScale, paint);
            } else if (view.animation != null) {
                Animation animation = view.animation;
                float bearing = projection == null ? heading : projection.heading;
                int direction = Animation.direction(view.frame.facingYaw, bearing);
                int frame = view.frame.pose != null && animation.name.equals(view.frame.pose.name)
                        ? Math.min(view.frame.pose.frame, animation.frames - 1) : 0;
                int index = frame * Animation.DIRECTIONS + direction;
                int sourceX = index % animation.columns * animation.width;
                int sourceY = index / animation.columns * animation.height;
                animationCell.set(sourceX, sourceY, sourceX + animation.width, sourceY + animation.height);
                float scale = dp(42) * markerScale / Animation.STANDING_HEIGHT;
                float spriteX = x + animation.left * scale, spriteY = y + animation.top * scale;
                iconBounds.set(spriteX, spriteY, spriteX + animation.width * scale, spriteY + animation.height * scale);
                paint.setColor(Color.WHITE);
                canvas.drawBitmap(animation.image, animationCell, iconBounds, paint);
            } else {
                Bitmap player = scene.playerSprite;
                float height = dp(42) * markerScale;
                float halfWidth = height * player.getWidth() / player.getHeight() * .5f;
                iconBounds.set(x - halfWidth, y - height, x + halfWidth, y);
                paint.setColor(Color.WHITE);
                canvas.drawBitmap(player, null, iconBounds, paint);
            }
        }
    }

    private static final class Geyser {
        final float x, y, z;
        final int offset;

        Geyser(float x, float y, float z, int offset) {
            this.x = x;
            this.y = y;
            this.z = z;
            this.offset = offset;
        }

        int phase(int tick) {
            return (tick % GEYSER_PERIOD + offset) % GEYSER_PERIOD;
        }
    }

    private static final class Atlas {
        final Context context;
        final Map<String, Scene> scenes = new LinkedHashMap<>();
        final Bitmap[] sprites = new Bitmap[VENT_CATEGORY];
        final Bitmap ecoSprite;
        final Bitmap[] ventSprites;
        final JSONObject clips;
        final List<PrecursorWorldView.Entry> worldEntries;
        final List<PrecursorWorldView.Entry> worldArt = new ArrayList<>();
        final LinkedHashMap<String, Animation> animations = new LinkedHashMap<>(4, .75f, true);

        Atlas(Context context) throws Exception {
            this.context = context;
            clips = json(context, Animation.ROOT + "clips.json");
            JSONObject metadata = json(context, MAP_ROOT + "atlas.json");
            JSONObject liquids = json(context, LIQUID_ROOT + "index.json");
            JSONObject overlays = liquids.getJSONObject("overlays");
            JSONObject oceans = liquids.getJSONObject("oceans");
            JSONObject orbSources = json(context, "precursor-orb-sources.json");
            JSONObject actors = json(context, "precursor-actor-catalog.json");
            JSONObject crates = json(context, "precursor-crates-catalog.json");
            JSONObject eco = json(context, "precursor-eco-catalog.json");
            JSONObject doors = json(context, "precursor-door-catalog.json");
            JSONObject warpGates = json(context, "precursor-warp-gates.json");
            JSONObject lamps = json(context, "precursor-lights.json");
            JSONObject rewards = json(context, "precursor-rewards.json");
            JSONObject structures = json(context, STRUCTURE_ROOT + "index.json");
            JSONObject transitions = json(context, TRANSITION_ROOT + "index.json");
            JSONObject routes = json(context, TRANSITION_ROOT + "routes.json");
            JSONObject waterfalls = json(context, "precursor-waterfalls.json");
            ecoSprite = markerSprite(context, "eco-hotdot.png");
            Bitmap warpSpark = ventParticle(ecoSprite);
            Bitmap warpGlow = ventParticle(markerSprite(context, "warp-portal-puff.png"));
            String[] pickupNames = {"orb", "cell", "fly", "yellow-eco", "red-eco", "blue-eco", "green-eco"};
            for (int i = 0; i < pickupNames.length; i++) {
                int category = i < COLLECTIBLE_CATEGORY_COUNT ? i : FIRST_ECO + i - COLLECTIBLE_CATEGORY_COUNT;
                sprites[category] = markerSprite(context, "pickup-" + pickupNames[i] + ".png");
            }
            Bitmap player = markerSprite(context, "jak-player.png");
            if (player == null) throw new IOException("Could not decode Jak's map sprite");
            Bitmap ventFlare = markerSprite(context, "eco-vent-flare.png");
            Bitmap lightning3 = markerSprite(context, "eco-vent-blue.png");
            ventSprites = new Bitmap[]{ventFlare, ventFlare, lightning3, ecoSprite};
            Bitmap[] blueVentArt = {
                    ventParticle(markerSprite(context, "eco-vent-starflash.png")),
                    ventParticle(markerSprite(context, "eco-vent-middot.png")),
                    ventParticle(markerSprite(context, "eco-vent-lightning.png")),
                    ventParticle(markerSprite(context, "eco-vent-lightning2.png")), ventParticle(lightning3)
            };
            Bitmap[] greenVentArt = {
                    ventParticle(markerSprite(context, "eco-vent-green-dot.png")),
                    ventParticle(markerSprite(context, "eco-vent-green-puff.png"))
            };
            Bitmap waterfallStream = ventParticle(markerSprite(context, "waterfall-stream.png"));
            Bitmap waterfallMist = ventParticle(markerSprite(context, "waterfall-mist.png"));
            Map<String, Bitmap> doorSprites = new LinkedHashMap<>();
            Map<String, Bitmap> actorSprites = new LinkedHashMap<>();
            JSONArray definitions = metadata.getJSONArray("regions");
            Region[] regions = new Region[definitions.length()];
            for (int i = 0; i < regions.length; i++) regions[i] = new Region(definitions.getJSONObject(i));
            JSONArray maps = metadata.getJSONArray("scenes");
            worldEntries = PrecursorWorldLayout.entries(maps, MAP_ROOT);
            for (int i = 0; i < maps.length(); i++) {
                JSONObject map = maps.getJSONObject(i);
                String id = map.getString("id");
                Scene scene = new Scene(map, regions, orbSources.getJSONObject(id));
                scene.playerSprite = player;
                JSONArray fixtures = lamps.optJSONArray(id);
                if (fixtures != null) {
                    scene.lamps = new float[fixtures.length() * 3];
                    for (int fixture = 0; fixture < fixtures.length(); fixture++) {
                        JSONArray position = fixtures.getJSONArray(fixture);
                        for (int axis = 0; axis < 3; axis++)
                            scene.lamps[3 * fixture + axis] = (float) position.getDouble(axis);
                    }
                }
                JSONArray nativeWaterfalls = waterfalls.optJSONArray(id);
                if (nativeWaterfalls != null) {
                    scene.waterfalls = new Waterfall[nativeWaterfalls.length()];
                    for (int j = 0; j < scene.waterfalls.length; j++)
                        scene.waterfalls[j] = new Waterfall(nativeWaterfalls.getJSONObject(j), waterfallStream, waterfallMist);
                }
                if ("training".equals(id)) scene.geyserSprite = markerSprite(context, "geyser-water.png");
                scene.oceanColor = oceans.optInt(id, 0);
                scene.liquidOverlay = mapLayerBounds(scene, overlays.optJSONArray(id));
                scene.structureOverlay = mapLayerBounds(scene, structures.optJSONArray(id));
                scene.transitionOverlay = layerRect(transitions.optJSONArray(id));
                JSONArray nativeRoutes = routes.optJSONArray(id);
                if (nativeRoutes != null) {
                    scene.transitionRoutes = new PrecursorTransition[nativeRoutes.length()];
                    for (int j = 0; j < scene.transitionRoutes.length; j++)
                        scene.transitionRoutes[j] = new PrecursorTransition(nativeRoutes.getJSONObject(j));
                }
                JSONArray nativeActors = actors.optJSONArray(id);
                if (nativeActors != null) {
                    for (int a = 0; a < nativeActors.length(); a++) {
                        JSONObject actor = nativeActors.getJSONObject(a);
                        String kind = actor.getString("kind");
                        if (!kind.matches("[a-z0-9-]+")) continue;
                        Bitmap image = actorSprites.get(kind);
                        if (image == null) {
                            try (InputStream input = context.getAssets().open("jak_precursor_actors/" + kind + ".png")) {
                                image = BitmapFactory.decodeStream(input);
                            }
                            if (image != null) actorSprites.put(kind, image);
                        }
                        if (image != null) scene.actorArt.put(actor.getInt("id"),
                                new ActorArt(image, actor.getBoolean("enemy"), (float) actor.optDouble("height", 0),
                                        "scarecrow-a".equals(kind) || "scarecrow-b".equals(kind),
                                        actor.optBoolean("boss"), actor.optBoolean("hideWhenComplete"), false));
                    }
                    scene.actorIds = new int[scene.actorArt.size()];
                    int index = 0;
                    for (int actor : scene.actorArt.keySet()) scene.actorIds[index++] = actor;
                }
                JSONArray nativeCrates = crates.optJSONArray(id);
                if (nativeCrates != null) {
                    for (int crate = 0; crate < nativeCrates.length(); crate++) {
                        JSONObject actor = nativeCrates.getJSONObject(crate);
                        String kind = actor.getString("kind");
                        if (!kind.matches("crate-(wood|iron|steel|darkeco)")) continue;
                        Bitmap image = actorSprites.get(kind);
                        if (image == null) {
                            image = markerSprite(context, kind + ".png");
                            if (image == null) continue;
                            actorSprites.put(kind, image);
                        }
                        int actorId = actor.getInt("id");
                        scene.actorArt.put(actorId, new ActorArt(image, false, (float) actor.getDouble("height"), false, false, false, "crate-steel".equals(kind)));
                        JSONArray spawn = actor.getJSONArray("spawn");
                        scene.crates.add(new PrecursorState.Actor(actorId, (float) spawn.getDouble(0),
                                (float) spawn.getDouble(1), (float) spawn.getDouble(2)));
                    }
                }
                JSONArray nativeEco = eco.optJSONArray(id);
                if (nativeEco != null) {
                    int[] ecoIds = new int[nativeEco.length()], blueVents = new int[nativeEco.length()];
                    int count = 0, blueVentCount = 0;
                    for (int e = 0; e < nativeEco.length(); e++) {
                        Point point = new Point(nativeEco.getJSONObject(e));
                        if (point.tint < FIRST_ECO || point.tint >= VENT_CATEGORY) continue;
                        scene.points.add(point);
                        if ("eco".equals(point.kind)) ecoIds[count++] = point.id;
                        else if (point.category == VENT_CATEGORY && (point.tint == BLUE_ECO || point.tint == GREEN_ECO))
                            blueVents[blueVentCount++] = point.id;
                    }
                    scene.ecoIds = java.util.Arrays.copyOf(ecoIds, count);
                    scene.blueVentIds = java.util.Arrays.copyOf(blueVents, blueVentCount);
                    if (blueVentCount > 0) {
                        scene.blueVentArt = blueVentArt;
                        scene.greenVentArt = greenVentArt;
                    }
                }
                JSONArray nativeDoors = doors.optJSONArray(id);
                if (nativeDoors != null) {
                    for (int d = 0; d < nativeDoors.length(); d++) {
                        JSONObject door = nativeDoors.getJSONObject(d);
                        String art = door.getString("artwork");
                        Bitmap sprite = doorSprites.get(art);
                        if (sprite == null) {
                            sprite = markerSprite(context, "door-" + art + ".png");
                            doorSprites.put(art, sprite);
                        }
                        scene.points.add(new Point(door, sprite));
                    }
                }
                JSONObject gate = warpGates.optJSONObject(id);
                if (gate != null) scene.warpGate = new WarpGate(gate, markerSprite(context, "warp-ring-" + id + ".png"),
                        markerSprite(context, "warp-switch-" + id + "-closed.png"),
                        markerSprite(context, "warp-switch-" + id + "-open.png"), warpSpark, warpGlow);
                JSONArray eventLocations = rewards.optJSONArray(id);
                if (eventLocations != null) {
                    List<int[]> rewardActors = new ArrayList<>();
                    for (int event = 0; event < eventLocations.length(); event++) {
                        JSONObject reward = eventLocations.getJSONObject(event);
                        Point point = new Point(reward);
                        scene.points.add(point);
                        JSONArray sources = reward.optJSONArray("rewardActors");
                        if (sources != null)
                            for (int source = 0; source < sources.length(); source++)
                                rewardActors.add(new int[]{sources.getInt(source), point.task});
                    }
                    scene.rewardActors = rewardActors.toArray(new int[0][]);
                }
                scene.points.sort(java.util.Comparator.comparing(point -> point.category == 1));
                scenes.put(scene.id, scene);
            }
            PrecursorWorldLayout.Surface surface = new PrecursorWorldLayout.Surface(
                    json(context, PrecursorWorldLayout.SURFACE_ROOT + "index.json"));
            worldArt.addAll(surface.water);
            for (PrecursorWorldView.Entry seam : PrecursorWorldSeams.entries(worldEntries, maps, routes,
                    transitions, TRANSITION_ROOT)) {
                String owner = seam.id.substring("seam:".length()).split("--", 2)[0];
                if (!surface.covered.contains(owner)) worldArt.add(seam);
            }
            worldArt.addAll(surface.tiles);
            for (PrecursorWorldView.Entry entry : worldEntries) {
                if (!surface.covered.contains(entry.id)) worldArt.add(entry);
            }
            for (PrecursorWorldView.Entry entry : worldEntries) {
                Scene scene = scenes.get(entry.id);
                if (scene.liquidOverlay != null) {
                    worldArt.add(PrecursorWorldLayout.layer(entry, LIQUID_ROOT, scene.liquidOverlay,
                            scene.scaleX, scene.scaleZ, scene.oceanColor));
                }
                if (scene.structureOverlay != null) {
                    worldArt.add(PrecursorWorldLayout.layer(entry, STRUCTURE_ROOT, scene.structureOverlay,
                            scene.scaleX, scene.scaleZ, 0));
                }
            }
        }

        Animation animation(PrecursorState.Pose pose) {
            String name = pose != null && clips.has(pose.name) ? pose.name : "eichar-stance-loop";
            Animation cached = animations.get(name);
            if (cached != null) return cached;
            JSONArray info = clips.optJSONArray(name);
            if (info == null || info.length() != 6) return null;
            int frames = info.optInt(0), columns = info.optInt(1), width = info.optInt(2), height = info.optInt(3);
            if (frames < 1 || columns < 1 || width < 1 || height < 1) return null;
            try (InputStream in = context.getAssets().open(Animation.ROOT + name + ".png")) {
                Bitmap image = BitmapFactory.decodeStream(in);
                int rows = (frames * Animation.DIRECTIONS + columns - 1) / columns;
                if (image == null || image.getWidth() != columns * width || image.getHeight() != rows * height) return null;
                cached = new Animation(name, image, frames, columns, width, height, info.optInt(4), info.optInt(5));
                animations.put(name, cached);
                if (animations.size() > 4) animations.remove(animations.keySet().iterator().next());
                return cached;
            } catch (IOException unavailable) {
                return null;
            }
        }

        private static Bitmap ventParticle(Bitmap original) {
            int width = original.getWidth(), height = original.getHeight();
            int[] pixels = new int[width * height];
            original.getPixels(pixels, 0, width, 0, 0, width, height);
            // PS2 particle textures use 128 for full opacity.
            for (int i = 0; i < pixels.length; i++) {
                int alpha = Math.min(255, Color.alpha(pixels[i]) * 2);
                pixels[i] = (pixels[i] & 0x00ffffff) | (alpha << 24);
            }
            return Bitmap.createBitmap(pixels, width, height, Bitmap.Config.ARGB_8888);
        }

        private static Bitmap markerSprite(Context context, String name) throws IOException {
            try (InputStream input = context.getAssets().open("jak_precursor_actors/" + name)) {
                return BitmapFactory.decodeStream(input);
            }
        }

        private static JSONObject json(Context context, String name) throws Exception {
            try (InputStream input = GameAssetOpener.open(context.getAssets(), name);
                    ByteArrayOutputStream output = new ByteArrayOutputStream()) {
                byte[] buffer = new byte[8192];
                for (int n; (n = input.read(buffer)) >= 0; ) output.write(buffer, 0, n);
                return new JSONObject(output.toString("UTF-8"));
            }
        }

        Bitmap baseBitmap(Scene scene) throws IOException {
            try (InputStream input = GameAssetOpener.open(context.getAssets(), MAP_ROOT + scene.image)) {
                BitmapFactory.Options options = new BitmapFactory.Options();
                options.inScaled = false;
                options.inMutable = scene.liquidOverlay != null || scene.structureOverlay != null;
                Bitmap result = BitmapFactory.decodeStream(input, null, options);
                if (result == null || result.getWidth() != scene.width || result.getHeight() != scene.height)
                    throw new IOException("Map dimensions do not match the atlas");
                if (options.inMutable) {
                    Canvas canvas = new Canvas(result);
                    drawMapLayer(canvas, LIQUID_ROOT + scene.id + ".png", scene.liquidOverlay);
                    drawMapLayer(canvas, STRUCTURE_ROOT + scene.id + ".png", scene.structureOverlay);
                }
                return result;
            }
        }

        Bitmap bitmap(Scene scene) throws IOException {
            Bitmap result = baseBitmap(scene);
            if (scene.transitionOverlay != null && scene.transitionArt == null)
                scene.transitionArt = loadMapLayer(TRANSITION_ROOT + scene.id + ".png", scene.transitionOverlay);
            for (PrecursorTransition route : scene.transitionRoutes)
                if (route.art == null && route.placement != null)
                    route.art = loadMapLayer(TRANSITION_ROOT + route.name + ".png", route.placement);
            return result;
        }

        private static Rect layerRect(JSONArray data) throws Exception {
            return data == null ? null : new Rect(data.getInt(0), data.getInt(1), data.getInt(2), data.getInt(3));
        }

        private static Rect mapLayerBounds(Scene scene, JSONArray data) throws Exception {
            Rect bounds = layerRect(data);
            if (bounds == null) return null;
            if (bounds.isEmpty() || bounds.left < 0 || bounds.top < 0
                    || bounds.right > scene.width || bounds.bottom > scene.height)
                throw new IOException("Invalid map layer bounds for " + scene.id);
            return bounds;
        }

        private void drawMapLayer(Canvas canvas, String path, Rect bounds) throws IOException {
            if (bounds == null) return;
            Bitmap overlay = loadMapLayer(path, bounds);
            try {
                canvas.drawBitmap(overlay, null, bounds, null);
            } finally {
                overlay.recycle();
            }
        }

        private Bitmap loadMapLayer(String path, Rect bounds) throws IOException {
            try (InputStream input = context.getAssets().open(path)) {
                Bitmap overlay = BitmapFactory.decodeStream(input);
                if (overlay == null) throw new IOException("Could not decode map layer " + path);
                if (overlay.getWidth() != bounds.width() || overlay.getHeight() != bounds.height()) {
                    overlay.recycle();
                    throw new IOException("Invalid map layer dimensions for " + path);
                }
                return overlay;
            }
        }
    }

    private static final class Scene {
        final String id, image, terrain;
        Rect liquidOverlay, structureOverlay, transitionOverlay;
        Bitmap transitionArt;
        PrecursorTransition[] transitionRoutes = PrecursorTransition.NONE;
        Bitmap playerSprite, geyserSprite;
        WarpGate warpGate;
        float[] lamps;
        Bitmap[] blueVentArt, greenVentArt;
        Waterfall[] waterfalls = new Waterfall[0];
        int[][] rewardActors = new int[0][];
        int[] blueVentIds = new int[0];
        int oceanColor;
        final int width, height, regionIndex;
        final float originX, originZ, scaleX, scaleZ;
        final Region region;
        final ArrayList<Point> points;
        final ArrayList<Point> orbSources = new ArrayList<>();
        final Map<Integer, ActorArt> actorArt = new LinkedHashMap<>();
        final List<PrecursorState.Actor> crates = new ArrayList<>();
        int[] actorIds = new int[0], ecoIds = new int[0];
        final boolean wholeRegion, collectibleFree;
        final int orbTotal;
        final int[] cellTasks;
        final int flyMask;

        Scene(JSONObject json, Region[] regions, JSONObject nativeOrbs) throws Exception {
            id = json.getString("id");
            image = json.getString("image");
            terrain = json.optString("terrain", "");
            width = json.getInt("width");
            height = json.getInt("height");
            regionIndex = json.getInt("region");
            region = regions[regionIndex];
            JSONObject transform = json.getJSONObject("worldToPixel");
            originX = (float) transform.getDouble("originX");
            originZ = (float) transform.getDouble("originZ");
            scaleX = (float) transform.getDouble("pixelsPerX");
            scaleZ = (float) transform.getDouble("pixelsPerZ");
            JSONArray locations = json.getJSONArray("points");
            points = new ArrayList<>(locations.length());
            int localFlyMask = 0;
            for (int i = 0; i < locations.length(); i++) {
                Point point = new Point(locations.getJSONObject(i));
                points.add(point);
                if (point.category == 0) orbSources.add(point);
                if ("fly".equals(point.kind) && point.task == region.flyTask && point.bit >= 0 && point.bit < 7)
                    localFlyMask |= 1 << point.bit;
            }
            collectibleFree = "finalboss".equals(id);
            cellTasks = localCellTasks(id, region.cells);
            wholeRegion = cellTasks == region.cells;
            orbTotal = nativeOrbs.getInt("total");
            JSONArray extra = nativeOrbs.getJSONArray("sources");
            for (int i = 0; i < extra.length(); i++) {
                Point source = new Point(extra.getJSONObject(i));
                orbSources.add(source);
                if ("orb-cache-top".equals(source.kind)) points.add(source);
            }
            if ("sunken".equals(id)) {
                // The pipe puzzle releases the first two native Scout Flies.
                localFlyMask |= 3;
            }
            flyMask = wholeRegion ? (1 << region.flies) - 1 : localFlyMask;
        }

        private static int[] localCellTasks(String scene, int[] regionalTasks) {
            // Fixed cells and scripted rewards from the original scene actors.
            // Rewards that can spawn in more than one scene have no fixed map.
            switch (scene) {
                case "jungle": return new int[]{3, 4, 5, 8, 9, 7};
                case "jungleb": return new int[]{2, 6};
                case "sunken": return new int[]{47, 45, 48, 44, 50, 51};
                case "sunkenb": return new int[]{46};
                case "darkcave": return new int[]{80};
                case "maincave": return new int[]{78, 84};
                case "robocave": return new int[]{81, 82, 83};
                default: return regionalTasks;
            }
        }

        float px(float x) { return (x - originX) * scaleX; }
        float pz(float z) { return (z - originZ) * scaleZ; }
    }

    private static final class Region {
        final String name;
        final int orbs, flies, flyTask;
        final int[] cells;

        Region(JSONObject json) throws Exception {
            name = json.getString("name");
            orbs = json.getInt("orbTotal");
            flies = json.getInt("flyTotal");
            flyTask = json.getInt("flyTask");
            JSONArray tasks = json.getJSONArray("cells");
            cells = new int[tasks.length()];
            for (int i = 0; i < cells.length; i++) cells[i] = tasks.getInt(i);
        }
    }

    private static final class WarpGate {
        final int switchId;
        final boolean defaultOpen;
        final float[] center, switchPosition;
        final float height, ringAspect;
        final RectF ringBounds;
        final Bitmap frame, switchClosed, switchOpen, spark, glow;

        WarpGate(JSONObject json, Bitmap frame, Bitmap switchClosed, Bitmap switchOpen, Bitmap spark,
                Bitmap glow) throws Exception {
            switchId = json.getInt("switchId");
            defaultOpen = json.getBoolean("defaultOpen");
            center = position(json.getJSONArray("center"));
            switchPosition = position(json.getJSONArray("switchPosition"));
            height = (float) json.getDouble("height");
            JSONArray bounds = json.getJSONArray("ringBounds");
            ringBounds = new RectF((float) bounds.getDouble(0), (float) bounds.getDouble(1),
                    (float) bounds.getDouble(2), (float) bounds.getDouble(3));
            ringAspect = frame.getWidth() * ringBounds.width() / (frame.getHeight() * ringBounds.height());
            this.frame = frame;
            this.switchClosed = switchClosed;
            this.switchOpen = switchOpen;
            this.spark = spark;
            this.glow = glow;
        }

        void placeFrame(RectF bounds) {
            float width = bounds.width() / ringBounds.width();
            float height = bounds.height() / ringBounds.height();
            float left = bounds.left - ringBounds.left * width;
            float top = bounds.top - ringBounds.top * height;
            bounds.set(left, top, left + width, top + height);
        }

        boolean open(PrecursorState.OrbSnapshot snapshot) {
            return defaultOpen || (snapshot != null && snapshot.actorComplete(switchId));
        }

        private static float[] position(JSONArray position) throws Exception {
            return new float[]{(float) position.getDouble(0), (float) position.getDouble(1), (float) position.getDouble(2)};
        }
    }

    private static final class Waterfall {
        final float[] top, bottom;
        final float width;
        final Bitmap stream, mist;

        Waterfall(JSONObject json, Bitmap stream, Bitmap mist) throws Exception {
            top = worldPoint(json.getJSONArray("top"));
            bottom = worldPoint(json.getJSONArray("bottom"));
            width = (float) json.getDouble("width");
            this.stream = stream;
            this.mist = mist;
        }

        private static float[] worldPoint(JSONArray point) throws Exception {
            return new float[]{(float) point.getDouble(0), (float) point.getDouble(1), (float) point.getDouble(2)};
        }
    }

    private static final class ActorArt {
        final Bitmap image;
        final boolean enemy, scenery, practiceDummy, boss, hideWhenComplete, steelCrate;
        final float height;

        ActorArt(Bitmap image, boolean enemy, float height, boolean practiceDummy, boolean boss,
                boolean hideWhenComplete, boolean steelCrate) {
            this.boss = boss;
            this.hideWhenComplete = hideWhenComplete;
            this.steelCrate = steelCrate;
            this.image = image;
            this.enemy = enemy;
            this.scenery = height > 0;
            this.practiceDummy = practiceDummy;
            this.height = height;
        }
    }

    private static final class Point {
        final int id, category, tint, task, bit, count, blueVentBlocker;
        final boolean blueVentValve, blueVentBlocked, persistentOpen;
        final String kind, label, event;
        final int[] rewardTasks;
        final int orbCost;
        final float x, y, z;

        final Bitmap artwork;

        Point(JSONObject json) throws Exception {
            this(json, null);
        }

        Point(JSONObject json, Bitmap artwork) throws Exception {
            this.artwork = artwork;
            id = json.getInt("id");
            kind = json.getString("category");
            int filter = json.optInt("filter", "cell".equals(kind) ? 1 : "fly".equals(kind) ? 2 : 0);
            category = "eco-vent".equals(kind) ? VENT_CATEGORY : filter;
            tint = json.optInt("tint", filter);
            task = json.optInt("task", 0);
            bit = json.optInt("bit", 0);
            count = json.optInt("count", 1);
            blueVentBlocker = json.optInt("blueVentBlocker");
            blueVentValve = json.optBoolean("blueVentValve");
            blueVentBlocked = json.optBoolean("blueVentBlocked");
            persistentOpen = json.optBoolean("persistentOpen");
            label = json.getString("label");
            event = json.optString("event");
            orbCost = json.optInt("orbCost");
            JSONArray tasks = json.optJSONArray("rewardTasks");
            rewardTasks = tasks == null ? null : new int[tasks.length()];
            if (tasks != null) for (int i = 0; i < tasks.length(); i++) rewardTasks[i] = tasks.getInt(i);
            JSONArray position = json.getJSONArray("position");
            x = (float) position.getDouble(0);
            y = (float) position.getDouble(1);
            z = (float) position.getDouble(2);
        }

        String fallbackLabel() {
            switch (kind) {
                case "cell": return "Power cell";
                case "fly": return "Scout fly crate";
                case "orb_crate": return count + (count == 1 ? " precursor orb in crate" : " precursor orbs in crate");
                default: return "Precursor orb";
            }
        }
    }

    private static final class Session {
        final ScheduledExecutorService worker = Executors.newSingleThreadScheduledExecutor();
        DragonQuestVMemory memory;
        PrecursorState state;
        Atlas atlas;
        Scene scene, actorScene;
        Bitmap bitmap;
        long nextActors, nextEco, nextBlueVentRead, nextCrateRead, nextRewards;
        Map<Integer, PrecursorState.Actor> rewardPositions = Collections.emptyMap();
        Set<Integer> brokenCrates = Collections.emptySet();
        Set<Integer> inactiveEco = Collections.emptySet();
        Map<Integer, Boolean> blueVentStates = Collections.emptyMap();
        List<PrecursorState.Actor> actors = Collections.emptyList();
        Update last;
    }

    private static final class Animation {
        static final String ROOT = "jak_precursor_actors/animations/";
        static final int DIRECTIONS = 8, STANDING_HEIGHT = 47;
        final String name;
        final Bitmap image;
        final int frames, columns, width, height, left, top;

        Animation(String name, Bitmap image, int frames, int columns, int width, int height, int left, int top) {
            this.name = name;
            this.image = image;
            this.frames = frames;
            this.columns = columns;
            this.width = width;
            this.height = height;
            this.left = left;
            this.top = top;
        }

        static int direction(float facing, float bearing) {
            return Float.isFinite(facing)
                    ? Math.floorMod(Math.round((facing - bearing) / (360f / DIRECTIONS)), DIRECTIONS) : 0;
        }
    }

    private static final class Update {
        final Scene scene;
        final PrecursorState.Frame frame;
        final Bitmap bitmap;
        final PrecursorState.OrbSnapshot claimed;
        final Bitmap[] sprites;
        final List<PrecursorState.Actor> actors;
        final Set<Integer> inactiveEco, brokenCrates;
        final Map<Integer, Boolean> blueVentStates;
        final Animation animation;
        final Bitmap[] ventSprites;
        Map<Integer, PrecursorState.Actor> rewardPositions = Collections.emptyMap();

        Update(Scene scene, PrecursorState.Frame frame, Bitmap bitmap, PrecursorState.OrbSnapshot claimed, Bitmap[] sprites, List<PrecursorState.Actor> actors) {
            this(scene, frame, bitmap, claimed, sprites, actors, Collections.emptySet(), null, Collections.emptyMap(),
                    null, Collections.emptySet());
        }

        Update(Scene scene, PrecursorState.Frame frame, Bitmap bitmap, PrecursorState.OrbSnapshot claimed,
                Bitmap[] sprites, List<PrecursorState.Actor> actors, Set<Integer> inactiveEco,
                Bitmap[] ventSprites, Map<Integer, Boolean> blueVentStates, Animation animation,
                Set<Integer> brokenCrates) {
            this.brokenCrates = brokenCrates;
            this.animation = animation;
            this.scene = scene;
            this.blueVentStates = blueVentStates;
            this.inactiveEco = inactiveEco;
            this.ventSprites = ventSprites;
            this.frame = frame;
            this.bitmap = bitmap;
            this.claimed = claimed;
            this.sprites = sprites;
            this.actors = actors;
        }
    }
}
