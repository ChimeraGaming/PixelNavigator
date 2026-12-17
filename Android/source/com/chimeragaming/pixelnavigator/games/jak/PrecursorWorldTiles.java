package com.chimeragaming.pixelnavigator.games.jak;

import android.app.ActivityManager;
import android.content.Context;
import android.graphics.Bitmap;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.util.Log;
import android.util.LruCache;
import java.io.IOException;
import java.util.Collections;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

/** Loads visible terrain images in draw order. All cache access is on the UI thread. */
final class PrecursorWorldTiles {
    private static final int MAX_SAMPLE = 16;
    private static final int MEBIBYTE = 1024 * 1024;
    private static final ExecutorService DECODER = Executors.newSingleThreadExecutor(task -> {
        Thread thread = new Thread(() -> {
            Process.setThreadPriority(Process.THREAD_PRIORITY_BACKGROUND);
            task.run();
        }, "Precursor terrain tiles");
        thread.setDaemon(true);
        return thread;
    });

    interface Loader {
        Bitmap load(String id, int sample) throws IOException;
    }

    private static final class Key {
        final String id;
        final int sample;

        Key(String id, int sample) {
            this.id = id;
            this.sample = sample;
        }

        @Override public boolean equals(Object other) {
            if (!(other instanceof Key)) return false;
            Key key = (Key) other;
            return sample == key.sample && id.equals(key.id);
        }

        @Override public int hashCode() {
            return id.hashCode() * 31 + sample;
        }
    }

    private final Handler main = new Handler(Looper.getMainLooper());
    private final Runnable redraw;
    private final Loader loader;
    private final LruCache<Key, Bitmap> cache;
    private final Set<Key> attempted = new HashSet<>();
    private final Set<Key> failed = new HashSet<>();
    private volatile Set<Key> desired = Collections.emptySet();
    private Future<?> loading;
    private boolean closed;

    PrecursorWorldTiles(Context context, Runnable redraw, Loader loader) {
        this.redraw = redraw;
        this.loader = loader;
        ActivityManager activity = context.getSystemService(ActivityManager.class);
        int memoryClass = activity == null ? 256 : activity.getMemoryClass();
        int budget = Math.min(48, Math.max(16, memoryClass / 8)) * MEBIBYTE;
        cache = new LruCache<Key, Bitmap>(budget) {
            @Override protected int sizeOf(Key key, Bitmap bitmap) {
                return bitmap.getAllocationByteCount();
            }
        };
    }

    Bitmap get(String id, int sample) {
        for (int candidate = sample; candidate > 0 && candidate <= MAX_SAMPLE; candidate *= 2) {
            Bitmap ready = cache.get(new Key(id, candidate));
            if (ready != null) return ready;
        }
        for (int candidate = sample / 2; candidate > 0; candidate /= 2) {
            Bitmap ready = cache.get(new Key(id, candidate));
            if (ready != null) return ready;
        }
        return null;
    }

    void request(Map<String, Integer> samples) {
        if (closed) return;
        Set<Key> next = new LinkedHashSet<>();
        for (Map.Entry<String, Integer> entry : samples.entrySet()) {
            int sample = entry.getValue();
            if (sample > 0 && sample <= MAX_SAMPLE) next.add(new Key(entry.getKey(), sample));
        }
        if (desired.equals(next)) return;
        desired = next;
        // Retry evicted tiles when the visible group changes. Each group gets one pass.
        attempted.clear();
        loadNext();
    }

    private void loadNext() {
        if (closed || loading != null) return;
        for (Key key : desired) {
            if (attempted.contains(key) || failed.contains(key) || cache.get(key) != null) continue;
            attempted.add(key);
            loading = DECODER.submit(() -> decode(key));
            break;
        }
    }

    private void decode(Key key) {
        Bitmap bitmap = null;
        boolean failedToDecode = false;
        if (desired.contains(key)) {
            try {
                bitmap = loader.load(key.id, key.sample);
                failedToDecode = bitmap == null;
            } catch (IOException | RuntimeException | OutOfMemoryError unavailable) {
                Log.w("PrecursorMap", "Could not decode terrain tile " + key.id, unavailable);
                failedToDecode = true;
            }
        }
        Bitmap result = bitmap;
        boolean unavailable = failedToDecode;
        main.post(() -> complete(key, result, unavailable));
    }

    private void complete(Key key, Bitmap bitmap, boolean unavailable) {
        loading = null;
        if (bitmap != null) {
            if (bitmap.getAllocationByteCount() > cache.maxSize()) {
                failed.add(key);
                bitmap.recycle();
            } else if (!closed && desired.contains(key)) {
                cache.put(key, bitmap);
                redraw.run();
            } else {
                bitmap.recycle();
            }
        } else if (unavailable) {
            failed.add(key);
        } else {
            attempted.remove(key);
        }
        loadNext();
    }

    void close() {
        closed = true;
        desired = Collections.emptySet();
        if (loading != null) loading.cancel(true);
        loading = null;
        cache.evictAll();
    }
}
