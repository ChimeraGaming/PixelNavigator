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

/** Compact Playtime page for the Thor bottom screen. */
public final class BottomPlaytimePage {
    private static final int WHITE = Color.rgb(234, 242, 251);
    private static final int MUTED = Color.rgb(158, 184, 208);
    private static final int BLUE = Color.rgb(61, 177, 255);
    private static final int LINE = Color.rgb(30, 70, 98);
    private static final int PAGE_SIZE = 5;
    private static final String[] SORTS = { "Playtime", "Title", "Last Played", "Times Played" };

    private BottomPlaytimePage() {}

    private static final class State {
        Activity activity;
        List<TopPlaytimePage.Game> games;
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

    private static GradientDrawable box(Activity activity) {
        GradientDrawable box = new GradientDrawable();
        box.setColor(Color.rgb(5, 21, 36));
        box.setStroke(dp(activity, 1), LINE);
        box.setCornerRadius(dp(activity, 4));
        return box;
    }

    private static TextView button(Activity activity, String title) {
        TextView button = text(activity, title, 10, WHITE);
        button.setGravity(Gravity.CENTER);
        button.setBackground(box(activity));
        button.setPadding(dp(activity, 5), 0, dp(activity, 5), 0);
        return button;
    }

    private static String playedAt(long time) {
        if (time <= 0) return "-";
        return new SimpleDateFormat("MMM d, yyyy  h:mm a", Locale.getDefault()).format(new Date(time));
    }

    private static View gameRow(Activity activity, TopPlaytimePage.Game game, int rank, boolean alternate) {
        LinearLayout row = new LinearLayout(activity);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(activity, 6), 0, dp(activity, 6), 0);
        row.setBackgroundColor(alternate ? Color.rgb(4, 18, 31) : Color.rgb(2, 13, 24));

        TextView number = text(activity, String.valueOf(rank), 11, MUTED);
        row.addView(number, new LinearLayout.LayoutParams(dp(activity, 20), -1));

        ImageView cover = new ImageView(activity);
        cover.setImageResource(game.art);
        cover.setScaleType(ImageView.ScaleType.FIT_CENTER);
        row.addView(GameCoverView.wrap(activity, cover, game.id, game.title),
                new LinearLayout.LayoutParams(dp(activity, 40), dp(activity, 40)));

        LinearLayout details = new LinearLayout(activity);
        details.setOrientation(LinearLayout.VERTICAL);
        details.setGravity(Gravity.CENTER_VERTICAL);
        details.setPadding(dp(activity, 8), 0, dp(activity, 3), 0);
        details.addView(text(activity, game.title, 11, WHITE));
        details.addView(text(activity, TopPlaytimePage.systemName(game.system), 9, MUTED));
        String launches = game.launches > 0 ? String.valueOf(game.launches) : game.last > 0 ? "-" : "0";
        details.addView(text(activity, "Last played: " + playedAt(game.last) + "   Plays: " + launches, 9, MUTED));
        row.addView(details, new LinearLayout.LayoutParams(0, -1, 1));

        TextView duration = text(activity, GamePlaytime.compactDuration(game.time), 11, BLUE);
        duration.setGravity(Gravity.CENTER_VERTICAL | Gravity.RIGHT);
        duration.setContentDescription(GamePlaytime.readableDuration(game.time));
        duration.setAutoSizeTextTypeUniformWithConfiguration(8, 11, 1, TextView.AUTO_SIZE_TEXT_TYPE_UNIFORM);
        row.addView(duration, new LinearLayout.LayoutParams(dp(activity, 100), -1));
        return row;
    }

    private static void render(State state) {
        List<TopPlaytimePage.Game> filtered = new ArrayList<>();
        String match = state.query.toLowerCase(Locale.ROOT).trim();
        for (TopPlaytimePage.Game game : state.games) {
            if (state.systemIndex > 0 && !TopPlaytimePage.systemName(game.system).equals(state.systems.get(state.systemIndex))) continue;
            if (!game.title.toLowerCase(Locale.ROOT).contains(match)) continue;
            filtered.add(game);
        }
        Collections.sort(filtered, new Comparator<TopPlaytimePage.Game>() {
            @Override public int compare(TopPlaytimePage.Game a, TopPlaytimePage.Game b) {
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
            state.rows.addView(gameRow(state.activity, filtered.get(first + i), first + i + 1, i % 2 == 1),
                    new LinearLayout.LayoutParams(-1, dp(state.activity, 49)));
            state.rows.addView(line(state.activity), new LinearLayout.LayoutParams(-1, dp(state.activity, 1)));
        }
        state.range.setText(filtered.isEmpty() ? "Showing 0 games" : "Showing " + (first + 1) + " - "
                + Math.min(first + PAGE_SIZE, filtered.size()) + " of " + filtered.size() + " games");
        state.pageNumber.setText(String.valueOf(state.page + 1));
    }

    public static void show(final Activity activity, final LinearLayout body) {
        State state = new State();
        state.activity = activity;
        state.games = TopPlaytimePage.load(activity);
        state.systems = new ArrayList<>();
        state.systems.add("All Systems");
        for (TopPlaytimePage.Game game : state.games) {
            String system = TopPlaytimePage.systemName(game.system);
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
        final View parent = body.getParent() instanceof View ? (View) body.getParent() : null;
        final int hubTopPadding = parent == null ? 0 : parent.getPaddingTop();
        if (parent != null) parent.setPadding(parent.getPaddingLeft(), 0,
                parent.getPaddingRight(), parent.getPaddingBottom());
        body.removeAllViews();
        LinearLayout page = new LinearLayout(activity);
        page.setOrientation(LinearLayout.VERTICAL);
        page.setPadding(dp(activity, 12), dp(activity, 8), dp(activity, 12), dp(activity, 10));
        page.setFocusableInTouchMode(true);
        body.addView(page, new LinearLayout.LayoutParams(-1, -1));

        LinearLayout heading = new LinearLayout(activity);
        heading.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout title = new LinearLayout(activity);
        title.setOrientation(LinearLayout.VERTICAL);
        TextView back = text(activity, ShellHeader.listTheme(activity) ? "Back to Games" : ShellHeader.familiesTheme(activity)
                ? "Back to Game Families" : "Back to Systems", 10, BLUE);
        back.setOnClickListener(view -> {
            try {
                if (parent != null) parent.setPadding(parent.getPaddingLeft(), hubTopPadding,
                        parent.getPaddingRight(), parent.getPaddingBottom());
                Method method = activity.getClass().getDeclaredMethod("showSystems");
                method.setAccessible(true);
                body.removeAllViews();
                method.invoke(activity);
            } catch (Exception ignored) { }
        });
        title.addView(back);
        TextView name = text(activity, "PLAYTIME", 18, WHITE);
        name.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        title.addView(name);
        title.addView(text(activity, "ON THIS DEVICE", 9, MUTED));
        heading.addView(title, new LinearLayout.LayoutParams(0, -1, 1));

        long total = 0;
        for (TopPlaytimePage.Game game : state.games) total += game.time;
        LinearLayout summary = new LinearLayout(activity);
        summary.setOrientation(LinearLayout.VERTICAL);
        summary.setGravity(Gravity.RIGHT | Gravity.CENTER_VERTICAL);
        summary.addView(text(activity, "Total Playtime", 9, MUTED));
        summary.addView(text(activity, GamePlaytime.readableDuration(total), 13, BLUE));
        summary.addView(text(activity, state.games.size() + " Games", 9, MUTED));
        heading.addView(summary, new LinearLayout.LayoutParams(-2, -1));
        page.addView(heading, new LinearLayout.LayoutParams(-1, dp(activity, 54)));

        LinearLayout controls = new LinearLayout(activity);
        controls.setGravity(Gravity.CENTER_VERTICAL);
        EditText search = new EditText(activity);
        search.setSingleLine(true);
        search.setTextSize(10);
        search.setTextColor(WHITE);
        search.setHintTextColor(MUTED);
        search.setHint("Search games...");
        search.setBackground(box(activity));
        search.setPadding(dp(activity, 8), 0, dp(activity, 8), 0);
        LinearLayout.LayoutParams searchParams = new LinearLayout.LayoutParams(0, dp(activity, 30), 1.2f);
        searchParams.setMargins(0, 0, dp(activity, 5), 0);
        controls.addView(search, searchParams);
        search.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) { }
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {
                state.query = s.toString(); state.page = 0; render(state);
            }
            @Override public void afterTextChanged(Editable s) { }
        });
        state.systemButton = button(activity, "All Systems \u25be");
        LinearLayout.LayoutParams systemParams = new LinearLayout.LayoutParams(0, dp(activity, 30), 1.05f);
        systemParams.setMargins(0, 0, dp(activity, 5), 0);
        controls.addView(state.systemButton, systemParams);
        state.systemButton.setOnClickListener(view -> DarkDropdown.show(activity, state.systemButton,
                state.systems.toArray(new String[0]), state.systemIndex, index -> {
                    state.systemIndex = index;
                    state.systemButton.setText(state.systems.get(index) + " \u25be");
                    state.page = 0; render(state);
                }));
        state.sortButton = button(activity, "Sort: Playtime \u25be");
        controls.addView(state.sortButton, new LinearLayout.LayoutParams(0, dp(activity, 30), 1.1f));
        state.sortButton.setOnClickListener(view -> DarkDropdown.show(activity, state.sortButton, SORTS,
                state.sortIndex, index -> {
                    state.sortIndex = index;
                    state.sortButton.setText("Sort: " + SORTS[index] + " \u25be");
                    state.page = 0; render(state);
                }));
        page.addView(controls, new LinearLayout.LayoutParams(-1, dp(activity, 42)));

        state.rows = new LinearLayout(activity);
        state.rows.setOrientation(LinearLayout.VERTICAL);
        page.addView(state.rows, new LinearLayout.LayoutParams(-1, -2));
        page.addView(new View(activity), new LinearLayout.LayoutParams(-1, 0, 1));

        LinearLayout footer = new LinearLayout(activity);
        footer.setGravity(Gravity.CENTER_VERTICAL);
        state.range = text(activity, "", 10, MUTED);
        footer.addView(state.range, new LinearLayout.LayoutParams(0, -1, 1));
        TextView previous = button(activity, "<");
        footer.addView(previous, new LinearLayout.LayoutParams(dp(activity, 28), dp(activity, 26)));
        state.pageNumber = button(activity, "1");
        LinearLayout.LayoutParams pageParams = new LinearLayout.LayoutParams(dp(activity, 28), dp(activity, 26));
        pageParams.setMargins(dp(activity, 5), 0, dp(activity, 5), 0);
        footer.addView(state.pageNumber, pageParams);
        TextView next = button(activity, ">");
        footer.addView(next, new LinearLayout.LayoutParams(dp(activity, 28), dp(activity, 26)));
        previous.setOnClickListener(view -> { if (state.page > 0) { state.page--; render(state); } });
        next.setOnClickListener(view -> { if ((state.page + 1) * PAGE_SIZE < filteredCount(state)) { state.page++; render(state); } });
        LinearLayout.LayoutParams footerParams = new LinearLayout.LayoutParams(-1, dp(activity, 28));
        footerParams.setMargins(0, dp(activity, 4), 0, 0);
        page.addView(footer, footerParams);
        page.requestFocus();
        render(state);
    }

    private static int filteredCount(State state) {
        int count = 0;
        String match = state.query.toLowerCase(Locale.ROOT).trim();
        for (TopPlaytimePage.Game game : state.games) {
            if (state.systemIndex > 0 && !TopPlaytimePage.systemName(game.system).equals(state.systems.get(state.systemIndex))) continue;
            if (game.title.toLowerCase(Locale.ROOT).contains(match)) count++;
        }
        return count;
    }
}
