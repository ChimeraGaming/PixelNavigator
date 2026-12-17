package com.chimeragaming.pixelnavigator.games.jak;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;
import java.util.HashSet;

/** Native USA Precursor Legacy EE fields verified against the supported PS2 disc. */
public final class PrecursorState {
    public interface Memory {
        byte[][] readMany(int[] addresses, int[] counts) throws IOException;
    }

    private static final int TARGET = 0x14fa24;
    private static final int GAME = 0x14a1fc;
    private static final int TARGET_TYPE = 0x14a9dc;
    private static final int GAME_TYPE = 0x148c4c;
    private static final int LEVEL_TYPE = 0x149f9c;
    private static final int PERM_TYPE = 0x14c9dc;
    private static final int PLAY = 0x149234;
    // USA math-camera inverse rotation, vector 2 points forward in world space.
    private static final int CAMERA_FORWARD = 0x2afb70;
    private static final int PARTICLE_TIMER = 0x143eac;
    private static final int MOOD_CONTEXT = 0x147e3c;
    private static final int MOOD_CONTEXT_TYPE = 0x63fa44;
    private static final int MOOD_AMBIENT = 0x13c;
    private static final int TIME_OF_DAY = 0x14a5c4;
    private static final int TIME_OF_DAY_TYPE = 0x63fd14;
    private static final int TIME_OF_DAY_HOUR = 0x8c;
    private static final int PROCESS_SKELETON = 0x78;
    private static final int JOINT_CONTROL_TYPE = 0x643d24;
    private static final int ANIMATION_GROUP = 0x38;
    private static final int CONTROL_QUATERNION = 32;
    private static final int JOINT_ANIMATION_TYPE = 0x640474;
    private static final int ANIMATION_NAME = 4;
    private static final int SYMBOL_NAMES = 0xff38;
    private static final int RAM_SIZE = 0x2000000;
    private static final int TASKS = 116;
    private static final int TASK_BYTES = 16 + TASKS * 16;
    private static final long TASK_PERIOD_NANOS = 66_666_667L;
    private static final int LEVEL_BYTES = 0x120;
    private static final int ACTOR_LINKS_TYPE = 0x678534;
    private static final int ACTOR_LINKS_OFFSET = 0x118;
    private static final int ACTOR_LINK_BYTES = 64;
    private static final int FALSE = 0x149e04;
    private static final int PROCESS_PARENT = 0x08;
    private static final int PROCESS_BROTHER = 0x0c;
    private static final int PROCESS_CHILD = 0x10;
    private static final int PROCESS_ENTITY = 0x30;
    private static final int PROCESS_FACT = 0x8c;
    private static final int FUEL_CELL_TYPE = 0x782414;
    private static final int FACT_INFO_TYPE = 0x64cc44;
    private static final int FUEL_CELL_PICKUP_TYPE = 6;
    private static final int MAX_REWARD_CHILDREN = 16;
    private static final int PROCESS_STATE = 0x34;
    private static final int VENT_SHOW_PARTICLES = 0xac;
    private static final int ECOVENT_TYPE = 0x7824b4;
    private static final int BLUE_VENT_TYPE = 0x8b1a14;
    private static final int VENT_BLOCKED = 0x8afef4;
    private static final int VENT_WAIT = 0x8aff24;
    private static final int VENT_PICKUP = 0x8afec4;
    private static final int ENTITY_COMPLETE = 1 << 6;
    private static final int PROCESS_ROOT = 0x6c;
    private static final int ROOT_TRANSLATION = 12;
    private static final int ORB_FLAG_DEAD = 4;
    private static final int ORB_FLAG_SAVED_DATA = 32;
    private static final int CRATE_INACTIVE = 1 | ORB_FLAG_DEAD | 16;
    private static final int ECO_PICKUP_INACTIVE = 4 | 8;
    private static final byte[] BOOT = {
        0,0,0,0,0x13,0,2,0x3c,0x14,0,3,0x3c,(byte)0x80,0x70,0x42,0x24,
        0x18,(byte)0xfd,0x63,0x24,0,0,0x40,0x7c,0x2b,8,0x43,0,0,0,0,0
    };

    private final Memory memory;
    private int target, game, control, level, tasks, perm, cutscene;
    private int symbol, stringPointer;
    private String scene;
    private long signatureAt;
    private long taskFlagsAt;
    private byte[] taskFlags;
    private long orbsAt;
    private int skeleton, moodContext, animationGroup, clockReference, clockProcess;
    private float clockHour = Float.NaN;
    private String animationName;
    private int light = 0xffffff;
    private long nextMoodRead;
    private int orbTotal = -1;
    private int orbActorTable;
    private OrbSnapshot lastOrbs;

    public PrecursorState(Memory memory) {
        this.memory = memory;
    }

    public Frame read() throws IOException {
        return read(false);
    }

    Frame read(boolean readCamera) throws IOException {
        return read(readCamera, false);
    }

    Frame read(boolean readCamera, boolean readBlueVentClock) throws IOException {
        return read(readCamera, readBlueVentClock, false, false);
    }

    Frame read(boolean readCamera, boolean readBlueVentClock, boolean readAnimation, boolean readLight) throws IOException {
        long now = System.nanoTime();
        if (signatureAt == 0 || now - signatureAt >= 2_000_000_000L) {
            byte[][] signatures = memory.readMany(
                    new int[]{0x100004, TARGET_TYPE, GAME_TYPE, LEVEL_TYPE, PERM_TYPE, 0x14ae6c},
                    new int[]{32, 4, 4, 4, 4, 4});
            if (!Arrays.equals(BOOT, signatures[0]) || !pointer(word(signatures[1], 0), 4)
                    || !pointer(word(signatures[2], 0), 4) || !pointer(word(signatures[3], 0), 4)
                    || !pointer(word(signatures[4], 0), 4)) {
                reset();
                return null;
            }
            cutscene = word(signatures[5], 0);
            signatureAt = now;
        }
        if (!pointer(target - 4, 480) || !pointer(game - 4, 108)) {
            byte[][] roots = memory.readMany(new int[]{TARGET, GAME}, new int[]{4, 4});
            target = word(roots[0], 0);
            game = word(roots[1], 0);
            if (!pointer(target - 4, 480) || !pointer(game - 4, 108)) return null;
        }
        boolean readTasks = taskFlagsAt == 0 || now - taskFlagsAt >= TASK_PERIOD_NANOS;
        int taskSlot = 6 + (readCamera ? 1 : 0);
        int controlBytes = readAnimation ? CONTROL_QUATERNION + 16 : 32;
        int[] addresses = {TARGET, GAME, target - 4, game - 4, address(control, controlBytes), address(level, LEVEL_BYTES),
                readCamera ? CAMERA_FORWARD : address(tasks, TASK_BYTES), address(tasks, TASK_BYTES), PARTICLE_TIMER, 0, 0, 0};
        int[] counts = {4, 4, 480, 108, length(control, controlBytes), length(level, LEVEL_BYTES),
                readCamera ? 16 : length(tasks, TASK_BYTES), length(tasks, TASK_BYTES), 4, 0, 0, 0};
        int slots = taskSlot + (readTasks ? 1 : 0);
        int particleSlot = readBlueVentClock || "training".equals(scene) ? slots++ : -1;
        if (particleSlot >= 0) {
            addresses[particleSlot] = PARTICLE_TIMER;
            counts[particleSlot] = 4;
        }
        int animationSlot = readAnimation && pointer(skeleton - 4, 0x40) ? slots++ : -1;
        if (animationSlot >= 0) {
            addresses[animationSlot] = skeleton - 4;
            counts[animationSlot] = 0x40 + 4;
        }
        int moodSlot = readLight && now >= nextMoodRead ? slots++ : -1;
        if (moodSlot >= 0) {
            addresses[moodSlot] = pointer(moodContext - 4, MOOD_AMBIENT + 20)
                    ? moodContext - 4 : MOOD_CONTEXT;
            counts[moodSlot] = addresses[moodSlot] == MOOD_CONTEXT ? 4 : MOOD_AMBIENT + 20;
        }
        int clockSlot = moodSlot >= 0 ? slots++ : -1;
        if (clockSlot >= 0) {
            if (pointer(clockProcess - 4, TIME_OF_DAY_HOUR + 8)) {
                addresses[clockSlot] = clockProcess - 4;
                counts[clockSlot] = TIME_OF_DAY_HOUR + 8;
            } else {
                addresses[clockSlot] = pointer(clockReference, 4) ? clockReference : TIME_OF_DAY;
                counts[clockSlot] = 4;
            }
        }
        byte[][] frame = memory.readMany(Arrays.copyOf(addresses, slots), Arrays.copyOf(counts, slots));
        if (word(frame[0], 0) != target || word(frame[1], 0) != game) {
            reset();
            return null;
        }
        byte[] player = frame[2], progress = frame[3];
        if (!typed(player, TARGET_TYPE) || !typed(progress, GAME_TYPE) || word(progress, 4) != PLAY
                || word(player, 184) != game || word(player, 56) == cutscene) return null;
        int nextControl = word(player, 112), nextLevel = word(player, 476);
        int nextTasks = word(progress, 104), nextPerm = word(progress, 100);
        if (nextControl != control || nextLevel != level || nextTasks != tasks || nextPerm != perm) {
            control = nextControl;
            level = nextLevel;
            tasks = nextTasks;
            perm = nextPerm;
            taskFlagsAt = 0;
            taskFlags = null;
            return null;
        }
        byte[] location = frame[4], map = frame[5];
        if (location.length != controlBytes || word(location, 0) != 0x6648b4 || !typed(map, LEVEL_TYPE)) return null;
        int nextSymbol = word(map, 4);
        if (nextSymbol != symbol || scene == null) {
            scene = sceneName(nextSymbol);
            symbol = nextSymbol;
        }
        if (scene == null || "title".equals(scene)) return null;
        float x = number(location, 16) / 4096, y = number(location, 20) / 4096, z = number(location, 24) / 4096;
        if (!Float.isFinite(x) || !Float.isFinite(y) || !Float.isFinite(z)
                || Math.abs(x) > 10000 || Math.abs(y) > 10000 || Math.abs(z) > 10000
                || word(location, 28) != 0x3f800000) return null;
        int money = Math.round(number(progress, 24));
        int[] remainingData = new int[16];
        for (int i = 0; i < remainingData.length; i++) remainingData[i] = progress[28 + i] & 255;
        if (readTasks) {
            byte[] flags = frame[taskSlot];
            taskFlags = flags.length == TASK_BYTES && typed(flags, PERM_TYPE)
                    && word(flags, 4) == TASKS && word(flags, 8) == TASKS ? flags : null;
            taskFlagsAt = now;
        }
        int nextSkeleton = word(player, PROCESS_SKELETON + 4);
        Pose pose = animationSlot >= 0 && nextSkeleton == skeleton ? pose(frame[animationSlot]) : null;
        skeleton = nextSkeleton;
        if (moodSlot >= 0) {
            byte[] mood = frame[moodSlot];
            if (mood.length == 4) moodContext = word(mood, 0);
            else if (hasType(mood, MOOD_CONTEXT_TYPE)) {
                light = ambient(mood, MOOD_AMBIENT + 4);
                nextMoodRead = now + 250_000_000L;
            } else {
                moodContext = 0;
                light = 0xffffff;
                nextMoodRead = now + 250_000_000L;
            }
        }
        if (clockSlot >= 0) readClock(frame[clockSlot]);
        int particles = particleSlot >= 0 ? word(frame[particleSlot], 0) : -1;
        return new Frame(scene, x, y, z, remainingData, taskFlags, money,
                level, word(map, 4 + ACTOR_LINKS_OFFSET), readCamera ? cameraYaw(frame[6]) : Float.NaN, particles, pose,
                lightAtHour(light, clockHour), readAnimation ? facingYaw(location) : Float.NaN);
    }

    private void readClock(byte[] clock) {
        if (clock.length == 4) {
            if (pointer(clockReference, 4)) clockProcess = word(clock, 0);
            else clockReference = word(clock, 0);
        } else if (hasType(clock, TIME_OF_DAY_TYPE)) {
            float hour = number(clock, TIME_OF_DAY_HOUR + 4);
            if (Float.isFinite(hour) && hour >= 0 && hour < 24) clockHour = hour;
        } else {
            clockReference = clockProcess = 0;
            clockHour = Float.NaN;
        }
    }

    static int lightAtHour(int ambient, float hour) {
        if (!Float.isFinite(hour)) return ambient;
        float t = Math.max(0, Math.min(1, Math.min((hour - 5.5f) / 2.5f, (20.5f - hour) / 3f)));
        float daylight = t * t * (3 - 2 * t);
        int tint = 0;
        for (int shift = 16; shift >= 0; shift -= 8) {
            int channel = ambient >> shift & 255;
            tint = (tint << 8) | Math.round(channel + daylight * (255 - channel));
        }
        return tint;
    }

    private Pose pose(byte[] control) throws IOException {
        if (!hasType(control, JOINT_CONTROL_TYPE) || word(control, 0x14 + 4) < 1) return null;
        int group = word(control, ANIMATION_GROUP + 4);
        float frame = number(control, ANIMATION_GROUP + 8);
        if (!pointer(group - 4, 12) || !Float.isFinite(frame) || frame < 0 || frame > 8192) return null;
        if (group != animationGroup) {
            animationGroup = group;
            animationName = null;
            byte[] art = memory.readMany(new int[]{group - 4}, new int[]{12})[0];
            if (!hasType(art, JOINT_ANIMATION_TYPE)) return null;
            int namePointer = word(art, ANIMATION_NAME + 4);
            if (!pointer(namePointer, 68)) return null;
            byte[] name = memory.readMany(new int[]{namePointer}, new int[]{68})[0];
            int size = word(name, 0);
            if (size < 8 || size > 63 || name[4 + size] != 0) return null;
            String value = new String(name, 4, size, java.nio.charset.StandardCharsets.US_ASCII);
            if (value.startsWith("eichar-")) animationName = value;
        }
        return animationName == null ? null : new Pose(animationName, Math.round(frame));
    }

    static int ambient(byte[] mood, int offset) {
        int rgb = 0;
        for (int channel = 0; channel < 3; channel++) {
            float value = number(mood, offset + channel * 4);
            if (!Float.isFinite(value) || value < 0 || value > 4) return 0xffffff;
            // The atlas includes baked vertex color. Use the live ambient color as a tint.
            int intensity = Math.min(32, Math.round((.28f + .78f * value) * 32));
            rgb = (rgb << 8) | Math.round(intensity * (255f / 32));
        }
        return rgb;
    }

    static final class Pose {
        final String name;
        final int frame;

        Pose(String name, int frame) {
            this.name = name;
            this.frame = frame;
        }

        boolean same(Pose previous) {
            return previous != null && name.equals(previous.name) && frame == previous.frame;
        }
    }

    static float facingYaw(byte[] control) {
        if (control.length < CONTROL_QUATERNION + 16) return Float.NaN;
        float x = number(control, CONTROL_QUATERNION), y = number(control, CONTROL_QUATERNION + 4);
        float z = number(control, CONTROL_QUATERNION + 8), w = number(control, CONTROL_QUATERNION + 12);
        float length = x*x + y*y + z*z + w*w;
        if (!(length > .98f && length < 1.02f)) return Float.NaN;
        // Jak's forward vector is the rotated local Z axis.
        float forwardX = 2 * (x*z + y*w);
        float forwardZ = length - 2 * (x*x + y*y);
        return forwardX*forwardX + forwardZ*forwardZ < .001f ? Float.NaN
                : (float) Math.toDegrees(Math.atan2(forwardX, forwardZ));
    }

    private static float cameraYaw(byte[] forward) {
        if (forward.length != 16 || word(forward, 12) != 0) return Float.NaN;
        float x = number(forward, 0), y = number(forward, 4), z = number(forward, 8);
        float horizontal = x * x + z * z;
        float length = horizontal + y * y;
        if (!(horizontal > .01f && length > .98f && length < 1.02f)) return Float.NaN;
        return (float) Math.toDegrees(Math.atan2(-x, -z));
    }

    /** Read the current scene's actor records, including pickups the game has not spawned. */
    OrbSnapshot readOrbs(Frame frame) throws IOException {
        long now = System.nanoTime();
        if (orbTotal == frame.totalOrbs && orbActorTable == frame.actorTable && now - orbsAt < 1_000_000_000L)
            return lastOrbs;
        int table = frame.actorTable;
        if (!pointer(table - 4, 16) || frame.totalOrbs < 0 || frame.totalOrbs > 2000) return null;
        byte[] header = memory.readMany(new int[]{table - 4}, new int[]{16})[0];
        if (word(header, 0) != ACTOR_LINKS_TYPE) return null;
        int count = word(header, 4), capacity = word(header, 8);
        if (count < 0 || capacity < count || capacity > 4096 || !pointer(table + 12, count * ACTOR_LINK_BYTES))
            return null;
        Map<Integer, Integer> entries = new HashMap<>();
        Map<Integer, Integer> actorLinks = new HashMap<>();
        int read = 0;
        while (read < count) {
            int batch = Math.min(2048, count - read);
            int[] addresses = new int[(batch + 255) / 256], lengths = new int[addresses.length];
            for (int i = 0; i < addresses.length; i++) {
                addresses[i] = table + 12 + (read + i * 256) * ACTOR_LINK_BYTES;
                lengths[i] = Math.min(256, batch - i * 256) * ACTOR_LINK_BYTES;
            }
            byte[][] blocks = memory.readMany(addresses, lengths);
            for (int block = 0; block < blocks.length; block++) {
                byte[] data = blocks[block];
                for (int offset = 0; offset < data.length; offset += ACTOR_LINK_BYTES) {
                    if (word(data, offset + 16) != frame.level) return null;
                    int id = word(data, offset + 60);
                    int value = (word(data, offset + 56) & 255) << 16 | (word(data, offset + 48) & 65535);
                    entries.put(id, value);
                    actorLinks.put(id, addresses[block] + offset);
                }
            }
            read += batch;
        }
        lastOrbs = new OrbSnapshot(entries, actorLinks);
        orbTotal = frame.totalOrbs;
        orbActorTable = table;
        orbsAt = now;
        return lastOrbs;
    }

    static final class OrbSnapshot {
        private final Map<Integer, Integer> records;
        private final Map<Integer, Integer> actorLinks;
        OrbSnapshot(Map<Integer, Integer> records, Map<Integer, Integer> actorLinks) {
            this.records = records;
            this.actorLinks = actorLinks;
        }

        boolean actorComplete(int id) {
            return (records.getOrDefault(id, 0) >>> 16 & ENTITY_COMPLETE) != 0;
        }

        boolean crateIntact(int id) {
            Integer record = records.get(id);
            return record != null && (record >>> 16 & CRATE_INACTIVE) == 0 && (record & 255) == 0;
        }

        int collected(int id, String kind, int count, int pathMask) {
            Integer record = records.get(id);
            if (record == null) return -1;
            int flags = record >>> 16, data = record & 65535;
            int collected;
            switch (kind) {
                case "orb":
                    collected = (flags & ORB_FLAG_DEAD) != 0 ? 1 : 0;
                    break;
                case "orb_crate":
                case "plant-boss":
                    collected = data >>> 8;
                    break;
                case "orb-cache-top":
                    collected = data;
                    break;
                case "gnawer":
                    collected = (flags & ORB_FLAG_SAVED_DATA) == 0 ? 0 : count - Integer.bitCount(data & pathMask);
                    break;
                default:
                    return -1;
            }
            return collected >= 0 && collected <= count ? collected : -1;
        }
    }

    Set<Integer> readInactiveEco(OrbSnapshot snapshot, int[] ids) throws IOException {
        if (snapshot == null || ids.length == 0) return Collections.emptySet();
        int[] addresses = new int[ids.length], counts = new int[ids.length], pickupIds = new int[ids.length];
        int size = 0;
        for (int id : ids) {
            Integer link = snapshot.actorLinks.get(id);
            if (link == null) continue;
            pickupIds[size] = id;
            addresses[size] = link + 56;
            counts[size++] = 8;
        }
        if (size == 0) return Collections.emptySet();
        byte[][] rows = memory.readMany(Arrays.copyOf(addresses, size), Arrays.copyOf(counts, size));
        Set<Integer> inactive = new HashSet<>();
        for (int i = 0; i < size; i++) {
            byte[] row = rows[i];
            if (row.length == 8 && word(row, 4) == pickupIds[i] && (word(row, 0) & ECO_PICKUP_INACTIVE) != 0)
                inactive.add(pickupIds[i]);
        }
        return inactive;
    }

    Set<Integer> readBrokenNearbyCrates(Frame frame, OrbSnapshot snapshot, List<Actor> crates) throws IOException {
        int[] addresses = new int[crates.size()], lengths = new int[crates.size()], ids = new int[crates.size()];
        int count = 0;
        for (Actor crate : crates) {
            float dx = frame.x - crate.x, dz = frame.z - crate.z;
            if (dx * dx + dz * dz > 26 * 26) continue;
            Integer link = snapshot.actorLinks.get(crate.id);
            if (link == null) continue;
            addresses[count] = link + 48;
            lengths[count] = 16;
            ids[count++] = crate.id;
        }
        if (count == 0) return Collections.emptySet();
        byte[][] rows = memory.readMany(Arrays.copyOf(addresses, count), Arrays.copyOf(lengths, count));
        Set<Integer> broken = new HashSet<>();
        for (int i = 0; i < count; i++) {
            byte[] row = rows[i];
            if (row.length == 16 && word(row, 12) == ids[i]
                    && ((word(row, 8) & CRATE_INACTIVE) != 0 || (row[0] & 255) != 0))
                broken.add(ids[i]);
        }
        return broken;
    }

    Map<Integer, Boolean> readBlueVentStates(Frame frame, OrbSnapshot snapshot, int[] ids) throws IOException {
        if (snapshot == null || ids.length == 0) return Collections.emptyMap();
        int[] addresses = new int[ids.length], lengths = new int[ids.length];
        for (int i = 0; i < ids.length; i++) {
            Integer link = snapshot.actorLinks.get(ids[i]);
            addresses[i] = link == null ? 0 : link;
            lengths[i] = link == null ? 1 : ACTOR_LINK_BYTES;
        }
        byte[][] rows = memory.readMany(addresses, lengths);
        List<ActorProcess> active = new ArrayList<>();
        int bytes = VENT_SHOW_PARTICLES + 8;
        for (int i = 0; i < rows.length; i++) {
            byte[] row = rows[i];
            if (row.length != ACTOR_LINK_BYTES || word(row, 60) != ids[i] || word(row, 16) != frame.level) continue;
            int process = word(row, 12);
            if (process != FALSE && pointer(process - 4, bytes)) {
                addresses[active.size()] = process - 4;
                lengths[active.size()] = bytes;
                active.add(new ActorProcess(ids[i], word(row, 8), process));
            }
        }
        if (active.isEmpty()) return Collections.emptyMap();
        byte[][] processes = memory.readMany(Arrays.copyOf(addresses, active.size()), Arrays.copyOf(lengths, active.size()));
        Map<Integer, Boolean> result = new HashMap<>();
        for (int i = 0; i < processes.length; i++) {
            byte[] process = processes[i];
            ActorProcess vent = active.get(i);
            int type = word(process, 0);
            if ((type != ECOVENT_TYPE && type != BLUE_VENT_TYPE) || word(process, PROCESS_ENTITY + 4) != vent.entity)
                continue;
            int state = word(process, PROCESS_STATE + 4);
            if (state == VENT_BLOCKED) result.put(vent.id, false);
            else if (state == VENT_WAIT || state == VENT_PICKUP)
                result.put(vent.id, word(process, VENT_SHOW_PARTICLES + 4) != FALSE);
        }
        return result;
    }

    // A quest can move its marker to a Power Cell that the original actor spawned.
    Map<Integer, Actor> readRewardPositions(Frame frame, OrbSnapshot snapshot, int[][] sources) throws IOException {
        if (snapshot == null || sources.length == 0) return Collections.emptyMap();
        int[] addresses = new int[sources.length], sizes = new int[sources.length];
        for (int i = 0; i < sources.length; i++) {
            Integer link = snapshot.actorLinks.get(sources[i][0]);
            addresses[i] = link == null || frame.cell(sources[i][1]) != 0 ? 0 : link;
            sizes[i] = addresses[i] == 0 ? 1 : ACTOR_LINK_BYTES;
        }
        byte[][] links = memory.readMany(addresses, sizes);
        Map<Integer, Actor> result = new HashMap<>();
        for (int i = 0; i < links.length; i++) {
            byte[] link = links[i];
            int id = sources[i][0], task = sources[i][1];
            if (link.length != ACTOR_LINK_BYTES || word(link, 60) != id || word(link, 16) != frame.level
                    || result.containsKey(task)) continue;
            int parent = word(link, 12);
            if (!processPointer(parent, PROCESS_ENTITY + 4)) continue;
            byte[] owner = memory.readMany(new int[]{parent}, new int[]{PROCESS_ENTITY + 4})[0];
            if (word(owner, PROCESS_ENTITY) != word(link, 8)) continue;
            int handle = word(owner, PROCESS_CHILD);
            for (int j = 0; j < MAX_REWARD_CHILDREN && processPointer(handle, 4); j++) {
                int process = word(memory.readMany(new int[]{handle}, new int[]{4})[0], 0);
                if (!processPointer(process, PROCESS_FACT + 4)) break;
                byte[] child = memory.readMany(new int[]{process - 4}, new int[]{PROCESS_FACT + 8})[0];
                int parentHandle = word(child, PROCESS_PARENT + 4);
                if (!processPointer(parentHandle, 4)) break;
                if (word(child, 0) == FUEL_CELL_TYPE) {
                    int root = word(child, PROCESS_ROOT + 4), fact = word(child, PROCESS_FACT + 4);
                    if (processPointer(root, ROOT_TRANSLATION + 16) && processPointer(fact - 4, 16)) {
                        byte[][] fields = memory.readMany(
                                new int[]{parentHandle, root + ROOT_TRANSLATION, fact - 4},
                                new int[]{4, 16, 16});
                        byte[] info = fields[2];
                        if (word(fields[0], 0) != parent) break;
                        if (word(info, 0) == FACT_INFO_TYPE && word(info, 4) == process
                                && word(info, 8) == FUEL_CELL_PICKUP_TYPE && number(info, 12) == task) {
                            Actor position = actor(task, fields[1], 0);
                            if (position != null) result.put(task, position);
                            break;
                        }
                    }
                }
                int next = word(child, PROCESS_BROTHER + 4);
                if (next == handle) break;
                handle = next;
            }
        }
        return result;
    }

    private static boolean processPointer(int address, int bytes) {
        return address > 0x150000 && pointer(address, bytes);
    }

    List<Actor> readActors(Frame frame, OrbSnapshot snapshot, int[] ids) throws IOException {
        if (ids.length == 0 || snapshot == null) return Collections.emptyList();
        int[] links = new int[ids.length], lengths = new int[ids.length];
        for (int i = 0; i < ids.length; i++) {
            Integer address = snapshot.actorLinks.get(ids[i]);
            links[i] = address == null ? 0 : address;
            lengths[i] = address == null ? 1 : ACTOR_LINK_BYTES;
        }
        byte[][] rows = memory.readMany(links, lengths);
        ArrayList<Actor> result = new ArrayList<>();
        ArrayList<ActorProcess> active = new ArrayList<>();
        for (int i = 0; i < rows.length; i++) {
            byte[] row = rows[i];
            if (row.length != ACTOR_LINK_BYTES || word(row, 60) != ids[i] || word(row, 16) != frame.level
                    || (word(row, 56) & 5) != 0) continue;
            int process = word(row, 12);
            if (process == FALSE || process == 0) {
                Actor spawn = actor(ids[i], row, 32);
                if (spawn != null) result.add(spawn);
            } else if (pointer(process + PROCESS_ENTITY, PROCESS_ROOT - PROCESS_ENTITY + 4)) {
                active.add(new ActorProcess(ids[i], word(row, 8), process));
            }
        }
        if (active.isEmpty()) return result;
        int[] pointers = new int[active.size()], sizes = new int[active.size()];
        for (int i = 0; i < active.size(); i++) {
            pointers[i] = active.get(i).process + PROCESS_ENTITY;
            sizes[i] = PROCESS_ROOT - PROCESS_ENTITY + 4;
        }
        byte[][] processes = memory.readMany(pointers, sizes);
        for (int i = 0; i < processes.length; i++) {
            int root = word(processes[i], PROCESS_ROOT - PROCESS_ENTITY);
            boolean valid = word(processes[i], 0) == active.get(i).entity && pointer(root + ROOT_TRANSLATION, 16);
            pointers[i] = valid ? root + ROOT_TRANSLATION : 0;
            sizes[i] = valid ? 16 : 1;
        }
        byte[][] roots = memory.readMany(pointers, sizes);
        for (int i = 0; i < roots.length; i++) {
            if (roots[i].length != 16) continue;
            Actor position = actor(active.get(i).id, roots[i], 0);
            if (position != null) result.add(position);
        }
        return result;
    }

    private static Actor actor(int id, byte[] bytes, int offset) {
        float x = number(bytes, offset) / 4096, y = number(bytes, offset + 4) / 4096;
        float z = number(bytes, offset + 8) / 4096;
        if (word(bytes, offset + 12) != 0x3f800000 || !Float.isFinite(x) || !Float.isFinite(y) || !Float.isFinite(z)
                || Math.abs(x) > 10000 || Math.abs(y) > 10000 || Math.abs(z) > 10000) return null;
        return new Actor(id, x, y, z);
    }

    static final class Actor {
        final int id;
        final float x, y, z;
        Actor(int id, float x, float y, float z) {
            this.id = id;
            this.x = x;
            this.y = y;
            this.z = z;
        }
    }

    private static final class ActorProcess {
        final int id, entity, process;
        ActorProcess(int id, int entity, int process) {
            this.id = id;
            this.entity = entity;
            this.process = process;
        }
    }

    private String sceneName(int next) throws IOException {
        if (next < 0x143000 || next > 0x156000 || (next & 3) != 0) return null;
        if (next != symbol || !pointer(stringPointer, 32))
            stringPointer = word(memory.readMany(new int[]{next + SYMBOL_NAMES}, new int[]{4})[0], 0);
        if (!pointer(stringPointer, 32)) return null;
        byte[] name = memory.readMany(new int[]{stringPointer}, new int[]{32})[0];
        int count = word(name, 0);
        if (count < 1 || count > 26 || name[4 + count] != 0) return null;
        for (int i = 4; i < 4 + count; i++) {
            int c = name[i];
            if (!(c >= 'a' && c <= 'z') && !(c >= '0' && c <= '9')) return null;
        }
        return new String(name, 4, count, java.nio.charset.StandardCharsets.US_ASCII);
    }

    private static int address(int address, int length) {
        return pointer(address - 4, length) ? address - 4 : 0;
    }

    private static int length(int address, int length) {
        return pointer(address - 4, length) ? length : 1;
    }

    private static boolean pointer(int address, int length) {
        return address >= 0x100000 && address <= RAM_SIZE - length && (address & 3) == 0;
    }

    private static boolean typed(byte[] data, int symbol) {
        return hasType(data, typeValue(symbol));
    }

    private static boolean hasType(byte[] data, int type) {
        return data.length >= 4 && word(data, 0) == type;
    }

    private static int typeValue(int symbol) {
        switch (symbol) {
            case TARGET_TYPE: return 0x66c224;
            case GAME_TYPE: return 0x642ef4;
            case LEVEL_TYPE: return 0x2ae404;
            case PERM_TYPE: return 0x6784f4;
            default: throw new IllegalArgumentException("Unknown native type");
        }
    }

    private static int word(byte[] data, int offset) {
        return (data[offset] & 255) | ((data[offset + 1] & 255) << 8)
                | ((data[offset + 2] & 255) << 16) | (data[offset + 3] << 24);
    }

    private static float number(byte[] data, int offset) {
        return Float.intBitsToFloat(word(data, offset));
    }

    public void reset() {
        signatureAt = taskFlagsAt = nextMoodRead = 0;
        skeleton = moodContext = animationGroup = clockReference = clockProcess = 0;
        clockHour = Float.NaN;
        animationName = null;
        light = 0xffffff;
        taskFlags = null;
        target = game = control = level = tasks = perm = symbol = stringPointer = 0;
        scene = null;
        orbTotal = -1;
        orbActorTable = 0;
        lastOrbs = null;
    }

    public static final class Frame {
        public final String scene;
        public final float x, y, z, cameraYaw, facingYaw;
        private final int[] orbs;
        private final byte[] taskFlags;
        final int totalOrbs, level, actorTable, particleTicks, light;
        final Pose pose;

        Frame(String scene, float x, float y, float z, int[] orbs, byte[] taskFlags, int totalOrbs, int level, int actorTable) {
            this(scene, x, y, z, orbs, taskFlags, totalOrbs, level, actorTable, Float.NaN);
        }

        Frame(String scene, float x, float y, float z, int[] orbs, byte[] taskFlags, int totalOrbs, int level,
                int actorTable, float cameraYaw) {
            this(scene, x, y, z, orbs, taskFlags, totalOrbs, level, actorTable, cameraYaw, -1);
        }

        Frame(String scene, float x, float y, float z, int[] orbs, byte[] taskFlags, int totalOrbs, int level,
                int actorTable, float cameraYaw, int particleTicks) {
            this(scene, x, y, z, orbs, taskFlags, totalOrbs, level, actorTable, cameraYaw, particleTicks, null, 0xffffff);
        }

        Frame(String scene, float x, float y, float z, int[] orbs, byte[] taskFlags, int totalOrbs, int level,
                int actorTable, float cameraYaw, int particleTicks, Pose pose, int light) {
            this(scene, x, y, z, orbs, taskFlags, totalOrbs, level, actorTable, cameraYaw, particleTicks, pose, light, Float.NaN);
        }

        Frame(String scene, float x, float y, float z, int[] orbs, byte[] taskFlags, int totalOrbs, int level,
                int actorTable, float cameraYaw, int particleTicks, Pose pose, int light, float facingYaw) {
            this.scene = scene;
            this.facingYaw = facingYaw;
            this.pose = pose;
            this.light = light;
            this.particleTicks = particleTicks;
            this.cameraYaw = cameraYaw;
            this.x = x;
            this.y = y;
            this.z = z;
            this.orbs = orbs;
            this.taskFlags = taskFlags;
            this.totalOrbs = totalOrbs;
            this.level = level;
            this.actorTable = actorTable;
        }

        public int orbCount(int region) {
            return orbs[region];
        }

        public int cell(int task) {
            return taskFlags == null || task < 2 || task >= TASKS ? -1
                    : taskFlags[16 + task * 16 + 9] & 1;
        }

        public int flies(int task) {
            return taskFlags == null || task < 2 || task >= TASKS ? -1
                    : taskFlags[16 + task * 16 + 1] & 127;
        }
    }
}
