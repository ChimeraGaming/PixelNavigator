package com.chimeragaming.pixelnavigator.ui;

import android.graphics.Bitmap;
import android.graphics.PointF;
import android.view.View;
import com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient;
import com.chimeragaming.pixelnavigator.games.pokemonclover.CloverLocation;
import com.chimeragaming.pixelnavigator.games.pokemonclover.GbaMapSprite;
import com.chimeragaming.pixelnavigator.games.pokemonclover.MapSpriteCategory;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.RejectedExecutionException;

/** Tracks TRE's actual BG2 and player OAM pixels between map-tile updates. */
public final class TreJohtoNativeMotion {
    private static final long BG2_SCROLL = 0x04000014L;
    private static final long OAM = 0x07000000L;
    private static final long OBJ_VRAM = 0x06010000L;
    private static final long OBJ_PALETTE = 0x05000200L;
    private static final long GMAIN_FLAGS = 0x03003719L;
    private final EclatNativeMotion motion = new EclatNativeMotion();
    private int group = -1;
    private int number = -1;
    private int playerAttribute = -1;
    private int screenX = 120;
    private int screenY = 88;
    private int lastScrollX = -1;
    private int lastScrollY = -1;
    private int lastScreenX = -1;
    private int lastScreenY = -1;
    private int lastPlayerSlot = -1;
    private int lastTileX = Integer.MIN_VALUE;
    private int lastTileY = Integer.MIN_VALUE;
    private int stationarySamples;
    private byte[] oamFrame;
    private List<GbaMapSprite> activeSprites;
    private final Map<Integer, TreJohtoNpcMotion.Tracker> npcTrackers = new HashMap<>();
    private final Map<Integer, PointF> npcPositions = new HashMap<>();
    private final Map<Integer, Integer> npcMisses = new HashMap<>();
    private int livePlayerSlot = -1;
    private PointF livePlayerPosition;
    private Bitmap livePlayerFrame;
    private Method batchMethod;
    private Constructor<?> pairConstructor;
    private boolean batchUnavailable;
    private ExecutorService frameWorker;
    private RetroArchMemoryClient frameClient;
    private FrameWork pendingFrame;
    private boolean frameWorkerRunning;
    private long fieldGeneration;
    private boolean closed;
    private WeakReference<View> invalidationView;

    public synchronized void setInvalidationView(View view) {
        invalidationView = view == null ? null : new WeakReference<>(view);
    }

    public synchronized void close() {
        closed = true;
        fieldGeneration++;
        pendingFrame = null;
        invalidationView = null;
        if (frameWorker != null) frameWorker.shutdownNow();
        if (frameClient != null) frameClient.close();
    }

    public synchronized PointF update(RetroArchMemoryClient client, CloverLocation location,
            List<GbaMapSprite> sprites) {
        if (closed || client == null || location == null) return null;
        int mapGroup = location.getMapGroup();
        int mapNumber = location.getMapNumber();
        if (mapGroup != group || mapNumber != number) {
            fieldGeneration++;
            pendingFrame = null;
            group = mapGroup;
            number = mapNumber;
            playerAttribute = -1;
            screenX = 120;
            screenY = 88;
            resetStationarySamples();
            oamFrame = null;
            activeSprites = null;
            npcTrackers.clear();
            npcPositions.clear();
            npcMisses.clear();
            livePlayerSlot = -1;
            livePlayerPosition = null;
            livePlayerFrame = null;
        }
        Map<Long, byte[]> snapshot = readBatch(client,
                new long[] {BG2_SCROLL, OAM, GMAIN_FLAGS}, new int[] {4, 1024, 1});
        byte[] battleFlags = snapshot == null ? null : snapshot.get(GMAIN_FLAGS);
        if (battleFlags == null || battleFlags.length == 0)
            battleFlags = client.read(GMAIN_FLAGS, 1);
        if (battleFlags != null && battleFlags.length > 0 && (battleFlags[0] & 2) != 0) {
            suspendFieldMotion();
            return new PointF(location.getX(), location.getY());
        }
        byte[] scroll = snapshot == null ? null : snapshot.get(BG2_SCROLL);
        byte[] oam = snapshot == null ? null : snapshot.get(OAM);
        if (scroll == null || scroll.length < 4) scroll = client.read(BG2_SCROLL, 4);
        if (oam == null || oam.length < 1024) oam = client.read(OAM, 1024);
        if (scroll == null || scroll.length < 4 || oam == null || oam.length < 1024) return null;
        GbaMapSprite player = player(sprites);
        int slot = playerSlot(oam, player);
        // TRE leaves gMain's battle bit clear in some transitions. Battle/menu OAM
        // has no field player, so never integrate its BG2 scroll into the atlas.
        if (slot < 0) {
            suspendFieldMotion();
            return new PointF(location.getX(), location.getY());
        }
        int height = 32;
        if (player != null && slot >= 0) {
            player.setLiveOamSlot(slot);
            Bitmap bitmap = player.getBitmap();
            if (bitmap != null) height = bitmap.getHeight();
        }
        motion.update(mapGroup, mapNumber, location.getX(), location.getY(),
                oam, scroll, slot, height, true);
        motion.reanchorIfDistant(mapGroup, mapNumber,
                location.getX(), location.getY(), 3f);
        settleIfStationary(mapGroup, mapNumber,
                location.getX(), location.getY(), scroll, slot);
        livePlayerSlot = slot;
        oamFrame = oam;
        activeSprites = sprites;
        livePlayerPosition = motion.getPosition(mapGroup, mapNumber);
        updateNpcPositions(oam, scroll, sprites);
        enqueueFrame(new FrameWork(fieldGeneration, oam, slot, player,
                changedNpcFrames(sprites)));
        return livePlayerPosition;
    }

    private void suspendFieldMotion() {
        fieldGeneration++;
        pendingFrame = null;
        motion.reset();
        resetStationarySamples();
        playerAttribute = -1;
        screenX = 120;
        screenY = 88;
        livePlayerSlot = -1;
        livePlayerPosition = null;
        livePlayerFrame = null;
        oamFrame = null;
        activeSprites = null;
        npcTrackers.clear();
        npcPositions.clear();
        npcMisses.clear();
    }

    private void resetStationarySamples() {
        lastScrollX = -1;
        lastScrollY = -1;
        lastScreenX = -1;
        lastScreenY = -1;
        lastPlayerSlot = -1;
        lastTileX = Integer.MIN_VALUE;
        lastTileY = Integer.MIN_VALUE;
        stationarySamples = 0;
    }

    private void settleIfStationary(int mapGroup, int mapNumber,
            int tileX, int tileY, byte[] scroll, int playerSlot) {
        int scrollX = half(scroll, 0) & 511;
        int scrollY = half(scroll, 2) & 511;
        boolean still = scrollX == lastScrollX && scrollY == lastScrollY
                && screenX == lastScreenX && screenY == lastScreenY
                && playerSlot == lastPlayerSlot
                && tileX == lastTileX && tileY == lastTileY;
        stationarySamples = still ? Math.min(stationarySamples + 1, 3) : 0;
        lastScrollX = scrollX;
        lastScrollY = scrollY;
        lastScreenX = screenX;
        lastScreenY = screenY;
        lastPlayerSlot = playerSlot;
        lastTileX = tileX;
        lastTileY = tileY;
        if (stationarySamples >= 2)
            motion.settleTowardTile(mapGroup, mapNumber, tileX, tileY, 0.25f);
    }

    /** The actual overworld frame is available even when the scene list loses its player. */
    public synchronized Bitmap playerFrame(CloverLocation location) {
        return location != null && location.getMapGroup() == group
                && location.getMapNumber() == number ? livePlayerFrame : null;
    }

    /** Only game-bound character slots may replace the ROM actor artwork. */
    public synchronized PointF npcPosition(GbaMapSprite sprite, CloverLocation location) {
        if (sprite == null || location == null || sprite.isPlayer()
                || sprite.getCategory() != MapSpriteCategory.CHARACTER
                || location.getMapGroup() != group || location.getMapNumber() != number
                || oamFrame == null) return null;
        TreJohtoNpcMotion.Tracker tracker = npcTrackers.get(sprite.getLocalId());
        if (tracker == null) return null;
        boolean sameSlot = tracker.matches(sprite.getLiveOamSlot(),
                sprite.getGraphicsId(), sprite.getMapX(), sprite.getMapY());
        boolean briefMissingSlot = sprite.getLiveOamSlot() < 0
                && npcMisses.getOrDefault(sprite.getLocalId(), 0) > 0
                && tracker.matchesRaw(sprite.getGraphicsId(),
                        sprite.getMapX(), sprite.getMapY());
        if (!sameSlot && !briefMissingSlot) return null;
        PointF point = npcPositions.get(sprite.getLocalId());
        if (point == null || Math.abs(point.x - sprite.getMapX()) > 3f
                || Math.abs(point.y - sprite.getMapY()) > 3f) return null;
        return new PointF(point.x, point.y);
    }

    private void updateNpcPositions(byte[] oam, byte[] scroll,
            List<GbaMapSprite> sprites) {
        if (sprites == null) {
            npcTrackers.clear();
            npcPositions.clear();
            npcMisses.clear();
            return;
        }
        Set<Integer> retained = new HashSet<>();
        int[] slotCounts = new int[128];
        for (GbaMapSprite sprite : sprites) {
            if (sprite == null || sprite.isPlayer()) continue;
            int slot = sprite.getLiveOamSlot();
            if (slot >= 0 && slot < slotCounts.length) slotCounts[slot]++;
        }
        for (GbaMapSprite sprite : sprites) {
            if (sprite == null || sprite.isPlayer()
                    || sprite.getCategory() != MapSpriteCategory.CHARACTER
                    || sprite.getLocalId() <= 0) continue;
            int slot = sprite.getLiveOamSlot();
            if (slot < 0 || slot >= 128 || slot == livePlayerSlot
                    || slotCounts[slot] != 1
                    || retained.contains(sprite.getLocalId())) continue;
            if (livePlayerPosition == null) continue;
            TreJohtoNpcMotion.Tracker tracker = npcTrackers.get(sprite.getLocalId());
            if (tracker == null) tracker = new TreJohtoNpcMotion.Tracker();
            float[] xy = tracker.updateIfPlausible(oam, scroll, slot, livePlayerSlot,
                    livePlayerPosition.x, livePlayerPosition.y, sprite.getGraphicsId(),
                    sprite.getMapX(), sprite.getMapY());
            if (xy == null) continue;
            npcTrackers.put(sprite.getLocalId(), tracker);
            npcPositions.put(sprite.getLocalId(), new PointF(xy[0], xy[1]));
            npcMisses.put(sprite.getLocalId(), 0);
            retained.add(sprite.getLocalId());
        }
        // Scene and OAM samples can straddle one game frame. Keep the last
        // position briefly when a previously bound slot is absent in that poll.
        for (GbaMapSprite sprite : sprites) {
            if (sprite == null || sprite.isPlayer()
                    || sprite.getCategory() != MapSpriteCategory.CHARACTER
                    || sprite.getLocalId() <= 0
                    || retained.contains(sprite.getLocalId())) continue;
            int id = sprite.getLocalId();
            TreJohtoNpcMotion.Tracker tracker = npcTrackers.get(id);
            if (tracker == null || !npcPositions.containsKey(id)
                    || !tracker.matchesRaw(sprite.getGraphicsId(),
                            sprite.getMapX(), sprite.getMapY())) continue;
            int slot = sprite.getLiveOamSlot();
            if (slot >= 0 && !tracker.matches(slot, sprite.getGraphicsId(),
                    sprite.getMapX(), sprite.getMapY())) continue;
            int missed = npcMisses.getOrDefault(id, 0);
            if (missed >= 2) continue;
            npcMisses.put(id, missed + 1);
            retained.add(id);
        }
        Iterator<Integer> ids = npcTrackers.keySet().iterator();
        while (ids.hasNext()) {
            int id = ids.next();
            if (retained.contains(id)) continue;
            ids.remove();
            npcPositions.remove(id);
            npcMisses.remove(id);
        }
    }

    private List<GbaMapSprite> changedNpcFrames(List<GbaMapSprite> sprites) {
        ArrayList<GbaMapSprite> changed = new ArrayList<>();
        if (sprites == null || oamFrame == null) return changed;
        for (GbaMapSprite sprite : sprites) {
            if (sprite == null || sprite.isPlayer()
                    || sprite.getCategory() != MapSpriteCategory.CHARACTER
                    || sprite.getLocalId() <= 0 || sprite.getLiveOamSlot() < 0
                    || hasConflictingSlot(sprite, sprites)
                    || livePlayerPosition == null
                    || TreJohtoNpcMotion.position(oamFrame, sprite.getLiveOamSlot(),
                            livePlayerSlot, livePlayerPosition.x, livePlayerPosition.y,
                            sprite.getMapX(), sprite.getMapY()) == null) continue;
            int at = sprite.getLiveOamSlot() * 8;
            int attr1 = half(oamFrame, at + 2);
            int attr2 = half(oamFrame, at + 4);
            int signature = attr2 ^ ((attr1 & 0xfe00) << 16)
                    ^ ((oamFrame[at + 1] & 0xc0) << 8);
            if (signature != sprite.getLiveFrameKey()) changed.add(sprite);
        }
        return changed;
    }

    private void enqueueFrame(FrameWork frame) {
        pendingFrame = frame;
        if (frameWorkerRunning) return;
        if (frameWorker == null) {
            frameClient = new RetroArchMemoryClient();
            frameWorker = Executors.newSingleThreadExecutor(task -> {
                Thread thread = new Thread(task, "tre-native-frames");
                thread.setDaemon(true);
                return thread;
            });
        }
        frameWorkerRunning = true;
        try {
            frameWorker.execute(this::consumeFrames);
        } catch (RejectedExecutionException closedWorker) {
            frameWorkerRunning = false;
        }
    }

    private void consumeFrames() {
        for (;;) {
            FrameWork frame;
            synchronized (this) {
                frame = pendingFrame;
                pendingFrame = null;
                if (closed || frame == null) {
                    frameWorkerRunning = false;
                    return;
                }
            }
            FrameResult result = null;
            try {
                result = decodeFrame(frameClient, frame.oam, frame.playerSlot);
            } catch (RuntimeException invalidFrame) {
                // One malformed native frame must not stop later motion updates.
            }
            boolean frameChanged = false;
            synchronized (this) {
                if (closed || frame.generation != fieldGeneration) continue;
                if (result != null) {
                    frameChanged = livePlayerFrame == null || livePlayerFrame.isRecycled()
                            || !livePlayerFrame.sameAs(result.bitmap)
                            || frame.player != null
                            && frame.player.getLiveFrameKey() != result.signature;
                    if (frameChanged) {
                        livePlayerFrame = result.bitmap;
                        if (frame.player != null)
                            frame.player.setLiveFrame(result.bitmap, result.signature);
                    } else {
                        result.bitmap.recycle();
                    }
                }
            }
            int changedNpcs = 0;
            if (!frame.changedNpcs.isEmpty()) {
                synchronized (this) {
                    if (closed || frame.generation != fieldGeneration) continue;
                }
                try {
                    changedNpcs = EclatFrameBatch.refresh(frameClient, frame.oam,
                            frame.changedNpcs);
                } catch (RuntimeException invalidFrame) {
                    // Keep the live position path independent of optional NPC art.
                }
            }
            View view;
            synchronized (this) {
                if (closed || frame.generation != fieldGeneration) continue;
                view = invalidationView == null ? null : invalidationView.get();
            }
            if (view != null && (frameChanged || changedNpcs > 0)) view.postInvalidate();
        }
    }

    private static boolean hasConflictingSlot(GbaMapSprite sprite,
            List<GbaMapSprite> sprites) {
        int slot = sprite.getLiveOamSlot();
        for (GbaMapSprite other : sprites) {
            if (other != null && other != sprite && !other.isPlayer()
                    && other.getLocalId() != sprite.getLocalId()
                    && other.getLiveOamSlot() == slot) return true;
        }
        return false;
    }

    @SuppressWarnings("unchecked")
    private Map<Long, byte[]> readBatch(RetroArchMemoryClient client,
            long[] addresses, int[] lengths) {
        Method method;
        Constructor<?> pair;
        try {
            synchronized (this) {
                if (batchUnavailable) return null;
                if (batchMethod == null) {
                    batchMethod = client.getClass().getMethod("readBatch", List.class, long.class);
                    pairConstructor = Class.forName("kotlin.Pair").getConstructor(
                            Object.class, Object.class);
                }
                method = batchMethod;
                pair = pairConstructor;
            }
            ArrayList<Object> ranges = new ArrayList<>(addresses.length);
            for (int i = 0; i < addresses.length; i++)
                ranges.add(pair.newInstance(addresses[i], lengths[i]));
            return (Map<Long, byte[]>) method.invoke(client, ranges, 100L);
        } catch (NoSuchMethodException | ClassNotFoundException error) {
            synchronized (this) { batchUnavailable = true; }
            return null;
        } catch (Exception error) {
            return null;
        }
    }

    private FrameResult decodeFrame(RetroArchMemoryClient client, byte[] oam, int slot) {
        int at = slot * 8;
        int attr0 = half(oam, at);
        int attr1 = half(oam, at + 2);
        int attr2 = half(oam, at + 4);
        int[] size = dimensions(attr0, attr1);
        if (size == null) return null;
        int start = (attr2 & 1023) * 32;
        int length = size[0] * size[1] / 2;
        int surfSlot = surfCompanionSlot(oam, slot);
        int surfAt = surfSlot < 0 ? -1 : surfSlot * 8;
        int surfAttr2 = surfAt < 0 ? -1 : half(oam, surfAt + 4);
        int surfStart = surfAttr2 < 0 ? start : (surfAttr2 & 1023) * 32;
        int surfLength = surfSlot < 0 ? 0 : 32 * 32 / 2;
        int rangeStart = Math.min(start, surfStart);
        int rangeLength = Math.max(start + length, surfStart + surfLength) - rangeStart;
        if (rangeStart + rangeLength > 0x8000) return null;
        Map<Long, byte[]> snapshot = readBatch(client,
                new long[] {OBJ_VRAM + rangeStart, OBJ_PALETTE},
                new int[] {rangeLength, 512});
        byte[] graphics = snapshot == null ? null : snapshot.get(OBJ_VRAM + rangeStart);
        if (graphics == null || graphics.length < rangeLength)
            graphics = client.read(OBJ_VRAM + rangeStart, rangeLength);
        byte[] palettes = snapshot == null ? null : snapshot.get(OBJ_PALETTE);
        if (palettes == null || palettes.length < 512) palettes = client.read(OBJ_PALETTE, 512);
        if (graphics == null || graphics.length < rangeLength
                || palettes == null || palettes.length < 512) return null;
        int[] colors = new int[16];
        int paletteAt = ((attr2 >>> 12) & 15) * 32;
        for (int i = 1; i < 16; i++) {
            int color = half(palettes, paletteAt + i * 2);
            colors[i] = 0xff000000 | (((color & 31) * 255 / 31) << 16)
                    | (((color >>> 5 & 31) * 255 / 31) << 8)
                    | ((color >>> 10 & 31) * 255 / 31);
        }
        boolean flipX = (attr0 & 0x100) == 0 && (attr1 & 0x1000) != 0;
        boolean flipY = (attr0 & 0x100) == 0 && (attr1 & 0x2000) != 0;
        int[] pixels = EclatFrameBatch.decodePixels(graphics, start - rangeStart,
                size[0], size[1],
                colors, flipX, flipY);
        boolean visible = false;
        for (int pixel : pixels) {
            if ((pixel >>> 24) != 0) {
                visible = true;
                break;
            }
        }
        if (!visible) return null;
        int width = size[0];
        int height = size[1];
        if (surfSlot >= 0) {
            int surfAttr0 = half(oam, surfAt);
            int surfAttr1 = half(oam, surfAt + 2);
            int[] surfPixels = EclatFrameBatch.decodePixels(graphics,
                    surfStart - rangeStart, 32, 32, colors,
                    (surfAttr0 & 0x100) == 0 && (surfAttr1 & 0x1000) != 0,
                    (surfAttr0 & 0x100) == 0 && (surfAttr1 & 0x2000) != 0);
            int riderX = signedScreenX(attr1 & 511);
            int riderY = signedScreenY(attr0 & 255);
            int surfX = signedScreenX(surfAttr1 & 511);
            int surfY = signedScreenY(surfAttr0 & 255);
            int[] bounds = new int[2];
            pixels = composeSurfPixels(pixels, surfPixels,
                    surfX - riderX, surfY - riderY, bounds);
            width = bounds[0];
            height = bounds[1];
        }
        Bitmap bitmap = Bitmap.createBitmap(pixels, width, height, Bitmap.Config.ARGB_8888);
        int signature = attr2 ^ ((attr1 & 0xfe00) << 16) ^ ((oam[at + 1] & 0xc0) << 8);
        return new FrameResult(bitmap, signature);
    }

    private int playerSlot(byte[] oam, GbaMapSprite player) {
        int bestSlot = -1;
        int bestScore = Integer.MAX_VALUE;
        int preferredSlot = player == null ? -1 : player.getLiveOamSlot();
        for (int slot = 0; slot < 128; slot++) {
            int at = slot * 8;
            int attr0 = half(oam, at);
            int attr1 = half(oam, at + 2);
            int attr2 = half(oam, at + 4);
            if ((attr0 & 0x100) == 0 && (attr0 & 0x200) != 0) continue;
            int[] size = dimensions(attr0, attr1);
            // Walking uses a 16x32 OAM sprite at tile 0. Surfing uses a
            // 32x32 rider at tile 0 with a separately drawn surf base.
            // Large battle graphics can sit near the same screen coordinates and
            // otherwise win the distance score, poisoning the cached attribute.
            if (size == null || !(size[0] == 16 && size[1] == 32)
                    && !(size[0] == 32 && size[1] == 32
                    && (attr2 & 1023) == 0 && surfCompanionSlot(oam, slot) >= 0)) continue;
            if (playerAttribute < 0 && (attr2 & 1023) != 0) continue;
            int x = signedScreenX(attr1 & 511);
            int y = signedScreenY(attr0 & 255);
            if (x < -32 || x > 240 || y < -64 || y > 160) continue;
            int centerX = x + size[0] / 2;
            int feetY = y + size[1];
            int score = Math.abs(centerX - screenX) + Math.abs(feetY - screenY);
            if (playerAttribute >= 0) {
                if (attr2 == playerAttribute) score -= 24;
                else if ((attr2 & 0xfc00) == (playerAttribute & 0xfc00)) score += 8;
                else score += 80;
            } else {
                if ((attr2 & 1023) != 0) score += 80;
                if (slot == preferredSlot) score -= 8;
            }
            if (score < bestScore) {
                bestScore = score;
                bestSlot = slot;
            }
        }
        if (bestSlot >= 0 && bestScore < (playerAttribute >= 0 ? 40 : 96)) {
            int at = bestSlot * 8;
            int attr0 = half(oam, at);
            int attr1 = half(oam, at + 2);
            int[] size = dimensions(attr0, attr1);
            screenX = signedScreenX(attr1 & 511) + size[0] / 2;
            screenY = signedScreenY(attr0 & 255) + size[1];
            playerAttribute = half(oam, at + 4);
            return bestSlot;
        }
        return -1;
    }

    /** The surf base belongs to the rider only when both native OAM pieces align. */
    private static int surfCompanionSlot(byte[] oam, int riderSlot) {
        if (oam == null || oam.length < 1024 || riderSlot < 0 || riderSlot >= 128)
            return -1;
        int riderAt = riderSlot * 8;
        int rider0 = half(oam, riderAt);
        int rider1 = half(oam, riderAt + 2);
        int rider2 = half(oam, riderAt + 4);
        int[] riderSize = dimensions(rider0, rider1);
        if (riderSize == null || riderSize[0] != 32 || riderSize[1] != 32
                || (rider2 & 1023) != 0 || (rider0 & 0x2000) != 0) return -1;
        int riderX = signedScreenX(rider1 & 511);
        int riderY = signedScreenY(rider0 & 255);
        for (int slot = riderSlot + 1; slot < 128; slot++) {
            int at = slot * 8;
            int attr0 = half(oam, at);
            int attr1 = half(oam, at + 2);
            int attr2 = half(oam, at + 4);
            if ((attr0 & 0x100) == 0 && (attr0 & 0x200) != 0) continue;
            int[] size = dimensions(attr0, attr1);
            if (size == null || size[0] != 32 || size[1] != 32
                    || (attr0 & 0x2000) != 0 || (attr2 & 1023) != 16
                    || (attr2 & 0xfc00) != (rider2 & 0xfc00)) continue;
            int dx = signedScreenX(attr1 & 511) - riderX;
            int dy = signedScreenY(attr0 & 255) - riderY;
            if (Math.abs(dx) <= 2 && dy >= 6 && dy <= 10) return slot;
        }
        return -1;
    }

    /** OAM order draws the lower-priority surf base before the rider. */
    private static int[] composeSurfPixels(int[] rider, int[] surf,
            int dx, int dy, int[] bounds) {
        int left = Math.min(0, dx);
        int right = Math.max(32, dx + 32);
        int width = right - left;
        int height = Math.max(32, dy + 32);
        int[] pixels = new int[width * height];
        for (int y = 0; y < 32; y++) {
            for (int x = 0; x < 32; x++) {
                int color = surf[y * 32 + x];
                if (color != 0) pixels[(y + dy) * width + x + dx - left] = color;
            }
        }
        for (int y = 0; y < 32; y++) {
            for (int x = 0; x < 32; x++) {
                int color = rider[y * 32 + x];
                if (color != 0) pixels[y * width + x - left] = color;
            }
        }
        bounds[0] = width;
        bounds[1] = height;
        return pixels;
    }

    private static int signedScreenX(int x) { return x > 256 ? x - 512 : x; }
    private static int signedScreenY(int y) { return y > 160 ? y - 256 : y; }

    private static GbaMapSprite player(List<GbaMapSprite> sprites) {
        if (sprites == null) return null;
        for (GbaMapSprite sprite : sprites) if (sprite.isPlayer()) return sprite;
        return null;
    }

    private static int[] dimensions(int attr0, int attr1) {
        int shape = (attr0 >>> 14) & 3;
        int size = (attr1 >>> 14) & 3;
        if (shape == 0) {
            int edge = 8 << size;
            return new int[] {edge, edge};
        }
        if (shape == 1) {
            int[] width = {16, 32, 32, 64};
            int[] height = {8, 8, 16, 32};
            return new int[] {width[size], height[size]};
        }
        if (shape == 2) {
            int[] width = {8, 8, 16, 32};
            int[] height = {16, 32, 32, 64};
            return new int[] {width[size], height[size]};
        }
        return null;
    }

    private static int half(byte[] bytes, int at) {
        return (bytes[at] & 255) | ((bytes[at + 1] & 255) << 8);
    }

    private static final class FrameWork {
        final long generation;
        final byte[] oam;
        final int playerSlot;
        final GbaMapSprite player;
        final List<GbaMapSprite> changedNpcs;

        FrameWork(long generation, byte[] oam, int playerSlot, GbaMapSprite player,
                List<GbaMapSprite> changedNpcs) {
            this.generation = generation;
            this.oam = oam;
            this.playerSlot = playerSlot;
            this.player = player;
            this.changedNpcs = changedNpcs;
        }
    }

    private static final class FrameResult {
        final Bitmap bitmap;
        final int signature;

        FrameResult(Bitmap bitmap, int signature) {
            this.bitmap = bitmap;
            this.signature = signature;
        }
    }

}
