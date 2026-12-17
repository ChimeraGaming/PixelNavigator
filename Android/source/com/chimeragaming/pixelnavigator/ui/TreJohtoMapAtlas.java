package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.SystemClock;
import android.util.AtomicFile;
import com.chimeragaming.pixelnavigator.assets.GameAssetPack;
import com.chimeragaming.pixelnavigator.assets.GameAssetPackStore;
import com.chimeragaming.pixelnavigator.games.generic.FireRedFlagReader;
import com.chimeragaming.pixelnavigator.games.pokemonclover.CloverLocation;
import com.chimeragaming.pixelnavigator.games.pokemonclover.GbaMapSprite;
import com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.Collection;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.ArrayList;
import java.util.Set;
import java.util.Objects;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/** A bounded, stable camera window over TRE's ROM-authored border connections. */
public final class TreJohtoMapAtlas {
    private static final String GAME_ID = "pokemon_team_rocket_edition_dragonsden";
    private static final int WINDOW_WIDTH = 160;
    private static final int WINDOW_HEIGHT = 96;
    private static final int BORDER_X = 32;
    private static final int BORDER_Y = 24;
    // FireRedGameConfig's hidden-item flag base, also used by the active-room item reader.
    private static final int HIDDEN_ITEM_FLAG_START = 0x3e8;
    private static final long SAVE2_POINTER = 0x03005250L;
    private static final String READ_UNAVAILABLE = "unavailable";
    private static final Object IDENTITY_LOCK = new Object();
    private static final ScheduledExecutorService ACTOR_WRITER =
            Executors.newSingleThreadScheduledExecutor(task -> {
                Thread thread = new Thread(task, "TRE actor memory");
                thread.setDaemon(true);
                return thread;
            });
    private static volatile String activeMemoryScope;
    private static int checkedIdentityMap = -1;
    private static RetroArchMemoryClient checkedIdentityClient;
    private static long nextIdentityCheck;
    private static RetroArchMemoryClient checkedRomClient;
    private static long nextRomCheck;
    private static String verifiedRomAnchor;
    private static TreJohtoMapAtlas instance;

    public static final class Frame {
        private final TreJohtoMapAtlas atlas;
        private final Bitmap bitmap;
        private final int originX;
        private final int originY;

        Frame(TreJohtoMapAtlas atlas, Bitmap bitmap, int originX, int originY) {
            this.atlas = atlas;
            this.bitmap = bitmap;
            this.originX = originX;
            this.originY = originY;
        }

        public Bitmap getBitmap() { return bitmap; }
        /** The active map's local (0, 0) in atlas metatiles. */
        public int getOriginX() { return originX; }
        public int getOriginY() { return originY; }
    }

    private static final class CachedWindow {
        final Bitmap bitmap;
        final int component;
        final int activeKey;
        final int left;
        final int top;
        CachedWindow(Bitmap bitmap, int component, int activeKey, int left, int top) {
            this.bitmap = bitmap;
            this.component = component;
            this.activeKey = activeKey;
            this.left = left;
            this.top = top;
        }
    }

    private static final class ItemBall {
        final int x;
        final int y;
        final int flag;
        final int itemId;
        final String name;
        ItemBall(int x, int y, int flag, int itemId, String name) {
            this.x = x;
            this.y = y;
            this.flag = flag;
            this.itemId = itemId;
            this.name = name;
        }
    }

    private static final class HiddenItem {
        final int x;
        final int y;
        final int flag;
        final int itemId;
        final String name;
        HiddenItem(int x, int y, int flag, int itemId, String name) {
            this.x = x;
            this.y = y;
            this.flag = flag;
            this.itemId = itemId;
            this.name = name;
        }
    }

    /** MapItemPreview reads these with the same accessors as active-room map items. */
    public static final class ItemTarget {
        private final int x;
        private final int y;
        private final int itemId;
        private final String name;
        private final String kind;
        ItemTarget(int x, int y, int itemId, String name, String kind) {
            this.x = x;
            this.y = y;
            this.itemId = itemId;
            this.name = name;
            this.kind = kind;
        }
        public String getKind() { return kind; }
        public String getName() { return name; }
        public int getItemId() { return itemId; }
        public int getX() { return x; }
        public int getY() { return y; }
    }

    private static final class ObjectEvent {
        final int x;
        final int y;
        final int graphicsId;
        final int movementType;
        final int flag;
        ObjectEvent(int x, int y, int graphicsId, int movementType, int flag) {
            this.x = x;
            this.y = y;
            this.graphicsId = graphicsId;
            this.movementType = movementType;
            this.flag = flag;
        }
    }

    private static final class VisitedActor {
        final Bitmap bitmap;
        final int x;
        final int y;
        final int flag;
        final int graphicsId;
        final int frameKey;
        final long stableSince;
        VisitedActor(Bitmap bitmap, int x, int y, int flag, int graphicsId,
                     int frameKey, long stableSince) {
            this.bitmap = bitmap;
            this.x = x;
            this.y = y;
            this.flag = flag;
            this.graphicsId = graphicsId;
            this.frameKey = frameKey;
            this.stableSince = stableSince;
        }
    }

    private final Context context;
    private final GameAssetPack pack;
    private final String memoryScope;
    private final File actorMemoryFolder;
    private final TreJohtoMapTopology topology;
    private final Map<Integer, List<ItemBall>> itemBalls;
    private final Map<Integer, List<HiddenItem>> hiddenItems = new HashMap<>();
    private final Map<Integer, Map<Integer, ObjectEvent>> objectEvents = new HashMap<>();
    private final Map<Integer, Map<Integer, VisitedActor>> visitedActors = new HashMap<>();
    private final Map<Integer, Map<Integer, Integer>> savedActorFrames = new HashMap<>();
    private final Map<Integer, Long> lastActorSaveTimes = new HashMap<>();
    private final Set<Integer> loadedActorMaps = new HashSet<>();
    private final Object pendingActorLock = new Object();
    private final Map<Integer, Map<Integer, VisitedActor>> pendingActorWrites = new HashMap<>();
    private final Set<Integer> scheduledActorWrites = new HashSet<>();
    private final Set<Integer> savedActorMaps = new HashSet<>();
    private final Map<Integer, Bitmap> nativeActorArt = new HashMap<>();
    private final LinkedHashMap<Integer, Bitmap> mapCache =
            new LinkedHashMap<>(32, 0.75f, true);
    private long cachedMapBytes;
    private Bitmap itemBallSprite;
    private Bitmap hiddenItemIcon;
    private CachedWindow window;
    // Alternate the two terrain buffers as the player crosses window edges.
    // A fresh 2560x1536 ARGB bitmap for every tile costs about 15 MiB.
    private Bitmap spareWindowBitmap;

    private TreJohtoMapAtlas(Context context, GameAssetPack pack, String memoryScope)
            throws IOException, JSONException {
        this.context = context.getApplicationContext();
        this.pack = pack;
        this.memoryScope = memoryScope;
        this.actorMemoryFolder = memoryScope == null ? null :
                new File(this.context.getFilesDir(), "tre_johto_actor_memory/" + memoryScope);
        this.topology = readTopology();
        this.itemBalls = readItemBalls();
    }

    /** Check the live cartridge and SaveBlock2 without adding reads to every frame. */
    public static void refreshSaveIdentity(RetroArchMemoryClient client, int group, int map) {
        int key = TreJohtoMapTopology.key(group, map);
        long now = SystemClock.uptimeMillis();
        synchronized (IDENTITY_LOCK) {
            if (key == checkedIdentityMap && client == checkedIdentityClient
                    && now < nextIdentityCheck) return;
            checkedIdentityMap = key;
            checkedIdentityClient = client;
            nextIdentityCheck = now + 1000L;
            if (client != checkedRomClient || now >= nextRomCheck) {
                checkedRomClient = client;
                String anchor = readRomAnchor(client);
                if (READ_UNAVAILABLE.equals(anchor)) {
                    verifiedRomAnchor = null;
                    nextRomCheck = now + 250L;
                } else {
                    verifiedRomAnchor = anchor;
                    nextRomCheck = now + (anchor == null ? 1000L : 5000L);
                }
            }
            String saveIdentity = readSaveIdentity(client);
            if (READ_UNAVAILABLE.equals(saveIdentity)) {
                activeMemoryScope = null;
                nextIdentityCheck = now + 250L;
                return;
            }
            activeMemoryScope = TreJohtoActorMemoryStore.scopeKey(GAME_ID,
                    verifiedRomAnchor, null, saveIdentity);
            if (activeMemoryScope == null) nextIdentityCheck = now + 250L;
        }
    }

    private static String readRomAnchor(RetroArchMemoryClient client) {
        if (client == null) return null;
        try {
            byte[] header = client.read(0x08000000L, 256);
            byte[] frontSprites = client.read(0x08561520L, 256);
            byte[] items = client.read(0x08c834f0L, 256);
            if (header == null || header.length != 256
                    || frontSprites == null || frontSprites.length != 256
                    || items == null || items.length != 256) return READ_UNAVAILABLE;
            return TreJohtoActorMemoryStore.verifiedTreRomAnchor(
                    header, frontSprites, items);
        } catch (RuntimeException unavailable) {
            return READ_UNAVAILABLE;
        }
    }

    private static String readSaveIdentity(RetroArchMemoryClient client) {
        if (client == null) return null;
        try {
            byte[] pointer = client.read(SAVE2_POINTER, 4);
            if (pointer == null || pointer.length != 4) return READ_UNAVAILABLE;
            long save2 = (pointer[0] & 255L) | (pointer[1] & 255L) << 8
                    | (pointer[2] & 255L) << 16 | (pointer[3] & 255L) << 24;
            if (save2 < 0x02000000L || save2 + 16 > 0x02040000L) return null;
            byte[] header = client.read(save2, 16);
            byte[] confirmedPointer = client.read(SAVE2_POINTER, 4);
            if (header == null || header.length != 16 || confirmedPointer == null
                    || confirmedPointer.length != 4
                    || !java.util.Arrays.equals(pointer, confirmedPointer))
                return READ_UNAVAILABLE;
            return TreJohtoActorMemoryStore.saveIdentity(header);
        } catch (RuntimeException unavailable) {
            return READ_UNAVAILABLE;
        }
    }

    /** Null falls back to the existing single-map renderer, including on bad data. */
    public static synchronized Frame frame(Context context, GameAssetPack pack,
                                           String gameId, int group, int map,
                                           int playerX, int playerY) {
        if (!GAME_ID.equals(gameId)) return null;
        try {
            String scope = activeMemoryScope;
            if (instance == null || instance.pack != pack
                    || !Objects.equals(instance.memoryScope, scope)) {
                TreJohtoMapAtlas previous = instance;
                TreJohtoMapAtlas fresh = new TreJohtoMapAtlas(context, pack, scope);
                if (previous != null && previous.pack == pack) {
                    fresh.window = previous.window;
                    fresh.spareWindowBitmap = previous.spareWindowBitmap;
                    fresh.mapCache.putAll(previous.mapCache);
                    fresh.cachedMapBytes = previous.cachedMapBytes;
                }
                instance = fresh;
            }
            return instance.getFrame(group, map, playerX, playerY);
        } catch (IOException | JSONException | IllegalArgumentException failure) {
            return null;
        } catch (OutOfMemoryError memory) {
            // A native map may be unexpectedly large. Keep the game usable.
            instance = null;
            return null;
        }
    }

    private Frame getFrame(int group, int map, int playerX, int playerY) throws IOException {
        TreJohtoMapTopology.Placement active = topology.placement(group, map);
        if (active == null) return null;
        // Warp-only interiors have no shared border. Keep their native single-map
        // fit instead of showing a small room in the large atlas camera window.
        if (topology.component(group, map).size() < 2) return null;
        int worldX = active.x + playerX;
        int worldY = active.y + playerY;
        if (window == null || window.component != active.component) {
            int left = worldX - WINDOW_WIDTH / 2;
            int top = worldY - WINDOW_HEIGHT / 2;
            window = render(active, left, top);
        } else {
            int left = TreJohtoAtlasWindowPosition.follow(
                    window.left, worldX, WINDOW_WIDTH, BORDER_X);
            int top = TreJohtoAtlasWindowPosition.follow(
                    window.top, worldY, WINDOW_HEIGHT, BORDER_Y);
            if (window.activeKey == TreJohtoMapTopology.key(group, map)
                    && (left != window.left || top != window.top)) {
                window = renderShifted(active, left, top);
            } else if (left != window.left || top != window.top
                    || window.activeKey != TreJohtoMapTopology.key(group, map)) {
            // Refresh overlap ordering without moving the camera at a map seam.
                window = render(active, left, top);
            }
        }
        if (window == null) return null;
        return new Frame(this, window.bitmap, active.x - window.left, active.y - window.top);
    }

    /** Only flag-backed item balls are safe to show in neighboring unloaded maps. */
    public static void drawNeighborItemBalls(Frame frame, Canvas canvas,
                                             FireRedFlagReader.Snapshot flags,
                                             int activeGroup, int activeMap,
                                             float mapLeft, float mapTop, float scale) {
        if (frame == null || flags == null || scale <= 0) return;
        try {
            frame.atlas.drawItemBalls(frame, canvas, flags, activeGroup, activeMap,
                    mapLeft, mapTop, scale);
        } catch (IOException | IllegalArgumentException ignored) {
            // The terrain atlas remains usable if optional object art is absent.
        }
    }

    /** Add only the neighboring pickups that the atlas actually shows. */
    public static List<?> appendNeighborItemTargets(Frame frame, List<?> activeItems,
                                                    FireRedFlagReader.Snapshot flags,
                                                    int activeGroup, int activeMap) {
        if (frame == null || flags == null) return activeItems;
        return frame.atlas.neighborItemTargets(frame, activeItems, flags, activeGroup, activeMap);
    }

    private List<?> neighborItemTargets(Frame frame, List<?> activeItems,
                                        FireRedFlagReader.Snapshot flags,
                                        int activeGroup, int activeMap) {
        if (window == null || window.bitmap != frame.bitmap) return activeItems;
        TreJohtoMapTopology.Placement active = topology.placement(activeGroup, activeMap);
        if (active == null) return activeItems;
        List<Object> targets = new ArrayList<>();
        if (activeItems != null) targets.addAll(activeItems);
        for (TreJohtoMapTopology.Placement placed : topology.component(activeGroup, activeMap)) {
            if (placed.group == activeGroup && placed.map == activeMap) continue;
            List<ItemBall> balls = itemBalls.get(TreJohtoMapTopology.key(placed.group, placed.map));
            if (balls != null) for (ItemBall ball : balls) {
                if (ball.itemId <= 0 || ball.name == null || flags.isSet(ball.flag)) continue;
                int atlasX = placed.x - window.left + ball.x;
                int atlasY = placed.y - window.top + ball.y;
                if (atlasX < 0 || atlasX >= WINDOW_WIDTH || atlasY < 0 || atlasY >= WINDOW_HEIGHT) continue;
                if (!visibleFrom(placed, active, placed.x + ball.x, placed.y + ball.y)) continue;
                targets.add(new ItemTarget(placed.x - active.x + ball.x,
                        placed.y - active.y + ball.y, ball.itemId, ball.name, "pickup"));
            }
            List<HiddenItem> hidden = hiddenItems.get(TreJohtoMapTopology.key(placed.group, placed.map));
            if (hidden != null) for (HiddenItem item : hidden) {
                if (flags.isSet(item.flag)) continue;
                int atlasX = placed.x - window.left + item.x;
                int atlasY = placed.y - window.top + item.y;
                if (atlasX < 0 || atlasX >= WINDOW_WIDTH || atlasY < 0 || atlasY >= WINDOW_HEIGHT) continue;
                if (!visibleFrom(placed, active, placed.x + item.x, placed.y + item.y)) continue;
                targets.add(new ItemTarget(placed.x - active.x + item.x,
                        placed.y - active.y + item.y, item.itemId, item.name, "hidden"));
            }
        }
        return targets;
    }

    private void drawItemBalls(Frame frame, Canvas canvas, FireRedFlagReader.Snapshot flags,
                               int activeGroup, int activeMap, float mapLeft, float mapTop,
                               float scale) throws IOException {
        if (window == null || window.bitmap != frame.bitmap) return;
        if (itemBallSprite == null) itemBallSprite = mapBitmapForPath("objects/sprites/59.png");
        Paint paint = new Paint();
        paint.setFilterBitmap(false);
        TreJohtoMapTopology.Placement active = topology.placement(activeGroup, activeMap);
        if (showPickupItems()) {
            for (TreJohtoMapTopology.Placement placed : topology.component(activeGroup, activeMap)) {
                if (placed.group == activeGroup && placed.map == activeMap) continue;
                List<ItemBall> balls = itemBalls.get(TreJohtoMapTopology.key(placed.group, placed.map));
                if (balls != null && itemBallSprite != null) for (ItemBall ball : balls) {
                    if (flags.isSet(ball.flag)) continue;
                    if (!visibleFrom(placed, active, placed.x + ball.x, placed.y + ball.y)) continue;
                    float x = (placed.x - window.left + ball.x) * 16f + 8f
                            - itemBallSprite.getWidth() / 2f;
                    float y = (placed.y - window.top + ball.y + 1) * 16f
                            - itemBallSprite.getHeight();
                    RectF target = new RectF(mapLeft + x * scale, mapTop + y * scale,
                            mapLeft + (x + itemBallSprite.getWidth()) * scale,
                            mapTop + (y + itemBallSprite.getHeight()) * scale);
                    canvas.drawBitmap(itemBallSprite, null, target, paint);
                }
            }
        }
        if (!showHiddenItems()) return;
        if (hiddenItemIcon == null) {
            int resource = context.getResources().getIdentifier(
                    "hidden_item_icon", "drawable", context.getPackageName());
            if (resource != 0) hiddenItemIcon = BitmapFactory.decodeResource(context.getResources(), resource);
        }
        if (hiddenItemIcon == null) return;
        float size = Math.max(28f * scale,
                24f * context.getResources().getDisplayMetrics().density);
        paint.setFilterBitmap(true);
        for (TreJohtoMapTopology.Placement placed : topology.component(activeGroup, activeMap)) {
            if (placed.group == activeGroup && placed.map == activeMap) continue;
            List<HiddenItem> hidden = hiddenItems.get(TreJohtoMapTopology.key(placed.group, placed.map));
            if (hidden == null) continue;
            for (HiddenItem item : hidden) {
                if (flags.isSet(item.flag)) continue;
                int atlasX = placed.x - window.left + item.x;
                int atlasY = placed.y - window.top + item.y;
                if (atlasX < 0 || atlasX >= WINDOW_WIDTH || atlasY < 0 || atlasY >= WINDOW_HEIGHT) continue;
                if (!visibleFrom(placed, active, placed.x + item.x, placed.y + item.y)) continue;
                float x = mapLeft + (atlasX + 0.5f) * 16f * scale;
                float y = mapTop + (atlasY + 0.5f) * 16f * scale;
                canvas.drawBitmap(hiddenItemIcon, null,
                        new RectF(x - size / 2f, y - size / 2f,
                                x + size / 2f, y + size / 2f), paint);
            }
        }
    }

    private boolean showPickupItems() {
        return itemSetting("show_pickup_items");
    }

    private boolean showHiddenItems() {
        return itemSetting("show_hidden_items");
    }

    private boolean itemSetting(String key) {
        try {
            Class<?> type = Class.forName("com.chimeragaming.pixelnavigator.PixelNavigatorSettings");
            Object settings = type.getField("INSTANCE").get(null);
            return (Boolean) type.getMethod("boolean", Context.class, String.class, boolean.class)
                    .invoke(settings, context, key, true);
        } catch (Exception unavailable) {
            return true;
        }
    }

    /** Retain only live ROM-matched actors, then draw previous rooms in this border-connected area. */
    public static void rememberAndDrawVisitedActors(Frame frame, Canvas canvas,
                                                    FireRedFlagReader.Snapshot flags,
                                                    List<GbaMapSprite> activeSprites,
                                                    CloverLocation active,
                                                    float mapLeft, float mapTop, float scale) {
        if (frame == null || active == null || activeSprites == null || scale <= 0) return;
        frame.atlas.drawVisitedActors(frame, canvas, flags, activeSprites, active,
                mapLeft, mapTop, scale);
    }

    /** Prevent the active ROM layer from redrawing an observed actor at its start tile. */
    public static Set<Integer> mergeRememberedActiveLocalIds(String gameId,
            CloverLocation active, Set<Integer> liveLocalIds) {
        if (!GAME_ID.equals(gameId) || instance == null || active == null
                || liveLocalIds == null || instance.window == null) return liveLocalIds;
        int key = TreJohtoMapTopology.key(active.getMapGroup(), active.getMapNumber());
        if (instance.window.activeKey != key) return liveLocalIds;
        instance.loadRememberedActors(key);
        Map<Integer, VisitedActor> remembered = instance.visitedActors.get(key);
        if (remembered == null || remembered.isEmpty()) return liveLocalIds;
        return TreJohtoActorMemory.hiddenStartIds(liveLocalIds, remembered.keySet());
    }

    /** Render actors that have left the game's loaded range at their last observed tile. */
    public static void drawMissingActiveActors(Frame frame, Canvas canvas,
            FireRedFlagReader.Snapshot flags, List<GbaMapSprite> activeSprites,
            CloverLocation active, float mapLeft, float mapTop, float scale) {
        if (frame == null || active == null || activeSprites == null || scale <= 0) return;
        frame.atlas.drawMissingActiveActorsAtLastPosition(frame, canvas, flags,
                activeSprites, active, mapLeft, mapTop, scale);
    }

    private void drawMissingActiveActorsAtLastPosition(Frame frame, Canvas canvas,
            FireRedFlagReader.Snapshot flags, List<GbaMapSprite> activeSprites,
            CloverLocation active, float mapLeft, float mapTop, float scale) {
        if (window == null || window.bitmap != frame.bitmap) return;
        int key = TreJohtoMapTopology.key(active.getMapGroup(), active.getMapNumber());
        if (window.activeKey != key) return;
        loadRememberedActors(key);
        Map<Integer, VisitedActor> remembered = visitedActors.get(key);
        if (remembered == null || remembered.isEmpty()) return;
        Set<Integer> loaded = new HashSet<>();
        for (GbaMapSprite sprite : activeSprites) {
            if (sprite != null && !sprite.isPlayer()) loaded.add(sprite.getLocalId());
        }
        Paint paint = new Paint();
        paint.setFilterBitmap(false);
        for (Map.Entry<Integer, VisitedActor> entry : remembered.entrySet()) {
            if (!TreJohtoActorMemory.drawLastObserved(entry.getKey(), loaded)) continue;
            VisitedActor actor = entry.getValue();
            if (actor.bitmap == null || actor.bitmap.isRecycled()
                    || actor.flag > 0 && (flags == null || flags.isSet(actor.flag))) continue;
            drawActor(canvas, paint, actor.bitmap, actor.x, actor.y,
                    mapLeft, mapTop, scale);
        }
    }

    private void drawVisitedActors(Frame frame, Canvas canvas,
                                   FireRedFlagReader.Snapshot flags,
                                   List<GbaMapSprite> activeSprites,
                                   CloverLocation active,
                                   float mapLeft, float mapTop, float scale) {
        if (window == null || window.bitmap != frame.bitmap) return;
        int group = active.getMapGroup();
        int map = active.getMapNumber();
        int activeKey = TreJohtoMapTopology.key(group, map);
        loadRememberedActors(activeKey);
        Map<Integer, ObjectEvent> events = objectEvents.get(activeKey);
        TreJohtoMapTopology.Placement activePlacement = topology.placement(group, map);
        boolean playerSeen = false;
        Map<Integer, VisitedActor> current = new LinkedHashMap<>();
        Map<Integer, VisitedActor> before = visitedActors.get(activeKey);
        long observedAt = SystemClock.uptimeMillis();
        for (GbaMapSprite sprite : activeSprites) {
            if (sprite == null) continue;
            if (sprite.isPlayer()) {
                playerSeen = true;
                continue;
            }
            if (events == null || activePlacement == null) continue;
            ObjectEvent event = events.get(sprite.getLocalId());
            // The local ID identifies the event on this confirmed map. Scripts
            // may change its graphics ID while it remains the same actor.
            if (event == null || event.graphicsId == 59
                    || event.flag > 0 && flags != null && flags.isSet(event.flag)) continue;
            Bitmap bitmap = sprite.getBitmap();
            int x = sprite.getMapX();
            int y = sprite.getMapY();
            if (bitmap == null || bitmap.isRecycled() || x < -2 || y < -2
                    || x > activePlacement.width + 2 || y > activePlacement.height + 2) continue;
            int graphicsId = sprite.getGraphicsId();
            if (graphicsId < 0 || graphicsId > 65535) graphicsId = event.graphicsId;
            int frameKey = sprite.getLiveFrameKey();
            VisitedActor previous = before == null ? null : before.get(sprite.getLocalId());
            long stableSince = previous != null && previous.x == x && previous.y == y
                    && previous.frameKey == frameKey ? previous.stableSince : observedAt;
            current.put(sprite.getLocalId(), new VisitedActor(bitmap, x, y,
                    event.flag, graphicsId, frameKey, stableSince));
        }
        // The game loads only actors near the camera. Merge each observed actor
        // so walking across a room does not erase actors left behind.
        if (playerSeen) {
            Map<Integer, VisitedActor> remembered = visitedActors.computeIfAbsent(activeKey,
                    unused -> new LinkedHashMap<>());
            boolean changed = false;
            Map<Integer, Integer> savedFrames = savedActorFrames.computeIfAbsent(activeKey,
                    unused -> new HashMap<>());
            long lastSaved = lastActorSaveTimes.containsKey(activeKey)
                    ? lastActorSaveTimes.get(activeKey) : 0L;
            for (Map.Entry<Integer, VisitedActor> entry : current.entrySet()) {
                VisitedActor previous = remembered.get(entry.getKey());
                VisitedActor observed = entry.getValue();
                if (previous == null || previous.x != observed.x || previous.y != observed.y
                        || previous.flag != observed.flag
                        || previous.graphicsId != observed.graphicsId) changed = true;
                else if (observed.frameKey >= 0
                        && observedAt - observed.stableSince >= 350L
                        && observedAt - lastSaved >= 5000L
                        && !Integer.valueOf(observed.frameKey).equals(
                                savedFrames.get(entry.getKey()))) changed = true;
            }
            remembered.putAll(current);
            if (changed) {
                scheduleActorSave(activeKey, remembered);
                for (Map.Entry<Integer, VisitedActor> entry : current.entrySet())
                    if (entry.getValue().frameKey >= 0)
                        savedFrames.put(entry.getKey(), entry.getValue().frameKey);
                lastActorSaveTimes.put(activeKey, observedAt);
            }
        }

        Paint paint = new Paint();
        paint.setFilterBitmap(false);
        Rect clip = canvas.getClipBounds();
        for (TreJohtoMapTopology.Placement placed : topology.component(group, map)) {
            if (placed.group == group && placed.map == map
                    || placed.x >= window.left + WINDOW_WIDTH
                    || placed.y >= window.top + WINDOW_HEIGHT
                    || placed.x + placed.width <= window.left
                    || placed.y + placed.height <= window.top) continue;
            int key = TreJohtoMapTopology.key(placed.group, placed.map);
            loadRememberedActors(key);
            Map<Integer, ObjectEvent> authored = objectEvents.get(key);
            if (authored == null) continue;
            Map<Integer, VisitedActor> observed = visitedActors.get(key);
            for (Map.Entry<Integer, ObjectEvent> entry : authored.entrySet()) {
                ObjectEvent event = entry.getValue();
                if (event.graphicsId == 59 || event.flag > 0
                        && (flags == null || flags.isSet(event.flag))) continue;
                VisitedActor actor = observed == null ? null : observed.get(entry.getKey());
                int x;
                int y;
                if (actor != null && !actor.bitmap.isRecycled()) {
                    x = actor.x;
                    y = actor.y;
                } else {
                    // Show every authored actor at its ROM starting position.
                    // Replace that position with its last live observation after
                    // the player visits this map.
                    x = event.x;
                    y = event.y;
                }
                float screenX = mapLeft + (placed.x - window.left + x + 0.5f) * 16f * scale;
                float screenY = mapTop + (placed.y - window.top + y + 1f) * 16f * scale;
                float margin = 128f * scale;
                if (screenX < clip.left - margin || screenX > clip.right + margin
                        || screenY < clip.top - margin || screenY > clip.bottom + margin) continue;
                if (!visibleFrom(placed, activePlacement, placed.x + x, placed.y + y)) continue;
                Bitmap bitmap = actor != null && !actor.bitmap.isRecycled()
                        ? actor.bitmap : nativeActorBitmap(event.graphicsId);
                if (bitmap == null) continue;
                drawActor(canvas, paint, bitmap, placed.x - window.left + x,
                        placed.y - window.top + y, mapLeft, mapTop, scale);
            }
        }
    }

    private File actorMemoryFile(int key) {
        return new File(actorMemoryFolder, Integer.toHexString(key) + ".actors");
    }

    /** An on-disk observation is valid only for an event on this actual map. */
    private void loadRememberedActors(int key) {
        if (!loadedActorMaps.add(key) || actorMemoryFolder == null) return;
        Map<Integer, ObjectEvent> authored = objectEvents.get(key);
        if (authored == null || authored.isEmpty()) return;
        TreJohtoMapTopology.Placement placed = topology.placement(key >>> 16, key & 65535);
        if (placed == null) return;
        try (InputStream input = new AtomicFile(actorMemoryFile(key)).openRead()) {
            List<TreJohtoActorMemoryStore.Actor> saved = TreJohtoActorMemoryStore.read(input);
            Map<Integer, VisitedActor> restored = new LinkedHashMap<>();
            for (TreJohtoActorMemoryStore.Actor actor : saved) {
                ObjectEvent event = authored.get(actor.localId);
                if (event == null || event.graphicsId == 59 || event.flag != actor.flag
                        || actor.x < -2 || actor.y < -2 || actor.x > placed.width + 2
                        || actor.y > placed.height + 2) continue;
                BitmapFactory.Options bounds = new BitmapFactory.Options();
                bounds.inJustDecodeBounds = true;
                BitmapFactory.decodeByteArray(actor.png, 0, actor.png.length, bounds);
                if (bounds.outWidth < 1 || bounds.outHeight < 1
                        || bounds.outWidth > 128 || bounds.outHeight > 128) continue;
                Bitmap bitmap = BitmapFactory.decodeByteArray(actor.png, 0, actor.png.length);
                if (bitmap != null) restored.put(actor.localId,
                        new VisitedActor(bitmap, actor.x, actor.y, actor.flag,
                                actor.graphicsId, -1, SystemClock.uptimeMillis()));
            }
            if (!restored.isEmpty()) visitedActors.put(key, restored);
            synchronized (pendingActorLock) { savedActorMaps.add(key); }
        } catch (FileNotFoundException missing) {
            // No observation was saved for this map.
        } catch (IOException | RuntimeException invalid) {
            // Corrupt or old actor memory must not replace authored map objects.
        } catch (OutOfMemoryError invalid) {
            // Keep the terrain map available if a corrupt PNG is unusually large.
        }
    }

    private void scheduleActorSave(int key, Map<Integer, VisitedActor> remembered) {
        if (actorMemoryFolder == null || remembered.isEmpty()) return;
        synchronized (pendingActorLock) {
            pendingActorWrites.put(key, new LinkedHashMap<>(remembered));
            if (!scheduledActorWrites.add(key)) return;
            long delay = savedActorMaps.contains(key) ? 350L : 0L;
            ACTOR_WRITER.schedule(() -> writeActorMap(key), delay, TimeUnit.MILLISECONDS);
        }
    }

    private void writeActorMap(int key) {
        Map<Integer, VisitedActor> snapshot;
        synchronized (pendingActorLock) {
            snapshot = pendingActorWrites.remove(key);
            scheduledActorWrites.remove(key);
        }
        if (snapshot == null || actorMemoryFolder == null) return;
        List<TreJohtoActorMemoryStore.Actor> records = new ArrayList<>(snapshot.size());
        for (Map.Entry<Integer, VisitedActor> entry : snapshot.entrySet()) {
            VisitedActor actor = entry.getValue();
            Bitmap bitmap = actor.bitmap;
            if (bitmap == null || bitmap.isRecycled() || bitmap.getWidth() > 128
                    || bitmap.getHeight() > 128) continue;
            ByteArrayOutputStream png = new ByteArrayOutputStream();
            try {
                if (!bitmap.compress(Bitmap.CompressFormat.PNG, 100, png)) continue;
                records.add(new TreJohtoActorMemoryStore.Actor(entry.getKey(),
                        actor.graphicsId, actor.x, actor.y, actor.flag, png.toByteArray()));
            } catch (RuntimeException invalid) {
                // One disappearing sprite must not prevent the other actors saving.
            }
        }
        if (records.isEmpty() || !actorMemoryFolder.exists() && !actorMemoryFolder.mkdirs()) return;
        AtomicFile atomic = new AtomicFile(actorMemoryFile(key));
        FileOutputStream output = null;
        try {
            output = atomic.startWrite();
            TreJohtoActorMemoryStore.write(output, records);
            atomic.finishWrite(output);
            synchronized (pendingActorLock) { savedActorMaps.add(key); }
        } catch (IOException | RuntimeException invalid) {
            if (output != null) atomic.failWrite(output);
        }
    }

    private Bitmap nativeActorBitmap(int graphicsId) {
        if (nativeActorArt.containsKey(graphicsId)) return nativeActorArt.get(graphicsId);
        Bitmap bitmap = null;
        if (graphicsId >= 0 && graphicsId <= 541) {
            try {
                bitmap = mapBitmapForPath("objects/sprites/" + graphicsId + ".png");
            } catch (IOException ignored) {
                // Runtime aliases and missing palettes have no fixed art.
            }
        }
        nativeActorArt.put(graphicsId, bitmap);
        return bitmap;
    }

    private static void drawActor(Canvas canvas, Paint paint, Bitmap bitmap,
                                  int x, int y, float mapLeft, float mapTop, float scale) {
        float centerX = (x + 0.5f) * 16f;
        float feetY = (y + 1f) * 16f;
        float left = centerX - bitmap.getWidth() / 2f;
        float top = feetY - bitmap.getHeight();
        RectF target = new RectF(mapLeft + left * scale, mapTop + top * scale,
                mapLeft + (left + bitmap.getWidth()) * scale,
                mapTop + feetY * scale);
        canvas.drawBitmap(bitmap, null, target, paint);
    }

    private static boolean inside(TreJohtoMapTopology.Placement active, int worldX, int worldY) {
        return active != null && worldX >= active.x && worldX < active.x + active.width
                && worldY >= active.y && worldY < active.y + active.height;
    }

    private boolean visibleFrom(TreJohtoMapTopology.Placement placed,
                                TreJohtoMapTopology.Placement active, int worldX, int worldY) {
        if (active == null || inside(active, worldX, worldY)) return false;
        // Follow the terrain pass: later neighbors cover earlier ones, then active wins.
        boolean after = false;
        for (TreJohtoMapTopology.Placement neighbor : topology.component(active.group, active.map)) {
            if (neighbor == placed) {
                after = true;
            } else if (after && inside(neighbor, worldX, worldY)) {
                return false;
            }
        }
        return after;
    }

    private CachedWindow render(TreJohtoMapTopology.Placement active, int left, int top)
            throws IOException {
        Bitmap bitmap = renderBuffer();
        Canvas canvas = new Canvas(bitmap);
        canvas.drawColor(Color.rgb(0, 8, 20));
        Paint pixelPaint = new Paint();
        pixelPaint.setFilterBitmap(false);
        Collection<TreJohtoMapTopology.Placement> members =
                topology.component(active.group, active.map);
        boolean drewActive = false;
        for (TreJohtoMapTopology.Placement placed : members) {
            if (placed.group == active.group && placed.map == active.map) continue;
            drawMap(canvas, pixelPaint, placed, left, top);
        }
        // The active map wins if the native connection graph has overlapping
        // one-way/cyclic placements (the original ROM has a few such edges).
        drewActive = drawMap(canvas, pixelPaint, active, left, top);
        if (!drewActive) return null;
        spareWindowBitmap = window == null ? null : window.bitmap;
        return new CachedWindow(bitmap, active.component,
                TreJohtoMapTopology.key(active.group, active.map), left, top);
    }

    private Bitmap renderBuffer() {
        if (spareWindowBitmap != null && !spareWindowBitmap.isRecycled()
                && (window == null || spareWindowBitmap != window.bitmap))
            return spareWindowBitmap;
        return Bitmap.createBitmap(WINDOW_WIDTH * 16, WINDOW_HEIGHT * 16,
                Bitmap.Config.ARGB_8888);
    }

    /** Slide the existing terrain and paint only newly exposed metatile strips. */
    private CachedWindow renderShifted(TreJohtoMapTopology.Placement active, int left, int top)
            throws IOException {
        CachedWindow previous = window;
        int dx = left - previous.left;
        int dy = top - previous.top;
        if (Math.abs(dx) >= WINDOW_WIDTH || Math.abs(dy) >= WINDOW_HEIGHT) {
            return render(active, left, top);
        }
        Bitmap bitmap = renderBuffer();
        Canvas canvas = new Canvas(bitmap);
        Paint pixelPaint = new Paint();
        pixelPaint.setFilterBitmap(false);
        canvas.drawBitmap(previous.bitmap, -dx * 16f, -dy * 16f, pixelPaint);
        if (dx > 0) {
            drawExposedStrip(canvas, pixelPaint, active, left, top,
                    WINDOW_WIDTH - dx, 0, WINDOW_WIDTH, WINDOW_HEIGHT);
        } else if (dx < 0) {
            drawExposedStrip(canvas, pixelPaint, active, left, top,
                    0, 0, -dx, WINDOW_HEIGHT);
        }
        if (dy > 0) {
            drawExposedStrip(canvas, pixelPaint, active, left, top,
                    0, WINDOW_HEIGHT - dy, WINDOW_WIDTH, WINDOW_HEIGHT);
        } else if (dy < 0) {
            drawExposedStrip(canvas, pixelPaint, active, left, top,
                    0, 0, WINDOW_WIDTH, -dy);
        }
        spareWindowBitmap = previous.bitmap;
        return new CachedWindow(bitmap, active.component,
                TreJohtoMapTopology.key(active.group, active.map), left, top);
    }

    private void drawExposedStrip(Canvas canvas, Paint paint,
                                  TreJohtoMapTopology.Placement active, int left, int top,
                                  int x0, int y0, int x1, int y1) throws IOException {
        int save = canvas.save();
        canvas.clipRect(x0 * 16, y0 * 16, x1 * 16, y1 * 16);
        // Clear stale pixels in the reused buffer before painting terrain,
        // including gaps outside authored maps.
        canvas.drawColor(Color.rgb(0, 8, 20));
        for (TreJohtoMapTopology.Placement placed : topology.component(active.group, active.map)) {
            if (placed.group == active.group && placed.map == active.map) continue;
            if (placed.x >= left + x1 || placed.y >= top + y1
                    || placed.x + placed.width <= left + x0
                    || placed.y + placed.height <= top + y0) continue;
            drawMap(canvas, paint, placed, left, top);
        }
        drawMap(canvas, paint, active, left, top);
        canvas.restoreToCount(save);
    }

    private boolean drawMap(Canvas canvas, Paint paint, TreJohtoMapTopology.Placement placed,
                            int left, int top) throws IOException {
        if (placed.x >= left + WINDOW_WIDTH || placed.y >= top + WINDOW_HEIGHT
                || placed.x + placed.width <= left || placed.y + placed.height <= top) return false;
        Bitmap source = mapBitmap(placed.group, placed.map);
        if (source == null) return false;
        canvas.drawBitmap(source, (placed.x - left) * 16f, (placed.y - top) * 16f, paint);
        return true;
    }

    private Bitmap mapBitmap(int group, int map) throws IOException {
        int key = TreJohtoMapTopology.key(group, map);
        Bitmap cached = mapCache.get(key);
        if (cached != null) return cached;
        String path = "maps/map_" + group + "_" + map + ".png";
        {
            Bitmap bitmap = mapBitmapForPath(path);
            if (bitmap != null) {
                mapCache.put(key, bitmap);
                cachedMapBytes += bitmap.getByteCount();
                Iterator<Map.Entry<Integer, Bitmap>> oldest = mapCache.entrySet().iterator();
                while (cachedMapBytes > 32L * 1024 * 1024 && mapCache.size() > 1) {
                    Bitmap removed = oldest.next().getValue();
                    cachedMapBytes -= removed.getByteCount();
                    oldest.remove();
                }
            }
            return bitmap;
        }
    }

    private Bitmap mapBitmapForPath(String path) throws IOException {
        try (InputStream input = open(path)) {
            return input == null ? null : BitmapFactory.decodeStream(input);
        }
    }

    private Map<Integer, List<ItemBall>> readItemBalls() throws IOException, JSONException {
        JSONObject objects = readJson("battle_dex/map_objects.json");
        JSONObject items = readJson("battle_dex/map_items.json");
        Map<Integer, List<ItemBall>> result = new HashMap<>();
        for (Iterator<String> it = objects.keys(); it.hasNext();) {
            String key = it.next();
            int[] id = parseMap(key);
            JSONArray entries = objects.getJSONArray(key);
            List<ItemBall> balls = new ArrayList<>();
            for (int index = 0; index < entries.length(); index++) {
                JSONObject object = entries.getJSONObject(index);
                int flag = object.getInt("flag");
                objectEvents.computeIfAbsent(TreJohtoMapTopology.key(id[0], id[1]),
                        unused -> new HashMap<>())
                        .put(object.getInt("localId"),
                                new ObjectEvent(object.getInt("x"), object.getInt("y"),
                                        object.getInt("graphicsId"),
                                        object.getInt("movementType"), flag));
                if (object.getInt("graphicsId") == 59 && flag > 0) {
                    int x = object.getInt("x");
                    int y = object.getInt("y");
                    int itemId = 0;
                    String name = null;
                    JSONArray mapItems = items.optJSONArray(key);
                    if (mapItems != null) for (int itemIndex = 0; itemIndex < mapItems.length(); itemIndex++) {
                        JSONObject item = mapItems.getJSONObject(itemIndex);
                        if ("pickup".equals(item.optString("kind")) && item.optInt("x", -1) == x
                                && item.optInt("y", -1) == y && item.optInt("flag", -1) == flag) {
                            itemId = item.optInt("itemId");
                            name = item.optString("name", null);
                            break;
                        }
                    }
                    balls.add(new ItemBall(x, y, flag, itemId, name));
                }
            }
            if (!balls.isEmpty()) result.put(TreJohtoMapTopology.key(id[0], id[1]), balls);
        }
        for (Iterator<String> it = items.keys(); it.hasNext();) {
            String key = it.next();
            int[] id = parseMap(key);
            JSONArray entries = items.getJSONArray(key);
            List<HiddenItem> hidden = new ArrayList<>();
            for (int index = 0; index < entries.length(); index++) {
                JSONObject item = entries.getJSONObject(index);
                if (!"hidden".equals(item.optString("kind"))) continue;
                int hiddenId = item.optInt("hiddenId", -1);
                int itemId = item.optInt("itemId", 0);
                String name = item.optString("name", "");
                if (hiddenId < 0 || hiddenId > 255 || itemId <= 0 || name.isEmpty()) continue;
                hidden.add(new HiddenItem(item.getInt("x"), item.getInt("y"),
                        HIDDEN_ITEM_FLAG_START + hiddenId, itemId, name));
            }
            if (!hidden.isEmpty()) hiddenItems.put(TreJohtoMapTopology.key(id[0], id[1]), hidden);
        }
        return result;
    }

    private TreJohtoMapTopology readTopology() throws IOException, JSONException {
        JSONObject dimensions = readJson("battle_dex/map_dimensions.json");
        JSONObject connections = readJson("battle_dex/map_connections.json");
        JSONObject warps = readJson("battle_dex/map_warps.json");
        TreJohtoMapTopology topology = new TreJohtoMapTopology();
        for (Iterator<String> it = dimensions.keys(); it.hasNext();) {
            String key = it.next();
            int[] id = parseMap(key);
            JSONArray size = dimensions.getJSONArray(key);
            topology.addMap(id[0], id[1], size.getInt(0), size.getInt(1));
        }
        for (Iterator<String> it = connections.keys(); it.hasNext();) {
            String key = it.next();
            int[] id = parseMap(key);
            JSONArray entries = connections.getJSONArray(key);
            for (int index = 0; index < entries.length(); index++) {
                JSONObject connection = entries.getJSONObject(index);
                topology.addConnection(id[0], id[1], connection.getString("direction"),
                        connection.getInt("offset"), connection.getInt("group"),
                        connection.getInt("map"));
            }
        }
        for (Iterator<String> it = warps.keys(); it.hasNext();) {
            String key = it.next();
            int[] id = parseMap(key);
            JSONArray entries = warps.getJSONArray(key);
            for (int index = 0; index < entries.length(); index++) {
                JSONObject warp = entries.getJSONObject(index);
                if (!warp.optBoolean("dynamic", false)) {
                    topology.addWarp(id[0], id[1], warp.getInt("group"), warp.getInt("map"));
                }
            }
        }
        topology.build();
        return topology;
    }

    private JSONObject readJson(String relativePath) throws IOException, JSONException {
        try (InputStream input = open(relativePath)) {
            if (input == null) throw new IOException("Missing TRE atlas " + relativePath);
            ByteArrayOutputStream output = new ByteArrayOutputStream();
            byte[] chunk = new byte[8192];
            int count;
            while ((count = input.read(chunk)) != -1) output.write(chunk, 0, count);
            return new JSONObject(new String(output.toByteArray(), StandardCharsets.UTF_8));
        }
    }

    private InputStream open(String relativePath) {
        return GameAssetPackStore.INSTANCE.open(context, pack, relativePath,
                "games/" + GAME_ID + "/" + relativePath);
    }

    private static int[] parseMap(String key) {
        int separator = key.indexOf(':');
        if (separator < 1) throw new IllegalArgumentException("Invalid map key");
        return new int[] {Integer.parseInt(key.substring(0, separator)),
                Integer.parseInt(key.substring(separator + 1))};
    }
}
