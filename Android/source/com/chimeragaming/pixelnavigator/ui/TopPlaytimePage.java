package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.lang.reflect.Method;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/** Playtime table for the wide top screen. The bottom screen has its own page. */
public final class TopPlaytimePage {
    private static final int WHITE = Color.rgb(234, 242, 251);
    private static final int MUTED = Color.rgb(158, 184, 208);
    private static final int BLUE = Color.rgb(61, 177, 255);
    private static final int LINE = Color.rgb(30, 70, 98);
    private static final int PAGE_SIZE = 7;
    private static final String[] SORTS = { "Playtime", "Title", "Last Played", "Times Played" };

    private TopPlaytimePage() {}

    static final class Game {
        String id, title, system;
        int art;
        long time, last, launches;
    }

    private static final class State {
        Activity activity;
        List<Game> games;
        List<String> systems;
        LinearLayout rows;
        TextView systemButton, sortButton, range, pageNumber;
        int systemIndex, sortIndex, page;
        String query = "";
    }

    private static int dp(Activity activity, int size) {
        return Math.round(size * activity.getResources().getDisplayMetrics().density);
    }

    private static TextView text(Activity activity, String value, int size, int color) {
        TextView view = new TextView(activity);
        view.setText(value);
        view.setTextSize(size);
        view.setTextColor(color);
        view.setGravity(Gravity.CENTER_VERTICAL);
        view.setSingleLine(true);
        view.setEllipsize(TextUtils.TruncateAt.END);
        return view;
    }

    private static View line(Activity activity) {
        View view = new View(activity);
        view.setBackgroundColor(LINE);
        return view;
    }

    private static GradientDrawable box(Activity activity, int fill) {
        GradientDrawable box = new GradientDrawable();
        box.setColor(fill);
        box.setStroke(dp(activity, 1), LINE);
        box.setCornerRadius(dp(activity, 4));
        return box;
    }

    static List<Game> load(Activity activity) {
        List<Game> result = new ArrayList<>();
        try {
            Class<?> registry = Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");
            Object instance = registry.getField("INSTANCE").get(null);
            List<?> profiles = (List<?>) registry.getMethod("getGames").invoke(instance);
            GamePlaytime.sync(activity);
            for (Object profile : profiles) {
                Class<?> type = profile.getClass();
                Game game = new Game();
                game.id = (String) type.getMethod("getId").invoke(profile);
                game.title = (String) type.getMethod("getDisplayName").invoke(profile);
                game.system = (String) type.getMethod("getSystemId").invoke(profile);
                game.art = (Integer) type.getMethod("getArtworkRes").invoke(profile);
                game.time = GamePlaytime.total(activity, game.id);
                game.last = GamePlaytime.lastLaunch(activity, game.id);
                game.launches = GamePlaytime.launchCount(activity, game.id);
                if (game.time > 0) result.add(game);
            }
        } catch (Exception ignored) { }
        return result;
    }

    static String systemName(String id) {
        if (id == null) return "Unknown";
        if (id.equalsIgnoreCase("nes") || id.equalsIgnoreCase("famicom")) return "Nintendo Entertainment System";
        if (id.equalsIgnoreCase("gba") || id.equalsIgnoreCase("game_boy_advance")) return "Game Boy Advance";
        if (id.equalsIgnoreCase("game_boy") || id.equalsIgnoreCase("game_boy_color")
                || id.equalsIgnoreCase("gb") || id.equalsIgnoreCase("gbc")) return "Game Boy / Game Boy Color";
        if (id.equalsIgnoreCase("ps1") || id.equalsIgnoreCase("playstation")) return "PlayStation";
        if (id.equalsIgnoreCase("ps2") || id.equalsIgnoreCase("playstation_2")) return "PlayStation 2";
        return id.replace('_', ' ');
    }

    private static String lastPlayed(long time) {
        if (time <= 0) return "-";
        return new SimpleDateFormat("MMM d, yyyy  h:mm a", Locale.getDefault()).format(new Date(time));
    }

    private static LinearLayout cell(Activity activity, View content, float weight, boolean edge) {
        LinearLayout cell = new LinearLayout(activity);
        cell.setGravity(Gravity.CENTER_VERTICAL);
        cell.setPadding(dp(activity, 8), 0, dp(activity, 7), 0);
        cell.addView(content, new LinearLayout.LayoutParams(-1, -1));
        if (edge) cell.setBackground(box(activity, Color.TRANSPARENT));
        return cell;
    }

    private static void addCell(Activity activity, LinearLayout row, View content, float weight) {
        row.addView(cell(activity, content, weight, false), new LinearLayout.LayoutParams(0, -1, weight));
        row.addView(line(activity), new LinearLayout.LayoutParams(dp(activity, 1), -1));
    }

    private static void addLastCell(Activity activity, LinearLayout row, View content, float weight) {
        row.addView(cell(activity, content, weight, false), new LinearLayout.LayoutParams(0, -1, weight));
    }

    private static TextView button(Activity activity, String title) {
        TextView button = text(activity, title, 12, WHITE);
        button.setGravity(Gravity.CENTER);
        button.setBackground(box(activity, Color.rgb(5, 21, 36)));
        button.setPadding(dp(activity, 8), 0, dp(activity, 8), 0);
        return button;
    }

    private static TextView headerCell(State state, String title, int sort) {
        TextView header = text(state.activity, title, 12, state.sortIndex == sort ? BLUE : WHITE);
        if (sort >= 0) header.setOnClickListener(view -> {
            state.sortIndex = sort;
            state.sortButton.setText("Sort by " + SORTS[sort] + " \u25be");
            state.page = 0;
            render(state);
        });
        return header;
    }

    private static LinearLayout header(State state) {
        Activity activity = state.activity;
        LinearLayout row = new LinearLayout(activity);
        row.setBackgroundColor(Color.rgb(8, 31, 51));
        addCell(activity, row, headerCell(state, "#", -1), .45f);
        addCell(activity, row, headerCell(state, "Title", 1), 3.2f);
        addCell(activity, row, headerCell(state, "System", -1), 2.2f);
        addCell(activity, row, headerCell(state, "Playtime", 0), 1.55f);
        addCell(activity, row, headerCell(state, "Last Played", 2), 2.2f);
        addLastCell(activity, row, headerCell(state, "Times Played", 3), 1.25f);
        return row;
    }

    private static LinearLayout titleCell(Activity activity, Game game) {
        LinearLayout title = new LinearLayout(activity);
        title.setGravity(Gravity.CENTER_VERTICAL);
        ImageView cover = new ImageView(activity);
        cover.setImageResource(game.art);
        cover.setScaleType(ImageView.ScaleType.FIT_CENTER);
        title.addView(GameCoverView.wrap(activity, cover, game.id, game.title),
                new LinearLayout.LayoutParams(dp(activity, 29), dp(activity, 29)));
        TextView name = text(activity, game.title, 11, WHITE);
        name.setPadding(dp(activity, 9), 0, 0, 0);
        title.addView(name, new LinearLayout.LayoutParams(0, -1, 1));
        return title;
    }

    private static LinearLayout gameRow(Activity activity, Game game, int rank, boolean alternate) {
        LinearLayout row = new LinearLayout(activity);
        row.setBackgroundColor(alternate ? Color.rgb(4, 18, 31) : Color.rgb(2, 13, 24));
        addCell(activity, row, text(activity, String.valueOf(rank), 11, WHITE), .45f);
        addCell(activity, row, titleCell(activity, game), 3.2f);
        addCell(activity, row, text(activity, systemName(game.system), 11, MUTED), 2.2f);
        TextView duration = text(activity, GamePlaytime.compactDuration(game.time), 11, WHITE);
        duration.setContentDescription(GamePlaytime.readableDuration(game.time));
        addCell(activity, row, duration, 1.55f);
        addCell(activity, row, text(activity, lastPlayed(game.last), 11, MUTED), 2.2f);
        String launches = game.launches > 0 ? String.valueOf(game.launches) : game.last > 0 ? "-" : "0";
        addLastCell(activity, row, text(activity, launches, 11, WHITE), 1.25f);
        return row;
    }

    private static void render(State state) {
        List<Game> filtered = new ArrayList<>();
        String match = state.query.toLowerCase(Locale.ROOT).trim();
        for (Game game : state.games) {
            if (state.systemIndex > 0 && !systemName(game.system).equals(state.systems.get(state.systemIndex))) continue;
            if (!game.title.toLowerCase(Locale.ROOT).contains(match)) continue;
            filtered.add(game);
        }
        Collections.sort(filtered, new Comparator<Game>() {
            @Override public int compare(Game a, Game b) {
                int order;
                switch (state.sortIndex) {
                    case 1: order = a.title.compareToIgnoreCase(b.title); break;
                    case 2: order = Long.compare(b.last, a.last); break;
                    case 3: order = Long.compare(b.launches, a.launches); break;
                    default: order = Long.compare(b.time, a.time); break;
                }
                return order != 0 ? order : a.title.compareToIgnoreCase(b.title);
            }
        });
        int pages = Math.max(1, (filtered.size() + PAGE_SIZE - 1) / PAGE_SIZE);
        state.page = Math.min(state.page, pages - 1);
        state.rows.removeAllViews();
        int first = state.page * PAGE_SIZE;
        int visible = Math.min(PAGE_SIZE, filtered.size() - first);
        for (int i = 0; i < visible; i++) {
            int index = first + i;
            View row = gameRow(state.activity, filtered.get(index), index + 1, i % 2 == 1);
            state.rows.addView(row, new LinearLayout.LayoutParams(-1, dp(state.activity, 34)));
            state.rows.addView(line(state.activity), new LinearLayout.LayoutParams(-1, dp(state.activity, 1)));
        }
        state.range.setText(filtered.isEmpty() ? "Showing 0 games" : "Showing " + (first + 1) + " - "
                + Math.min(first + PAGE_SIZE, filtered.size()) + " of " + filtered.size() + " games");
        state.pageNumber.setText(String.valueOf(state.page + 1));
    }

    public static void show(final Activity activity, final LinearLayout body) {
        State state = new State();
        state.activity = activity;
        state.games = load(activity);
        state.systems = new ArrayList<>();
        state.systems.add("All Systems");
        for (Game game : state.games) {
            String system = systemName(game.system);
            if (!state.systems.contains(system)) state.systems.add(system);
        }
        Collections.sort(state.systems.subList(1, state.systems.size()));
        ViewParent container = body.getParent();
        if (container instanceof ScrollView && container.getParent() instanceof ViewGroup) {
            ScrollView scroll = (ScrollView) container;
            ViewGroup shell = (ViewGroup) scroll.getParent();
            int position = shell.indexOfChild(scroll);
            ViewGroup.LayoutParams layout = scroll.getLayoutParams();
            scroll.removeView(body);
            shell.removeView(scroll);
            shell.addView(body, position, layout);
        }
        body.removeAllViews();
        LinearLayout page = new LinearLayout(activity);
        page.setOrientation(LinearLayout.VERTICAL);
        page.setPadding(dp(activity, 24), dp(activity, 10), dp(activity, 24), dp(activity, 12));
        page.setFocusableInTouchMode(true);
        body.addView(page, new LinearLayout.LayoutParams(-1, -1));

        LinearLayout toolbar = new LinearLayout(activity);
        toolbar.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout heading = new LinearLayout(activity);
        heading.setOrientation(LinearLayout.VERTICAL);
        TextView back = text(activity, ShellHeader.listTheme(activity) ? "Back to Games" : ShellHeader.familiesTheme(activity)
                ? "Back to Game Families" : "Back to Systems", 11, BLUE);
        back.setOnClickListener(view -> {
            try {
                Method method = activity.getClass().getDeclaredMethod("showSystems");
                method.setAccessible(true);
                body.removeAllViews();
                method.invoke(activity);
            } catch (Exception ignored) { }
        });
        heading.addView(back);
        TextView title = text(activity, "PLAYTIME", 22, WHITE);
        title.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        heading.addView(title);
        heading.addView(text(activity, "ON THIS DEVICE", 10, MUTED));
        toolbar.addView(heading, new LinearLayout.LayoutParams(0, -1, 2.5f));

        EditText search = new EditText(activity);
        search.setSingleLine(true);
        search.setTextSize(12);
        search.setTextColor(WHITE);
        search.setHintTextColor(MUTED);
        search.setHint("Search games...");
        search.setBackground(box(activity, Color.rgb(5, 21, 36)));
        search.setPadding(dp(activity, 10), 0, dp(activity, 10), 0);
        LinearLayout.LayoutParams searchParams = new LinearLayout.LayoutParams(0, dp(activity, 34), 1.6f);
        searchParams.setMargins(dp(activity, 6), 0, dp(activity, 6), 0);
        toolbar.addView(search, searchParams);
        search.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) { }
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {
                state.query = s.toString(); state.page = 0; render(state);
            }
            @Override public void afterTextChanged(Editable s) { }
        });

        state.systemButton = button(activity, "All Systems \u25be");
        LinearLayout.LayoutParams systemParams = new LinearLayout.LayoutParams(0, dp(activity, 34), 1.1f);
        systemParams.setMargins(0, 0, dp(activity, 6), 0);
        toolbar.addView(state.systemButton, systemParams);
        state.systemButton.setOnClickListener(view -> DarkDropdown.show(activity, state.systemButton,
                state.systems.toArray(new String[0]), state.systemIndex, index -> {
                    state.systemIndex = index;
                    state.systemButton.setText(state.systems.get(index) + " \u25be");
                    state.page = 0; render(state);
                }));
        state.sortButton = button(activity, "Sort by Playtime \u25be");
        LinearLayout.LayoutParams sortParams = new LinearLayout.LayoutParams(0, dp(activity, 34), 1.4f);
        sortParams.setMargins(0, 0, dp(activity, 8), 0);
        toolbar.addView(state.sortButton, sortParams);
        state.sortButton.setOnClickListener(view -> DarkDropdown.show(activity, state.sortButton, SORTS,
                state.sortIndex, index -> {
                    state.sortIndex = index;
                    state.sortButton.setText("Sort by " + SORTS[index] + " \u25be");
                    state.page = 0; render(state);
                }));

        long total = 0;
        int played = 0;
        for (Game game : state.games) { total += game.time; if (game.time > 0) played++; }
        LinearLayout summary = new LinearLayout(activity);
        summary.setOrientation(LinearLayout.VERTICAL);
        summary.setPadding(dp(activity, 12), 0, 0, 0);
        summary.addView(text(activity, "Total Playtime", 10, MUTED));
        TextView totalTime = text(activity, GamePlaytime.compactDuration(total), 16, BLUE);
        totalTime.setContentDescription(GamePlaytime.readableDuration(total));
        summary.addView(totalTime);
        summary.addView(text(activity, played + " Games", 10, MUTED));
        toolbar.addView(summary, new LinearLayout.LayoutParams(0, -2, 1.5f));
        page.addView(toolbar, new LinearLayout.LayoutParams(-1, dp(activity, 60)));

        LinearLayout table = new LinearLayout(activity);
        table.setOrientation(LinearLayout.VERTICAL);
        table.addView(header(state), new LinearLayout.LayoutParams(-1, dp(activity, 28)));
        table.addView(line(activity), new LinearLayout.LayoutParams(-1, dp(activity, 1)));
        state.rows = new LinearLayout(activity);
        state.rows.setOrientation(LinearLayout.VERTICAL);
        table.addView(state.rows);
        page.addView(table, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout footer = new LinearLayout(activity);
        footer.setGravity(Gravity.CENTER_VERTICAL);
        state.range = text(activity, "", 11, MUTED);
        footer.addView(state.range, new LinearLayout.LayoutParams(0, -1, 1));
        TextView previous = button(activity, "<");
        footer.addView(previous, new LinearLayout.LayoutParams(dp(activity, 30), dp(activity, 28)));
        state.pageNumber = button(activity, "1");
        LinearLayout.LayoutParams pageParams = new LinearLayout.LayoutParams(dp(activity, 30), dp(activity, 28));
        pageParams.setMargins(dp(activity, 6), 0, dp(activity, 6), 0);
        footer.addView(state.pageNumber, pageParams);
        TextView next = button(activity, ">");
        footer.addView(next, new LinearLayout.LayoutParams(dp(activity, 30), dp(activity, 28)));
        previous.setOnClickListener(view -> { if (state.page > 0) { state.page--; render(state); } });
        next.setOnClickListener(view -> { state.page++; render(state); });
        LinearLayout.LayoutParams footerParams = new LinearLayout.LayoutParams(-1, dp(activity, 30));
        footerParams.setMargins(0, dp(activity, 7), 0, 0);
        page.addView(footer, footerParams);
        page.requestFocus();
        render(state);
    }
}
