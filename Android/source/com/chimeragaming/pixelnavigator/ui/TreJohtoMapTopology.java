package com.chimeragaming.pixelnavigator.ui;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/** Border geometry from the ROM's map connections. Warps are portals, not seams. */
public final class TreJohtoMapTopology {
    public static final class Placement {
        public final int group;
        public final int map;
        public final int width;
        public final int height;
        public final int x;
        public final int y;
        public final int component;

        Placement(int group, int map, int width, int height, int x, int y, int component) {
            this.group = group;
            this.map = map;
            this.width = width;
            this.height = height;
            this.x = x;
            this.y = y;
            this.component = component;
        }
    }

    private static final class MapSize {
        final int width;
        final int height;
        MapSize(int width, int height) { this.width = width; this.height = height; }
    }

    private static final class Link {
        final int source;
        final int target;
        final String direction;
        final int offset;
        Link(int source, int target, String direction, int offset) {
            this.source = source;
            this.target = target;
            this.direction = direction;
            this.offset = offset;
        }
    }

    private final TreeMap<Integer, MapSize> sizes = new TreeMap<>();
    private final Map<Integer, List<Link>> links = new HashMap<>();
    private final Map<Integer, List<Integer>> warps = new HashMap<>();
    private final Map<Integer, Placement> placements = new HashMap<>();
    private final Map<Integer, List<Placement>> components = new HashMap<>();
    private int inconsistentConnections;

    public static int key(int group, int map) {
        return (group << 16) | map;
    }

    public void addMap(int group, int map, int width, int height) {
        if (width < 1 || height < 1 || width > 256 || height > 256) {
            throw new IllegalArgumentException("Invalid native map dimensions");
        }
        sizes.put(key(group, map), new MapSize(width, height));
    }

    public void addConnection(int group, int map, String direction, int offset,
                              int otherGroup, int otherMap) {
        int source = key(group, map);
        int target = key(otherGroup, otherMap);
        if (!"north".equals(direction) && !"south".equals(direction)
                && !"east".equals(direction) && !"west".equals(direction)) {
            return; // Dive and emerge do not share a planar border.
        }
        links.computeIfAbsent(source, unused -> new ArrayList<>())
                .add(new Link(source, target, direction, offset));
        // Make one-way ROM connections traversable from either map. The reverse
        // placement is derived from the same edge, not guessed from a warp.
        links.computeIfAbsent(target, unused -> new ArrayList<>())
                .add(new Link(target, source, reverse(direction), -offset));
    }

    public void addWarp(int group, int map, int otherGroup, int otherMap) {
        warps.computeIfAbsent(key(group, map), unused -> new ArrayList<>())
                .add(key(otherGroup, otherMap));
    }

    public boolean hasWarp(int group, int map, int otherGroup, int otherMap) {
        List<Integer> targets = warps.get(key(group, map));
        return targets != null && targets.contains(key(otherGroup, otherMap));
    }

    public void build() {
        placements.clear();
        components.clear();
        inconsistentConnections = 0;
        for (Map.Entry<Integer, MapSize> entry : sizes.entrySet()) {
            int first = entry.getKey();
            if (placements.containsKey(first)) continue;
            ArrayDeque<Integer> queue = new ArrayDeque<>();
            ArrayList<Placement> members = new ArrayList<>();
            MapSize firstSize = entry.getValue();
            placements.put(first, placement(first, firstSize, 0, 0, first));
            queue.add(first);
            while (!queue.isEmpty()) {
                int source = queue.removeFirst();
                Placement from = placements.get(source);
                for (Link link : links.getOrDefault(source, Collections.emptyList())) {
                    MapSize targetSize = sizes.get(link.target);
                    if (targetSize == null) continue;
                    int x = from.x;
                    int y = from.y;
                    switch (link.direction) {
                        case "east": x += from.width; y += link.offset; break;
                        case "west": x -= targetSize.width; y += link.offset; break;
                        case "south": x += link.offset; y += from.height; break;
                        case "north": x += link.offset; y -= targetSize.height; break;
                        default: continue;
                    }
                    Placement existing = placements.get(link.target);
                    if (existing == null) {
                        placements.put(link.target,
                                placement(link.target, targetSize, x, y, first));
                        queue.addLast(link.target);
                    } else if (existing.component == first && (existing.x != x || existing.y != y)) {
                        inconsistentConnections++;
                    }
                }
            }
            for (Placement placed : placements.values()) {
                if (placed.component == first) members.add(placed);
            }
            components.put(first, Collections.unmodifiableList(members));
        }
    }

    public Placement placement(int group, int map) {
        return placements.get(key(group, map));
    }

    public Collection<Placement> component(int group, int map) {
        Placement placed = placement(group, map);
        if (placed == null) return Collections.emptyList();
        return components.get(placed.component);
    }

    public int inconsistentConnectionCount() { return inconsistentConnections; }

    private static Placement placement(int key, MapSize size, int x, int y, int component) {
        return new Placement(key >>> 16, key & 0xffff, size.width, size.height, x, y, component);
    }

    private static String reverse(String direction) {
        switch (direction) {
            case "east": return "west";
            case "west": return "east";
            case "north": return "south";
            default: return "north";
        }
    }
}
