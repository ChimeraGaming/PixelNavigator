package com.chimeragaming.pixelnavigator.ui;

import android.os.Process;
import android.util.Log;
import android.view.Display;
import android.view.View;
import java.lang.reflect.Method;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/** One current update per display frame, without queued catch-up polls. */
public final class UnboundPollLoop implements Runnable {
    private final View view;
    private final ScheduledExecutorService worker;
    private final Method poll;
    private boolean initialized;

    private UnboundPollLoop(View view, ScheduledExecutorService worker) throws Exception {
        this.view = view;
        this.worker = worker;
        poll = view.getClass().getDeclaredMethod("poll");
        poll.setAccessible(true);
    }

    public static void start(View view, ScheduledExecutorService worker) {
        try {
            worker.execute(new UnboundPollLoop(view, worker));
        } catch (Exception error) {
            Log.e("UnboundPollLoop", "Unable to start tracker", error);
        }
    }

    @Override public void run() {
        if (worker.isShutdown()) return;
        if (!initialized) {
            Process.setThreadPriority(Process.THREAD_PRIORITY_BACKGROUND);
            initialized = true;
        }
        long start = System.nanoTime();
        float refresh = 60f;
        Display display = view.getDisplay();
        if (display != null && display.getRefreshRate() > 0f)
            refresh = Math.min(refresh, display.getRefreshRate());
        if (view.getRootView().isShown() && view.getWindowVisibility() == View.VISIBLE) {
            try {
                poll.invoke(view);
            } catch (Exception error) {
                if (!worker.isShutdown()) Log.w("UnboundPollLoop", "Tracker update failed", error);
            }
        }
        long delay = nextDelay(start, System.nanoTime(), refresh);
        if (!worker.isShutdown()) worker.schedule(this, delay, TimeUnit.NANOSECONDS);
    }

    public static long nextDelay(long start, long end, float refresh) {
        float rate = refresh > 0f ? Math.min(60f, refresh) : 60f;
        long period = (long) (1_000_000_000d/rate);
        return Math.max(1_000_000L, period - Math.max(0L, end-start));
    }
}
