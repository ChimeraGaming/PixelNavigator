package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Typeface;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

public final class PlaytimeLeaderboard {
    private static final int BLUE = Color.rgb(61, 177, 255);
    private static final int MUTED = Color.rgb(148, 172, 195);
    private static final int WHITE = Color.rgb(236, 243, 251);
    private static final int PURPLE = Color.rgb(176, 120, 255);

    private PlaytimeLeaderboard() {}

    private static final class Entry {
        String name;
        String id;
        int artwork;
        long time;
        Object profile;
    }

    private static int dp(Activity activity, int amount) {
        return Math.round(amount * activity.getResources().getDisplayMetrics().density);
    }

    private static String value(Object object, String method) throws Exception {
        return (String) object.getClass().getMethod(method).invoke(object);
    }

    private static List<Entry> entries(Activity activity) {
        List<Entry> entries = new ArrayList<>();
        try {
            Class<?> registry = Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");
            Object instance = registry.getField("INSTANCE").get(null);
            List<?> games = (List<?>) registry.getMethod("getGames").invoke(instance);
            GamePlaytime.sync(activity);
            for (Object game : games) {
                Entry entry = new Entry();
                entry.name = value(game, "getDisplayName");
                entry.id = value(game, "getId");
                entry.artwork = (Integer) game.getClass().getMethod("getArtworkRes").invoke(game);
                entry.time = GamePlaytime.total(activity, entry.id);
                entry.profile = game;
                if (entry.time > 0) entries.add(entry);
            }
        } catch (Exception ignored) {
            return entries;
        }
        Collections.sort(entries, new Comparator<Entry>() {
            @Override public int compare(Entry a, Entry b) {
                return Long.compare(b.time, a.time);
            }
        });
        return entries;
    }

    private static Entry recent(Activity activity) {
        try {
            Class<?> registry = Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");
            Object instance = registry.getField("INSTANCE").get(null);
            List<?> games = (List<?>) registry.getMethod("getGames").invoke(instance);
            Entry latest = null;
            long newest = 0;
            for (Object game : games) {
                String id = value(game, "getId");
                long launched = GamePlaytime.lastLaunch(activity, id);
                if (launched <= newest) continue;
                Entry entry = new Entry();
                entry.name = value(game, "getDisplayName");
                entry.id = id;
                entry.artwork = (Integer) game.getClass().getMethod("getArtworkRes").invoke(game);
                entry.profile = game;
                latest = entry;
                newest = launched;
            }
            return latest;
        } catch (Exception ignored) {
            return null;
        }
    }

    private static TextView label(Activity activity, String value, int size, int color) {
        TextView label = new TextView(activity);
        label.setText(value);
        label.setTextSize(size);
        label.setTextColor(color);
        return label;
    }

    private static View rule(Activity activity) {
        View rule = new View(activity);
        rule.setBackgroundColor(Color.rgb(23, 102, 139));
        return rule;
    }

    private static LinearLayout column(Activity activity) {
        LinearLayout layout = new LinearLayout(activity);
        layout.setOrientation(LinearLayout.VERTICAL);
        return layout;
    }

    static Bitmap medal(Activity activity, int rank) {
        int resource = activity.getResources().getIdentifier("playtime_medals", "drawable", activity.getPackageName());
        if (resource == 0) return null;
        Bitmap source = BitmapFactory.decodeResource(activity.getResources(), resource);
        if (source == null) return null;
        int left = source.getWidth() * rank / 3;
        int right = source.getWidth() * (rank + 1) / 3;
        Bitmap crop = Bitmap.createBitmap(source, left, 0, right - left, source.getHeight()).copy(Bitmap.Config.ARGB_8888, true);
        int[] pixels = new int[crop.getWidth() * crop.getHeight()];
        crop.getPixels(pixels, 0, crop.getWidth(), 0, 0, crop.getWidth(), crop.getHeight());
        for (int i = 0; i < pixels.length; i++) {
            int color = pixels[i];
            int lowest = Math.min(Color.red(color), Math.min(Color.green(color), Color.blue(color)));
            if (lowest > 245) pixels[i] = Color.TRANSPARENT;
        }
        crop.setPixels(pixels, 0, crop.getWidth(), 0, 0, crop.getWidth(), crop.getHeight());
        source.recycle();
        return crop;
    }

    private static View ranked(Activity activity, Entry entry, int rank, boolean compact) {
        LinearLayout item = column(activity);
        item.setGravity(android.view.Gravity.CENTER_HORIZONTAL);
        int art = dp(activity, compact ? 125 : 145);
        Bitmap medal = medal(activity, rank);
        if (!compact) {
            LinearLayout.LayoutParams badgeSize = new LinearLayout.LayoutParams(dp(activity, 24), dp(activity, 25));
            badgeSize.bottomMargin = dp(activity, 10);
            if (medal == null) {
                item.addView(new View(activity), badgeSize);
            } else {
                ImageView badge = new ImageView(activity);
                badge.setImageBitmap(medal);
                item.addView(badge, badgeSize);
            }
        }
        if (entry == null) {
            item.addView(new View(activity), new LinearLayout.LayoutParams(art, art));
            if (compact) {
                TextView empty = label(activity, "No playtime yet", 10, MUTED);
                empty.setGravity(android.view.Gravity.CENTER);
                item.addView(empty);
            }
        } else {
            ImageView cover = new ImageView(activity);
            cover.setImageResource(entry.artwork);
            cover.setScaleType(ImageView.ScaleType.FIT_CENTER);
            item.addView(GameCoverView.wrap(activity, cover, entry.id, entry.name),
                    new LinearLayout.LayoutParams(art, art));
        }
        LinearLayout footer = new LinearLayout(activity);
        footer.setOrientation(compact ? LinearLayout.VERTICAL : LinearLayout.HORIZONTAL);
        footer.setGravity(android.view.Gravity.CENTER);
        if (compact && medal != null) {
            ImageView badge = new ImageView(activity);
            badge.setImageBitmap(medal);
            footer.addView(badge, new LinearLayout.LayoutParams(dp(activity, 24), dp(activity, 25)));
        }
        TextView time = label(activity, entry == null ? "" : GamePlaytime.readableDuration(entry.time),
                12, BLUE);
        time.setGravity(android.view.Gravity.CENTER);
        if (compact) {
            time.setMaxWidth(art);
        }
        footer.addView(time);
        item.addView(footer, new LinearLayout.LayoutParams(-1, -2));
        return item;
    }

    private static LinearLayout rankedRow(Activity activity, List<Entry> entries, boolean bottom) {
        LinearLayout row = new LinearLayout(activity);
        row.setPadding(0, bottom ? dp(activity, 10) : 0, 0, 0);
        for (int i = 0; i < 3; i++) {
            row.addView(ranked(activity, i < entries.size() ? entries.get(i) : null, i, bottom),
                    new LinearLayout.LayoutParams(0, -2, 1));
        }
        return row;
    }

    private static View bottomPreview(Activity activity, List<Entry> entries) {
        return rankedRow(activity, entries, true);
    }

    private static View topPreview(final Activity activity, List<Entry> entries, final Entry recent) {
        LinearLayout content = new LinearLayout(activity);
        content.setGravity(android.view.Gravity.CENTER_VERTICAL);
        content.addView(rankedRow(activity, entries, false), new LinearLayout.LayoutParams(0, -2, 3));
        LinearLayout.LayoutParams divider = new LinearLayout.LayoutParams(dp(activity, 1), dp(activity, 165));
        divider.setMargins(dp(activity, 4), 0, dp(activity, 14), 0);
        content.addView(rule(activity), divider);
        LinearLayout summary = column(activity);
        summary.setGravity(android.view.Gravity.CENTER_HORIZONTAL);
        TextView recentTitle = label(activity, "RECENT", 16, PURPLE);
        recentTitle.setTypeface(Typeface.MONOSPACE, Typeface.BOLD);
        recentTitle.setGravity(android.view.Gravity.CENTER);
        summary.addView(recentTitle);
        if (recent == null) {
            summary.addView(label(activity, "No recent game", 12, MUTED));
        } else {
            ImageView image = new ImageView(activity);
            image.setImageResource(recent.artwork);
            image.setScaleType(ImageView.ScaleType.FIT_CENTER);
            View cover = GameCoverView.wrap(activity, image, recent.id, recent.name);
            cover.setContentDescription("Launch " + recent.name);
            cover.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View view) {
                    try {
                        Method launch = activity.getClass().getDeclaredMethod("launchGame", recent.profile.getClass());
                        launch.setAccessible(true);
                        launch.invoke(activity, recent.profile);
                    } catch (ReflectiveOperationException error) {
                        ErrorExplainer.show(activity, "Could not open this game", String.valueOf(error));
                    }
                }
            });
            LinearLayout.LayoutParams coverSize = new LinearLayout.LayoutParams(dp(activity, 155), dp(activity, 155));
            coverSize.topMargin = dp(activity, 8);
            summary.addView(cover, coverSize);
        }
        content.addView(summary, new LinearLayout.LayoutParams(0, -2, 1));
        return content;
    }

    public static void attach(final Activity activity, final LinearLayout body) {
        if (body == null) return;
        final List<Entry> entries = entries(activity);
        final boolean bottom = ThorScreen.bottomLayout(activity);
        final Entry recent = bottom ? null : recent(activity);
        LinearLayout section = column(activity);
        section.setPadding(dp(activity, 12), dp(activity, 10), dp(activity, 12), 0);
        LinearLayout heading = new LinearLayout(activity);
        heading.setGravity(android.view.Gravity.CENTER_VERTICAL);
        TextView title = label(activity, "MOST PLAYED", 17, WHITE);
        title.setTypeface(Typeface.MONOSPACE, Typeface.BOLD);
        heading.addView(title);
        LinearLayout.LayoutParams line = new LinearLayout.LayoutParams(0, dp(activity, 1), 1);
        line.setMargins(dp(activity, 12), 0, dp(activity, 12), 0);
        heading.addView(rule(activity), line);
        TextView more = label(activity, "VIEW PLAYTIME  >", 13, BLUE);
        heading.addView(more);
        more.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View view) { showDetails(activity, body); }
        });
        section.addView(heading);
        if (entries.isEmpty() && recent == null) {
            section.addView(label(activity, "Playtime will appear after you enable Usage Access and play a game.", 13, MUTED));
        } else {
            section.addView(bottom ? bottomPreview(activity, entries) : topPreview(activity, entries, recent));
        }
        body.addView(section);
    }

    private static void showDetails(final Activity activity, final LinearLayout body) {
        if (ThorScreen.bottomLayout(activity)) {
            BottomPlaytimePage.show(activity, body);
        } else {
            TopPlaytimePage.show(activity, body);
        }
    }
}
