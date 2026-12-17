package com.chimeragaming.pixelnavigator.ui;

import android.os.SystemClock;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

/** Follow Crown's expanded pickup flag for the Route 3 Potion. */
public final class CrownItemFix {
    private static long lastRead;
    private static boolean potionClaimed;

    private CrownItemFix() {}

    public static void refresh(Object tracker) {
        try {
            Object location = field(tracker, "location");
            if (location == null || !"749224:7493a8".equals(call(location, "getAssetKey"))) return;
            long now = SystemClock.uptimeMillis();
            if (now - lastRead >= 500) {
                lastRead = now;
                Object client = field(tracker, "client");
                byte[] flag = (byte[]) client.getClass().getMethod("read", long.class, int.class)
                        .invoke(client, 0x0203b17bL, 1);
                if (flag != null && flag.length == 1) potionClaimed = (flag[0] & 4) != 0;
            }
            if (!potionClaimed) return;
            @SuppressWarnings("unchecked") List<Object> current = (List<Object>) field(tracker, "unclaimedMapItems");
            if (current == null || current.isEmpty()) return;
            List<Object> visible = new ArrayList<>(current.size());
            for (Object item : current) {
                int localId = (Integer) call(item, "getLocalId");
                if (localId != 9) visible.add(item);
            }
            if (visible.size() != current.size()) {
                Field list = tracker.getClass().getDeclaredField("unclaimedMapItems");
                list.setAccessible(true);
                list.set(tracker, visible);
            }
        } catch (Exception unavailable) {
            // The normal item reader remains in use when the live flag is unavailable.
        }
    }

    private static Object field(Object owner, String name) throws Exception {
        Field found = owner.getClass().getDeclaredField(name);
        found.setAccessible(true);
        return found.get(owner);
    }

    private static Object call(Object owner, String name) throws Exception {
        Method method = owner.getClass().getMethod(name);
        return method.invoke(owner);
    }
}
