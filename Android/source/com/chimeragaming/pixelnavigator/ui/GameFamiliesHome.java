package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Typeface;
import android.view.Gravity;
import android.view.View;
import android.widget.ImageView;
import android.widget.GridLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.HashSet;
import java.util.WeakHashMap;

public final class GameFamiliesHome {
    private static final int WHITE = Color.rgb(241, 246, 252);
    private static final int BLUE = Color.rgb(16, 194, 237);
    private static final int MUTED = Color.rgb(166, 180, 197);
    private static final int BACKGROUND = Color.rgb(2, 7, 17);
    private static final WeakHashMap<Activity, String> ACTIVE = new WeakHashMap<>();
    private static final java.util.Map<String, Bitmap> SUPPLIED_LOGOS = new java.util.HashMap<>();
    private static final Family DUNGEON_CRAWLERS = new Family("dungeon_crawlers", "Dungeon Crawlers", "category_logo_dungeon_crawlers");
    private static final Family[] FAMILIES = {
            new Family("dragon_wars", "Dragon Wars", "category_logo_dragon_wars"),
            new Family("swords_serpents", "Swords and Serpents", "category_logo_swords_serpents"),
            new Family("advanced_dungeons_dragons", "Advanced Dungeons & Dragons", "category_logo_advanced_dungeons_dragons"),

            new Family("bards_tale", "The Bard's Tale", "category_logo_bards_tale"),
            new Family("might_magic", "Might & Magic", "category_logo_might_magic"),
            new Family("mario", "Mario", "category_logo_super_mario"),
            new Family("pokemon", "Pokémon", "category_logo_pokemon"),
            new Family("breath_of_fire", "Breath of Fire", "category_logo_breath_of_fire"),
            new Family("castlevania", "Castlevania", "category_logo_castlevania"),
            new Family("final_fantasy", "Final Fantasy", "category_logo_final_fantasy"),
            new Family("golden_sun", "Golden Sun", "category_logo_golden_sun"),
            new Family("jak_and_daxter", "Jak and Daxter", "category_logo_jak_and_daxter"),
            new Family("kingdom_hearts", "Kingdom Hearts", "category_logo_kingdom_hearts"),
            new Family("megaman", "Mega Man", "category_logo_mega_man"),
            new Family("metroid", "Metroid", "category_logo_metroid"),
            new Family("wizardry", "Wizardry", "category_logo_wizardry"),
            new Family("zelda", "The Legend of Zelda", "category_logo_zelda"),
            new Family("dragon_quest", "Dragon Quest", "category_logo_dragon_quest"),
            new Family("jrpg", "Dragon Ball Z", "category_logo_dragon_ball")
    };

    static {
        Arrays.sort(FAMILIES, new Comparator<Family>() {
            @Override public int compare(Family left, Family right) {
                return left.name.compareToIgnoreCase(right.name);
            }
        });
    }

    private static final class Family {
        final String id;
        final String name;
        final String logo;
        Family(String id, String name, String logo) {
            this.id = id;
            this.name = name;
            this.logo = logo;
        }
    }

    static final class Game {
        Object profile;
        String id;
        String name;
        String category;
        String system;
        String support;
        int cover;
        long playtime;
        long lastLaunch;
    }

    private GameFamiliesHome() {}

    private static int dp(Activity activity, int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }

    private static TextView text(Activity activity, String value, int size, int color, boolean bold) {
        TextView view = new TextView(activity);
        view.setText(value);
        view.setTextColor(color);
        view.setTextSize(size);
        if (bold) view.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        if ("GAME FAMILIES".equals(value) || "MOST PLAYED".equals(value) || "LAST PLAYED".equals(value))
            view.setPaintFlags(view.getPaintFlags() | android.graphics.Paint.UNDERLINE_TEXT_FLAG);
        view.setGravity(Gravity.CENTER_VERTICAL);
        return view;
    }

    private static String string(Object profile, String name) throws Exception {
        return (String) profile.getClass().getMethod(name).invoke(profile);
    }

    private static List<Game> games(Activity activity) {
        List<Game> result = new ArrayList<>();
        try {
            Class<?> registryClass = Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");
            Object registry = registryClass.getField("INSTANCE").get(null);
            List<?> profiles = (List<?>) registryClass.getMethod("getGames").invoke(registry);
            HashSet<String> seen = new HashSet<>();
            GamePlaytime.sync(activity);
            for (Object profile : profiles) {
                Game game = new Game();
                game.profile = profile;
                game.id = string(profile, "getId");
                if (!seen.add(game.id)) continue;
                game.name = string(profile, "getDisplayName");
                game.category = string(profile, "getCategoryId");
                game.system = string(profile, "getSystemId");
                game.support = String.valueOf(profile.getClass().getMethod("getTracking").invoke(profile));
                game.cover = (Integer) profile.getClass().getMethod("getArtworkRes").invoke(profile);
                game.playtime = GamePlaytime.total(activity, game.id);
                game.lastLaunch = GamePlaytime.lastLaunch(activity, game.id);
                result.add(game);
            }
        } catch (Exception error) {
            ErrorExplainer.show(activity, "Could not load game families", String.valueOf(error));
        }
        return result;
    }

    private static int logoId(Activity activity, Family family) {
        return activity.getResources().getIdentifier(family.logo, "drawable", activity.getPackageName());
    }

    static int familyLogo(Activity activity, String id) {
        Family entry = family(id);
        return entry == null ? 0 : logoId(activity, entry);
    }

    static void bindFamilyLogo(Activity activity, ImageView image, String id) {
        int resource = familyLogo(activity, id);
        if (resource == 0) return;
        if ("final_fantasy".equals(id)) image.setImageBitmap(finalFantasyLogo(activity, resource));
        else if ("bards_tale".equals(id) || "might_magic".equals(id) || "dungeon_crawlers".equals(id))
            image.setImageBitmap(suppliedLogo(activity, resource, id));
        else image.setImageResource(resource);
    }

    private static Bitmap suppliedLogo(Activity activity, int resource, String id) {
        Bitmap cached = SUPPLIED_LOGOS.get(id);
        if (cached != null) return cached;
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inScaled = false;
        Bitmap source = BitmapFactory.decodeResource(activity.getResources(), resource, options);
        if (source == null) return null;
        int width = source.getWidth(), height = source.getHeight();
        int[] pixels = new int[width * height];
        source.getPixels(pixels, 0, width, 0, 0, width, height);
        int left = width, top = height, right = 0, bottom = 0;
        for (int y = 0; y < height; y++) for (int x = 0; x < width; x++) {
            int index = y * width + x, color = pixels[index];
            int peak = Math.max(Color.red(color), Math.max(Color.green(color), Color.blue(color)));
            int alpha = Color.alpha(color) * Math.min(24, Math.max(0, peak - 12)) / 24;
            pixels[index] = (color & 0x00ffffff) | (alpha << 24);
            if (alpha > 0) {
                left = Math.min(left, x); top = Math.min(top, y);
                right = Math.max(right, x + 1); bottom = Math.max(bottom, y + 1);
            }
        }
        Bitmap result = Bitmap.createBitmap(pixels, width, height, Bitmap.Config.ARGB_8888);
        if (left < right && top < bottom) {
            Bitmap cropped = Bitmap.createBitmap(result, left, top, right - left, bottom - top);
            if (cropped != result) result.recycle();
            result = cropped;
        }
        source.recycle();
        SUPPLIED_LOGOS.put(id, result);
        return result;
    }

    private static Bitmap finalFantasyLogo(Activity activity, int id) {
        Bitmap source = BitmapFactory.decodeResource(activity.getResources(), id);
        if (source == null) return null;
        Bitmap result = source.copy(Bitmap.Config.ARGB_8888, true);
        int width = result.getWidth();
        int height = result.getHeight();
        int[] pixels = new int[width * height];
        result.getPixels(pixels, 0, width, 0, 0, width, height);
        for (int index = 0; index < pixels.length; index++) {
            int color = pixels[index];
            int r = Color.red(color), g = Color.green(color), b = Color.blue(color);
            int lightest = Math.min(r, Math.min(g, b));
            if (lightest > 242) {
                pixels[index] = Color.TRANSPARENT;
            } else if (Math.max(r, Math.max(g, b)) < 100) {
                pixels[index] = Color.rgb(246 - r / 10, 246 - g / 10, 246 - b / 10);
            }
        }
        result.setPixels(pixels, 0, width, 0, 0, width, height);
        source.recycle();
        return result;
    }

    private static View familyTile(Activity activity, LinearLayout body, Family family, int count) {
        LinearLayout tile = new LinearLayout(activity);
        tile.setTag("game_family:" + family.id);
        tile.setOrientation(LinearLayout.VERTICAL);
        tile.setGravity(Gravity.CENTER);
        tile.setPadding(dp(activity, 6), 0, dp(activity, 6), 0);
        int id = logoId(activity, family);
        if (id != 0) {
            ImageView logo = new ImageView(activity);
            bindFamilyLogo(activity, logo, family.id);
            logo.setScaleType(ImageView.ScaleType.FIT_CENTER);
            logo.setAdjustViewBounds(true);
            logo.setContentDescription(family.name);
            tile.addView(logo, new LinearLayout.LayoutParams(-1, 0, 1));
        } else {
            TextView name = text(activity, family.name, 19, WHITE, true);
            name.setGravity(Gravity.CENTER);
            tile.addView(name, new LinearLayout.LayoutParams(-1, 0, 1));
        }
        TextView label = text(activity, count == 0 ? "X Games" : count + (count == 1 ? " Game" : " Games"),
                14, WHITE, true);
        label.setGravity(Gravity.CENTER);
        if (!ShellHeader.hideGameCounts(activity))
            tile.addView(label, new LinearLayout.LayoutParams(-1, dp(activity, 23)));
        if (count > 0) {
            tile.setContentDescription(family.name + ", " + count + " games");
            tile.setOnClickListener(view -> {
                DebugLog.gameAction("Opened game family", family.id);
                showFamily(activity, body, family.id);
            });
        } else {
            tile.setAlpha(0.8f);
            tile.setContentDescription(family.name + ", no supported games yet");
        }
        return tile;
    }

    private static View separator(Activity activity, boolean vertical) {
        View line = new View(activity);
        line.setBackgroundColor(BLUE);
        return line;
    }

    private static View historyRow(Activity activity, Game game, int rank, boolean compact) {
        LinearLayout row = new LinearLayout(activity);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(activity, 5), dp(activity, 3), dp(activity, 4), dp(activity, 3));
        ImageView medal = new ImageView(activity);
        medal.setImageBitmap(PlaytimeLeaderboard.medal(activity, rank - 1));
        medal.setScaleType(ImageView.ScaleType.FIT_CENTER);
        medal.setContentDescription(rank == 1 ? "Gold" : rank == 2 ? "Silver" : "Bronze");
        row.addView(medal, new LinearLayout.LayoutParams(dp(activity, compact ? 25 : 31), -1));
        if (game != null) {
            ImageView cover = new ImageView(activity);
            cover.setImageResource(game.cover);
            cover.setScaleType(ImageView.ScaleType.FIT_CENTER);
            LinearLayout.LayoutParams coverSize = new LinearLayout.LayoutParams(dp(activity, compact ? 47 : 60), -1);
            coverSize.leftMargin = dp(activity, 5);
            coverSize.rightMargin = dp(activity, 9);
            row.addView(GameCoverView.wrap(activity, cover, game.id, game.name), coverSize);
            LinearLayout details = new LinearLayout(activity);
            details.setOrientation(LinearLayout.VERTICAL);
            details.setGravity(Gravity.CENTER_VERTICAL);
            TextView name = text(activity, game.name, compact ? 11 : 13, WHITE, true);
            name.setMaxLines(2);
            details.addView(name);
            TextView time = text(activity, GamePlaytime.readableDuration(game.playtime), compact ? 9 : 11, BLUE, false);
            time.setMaxLines(2);
            details.addView(time);
            row.addView(details, new LinearLayout.LayoutParams(0, -1, 1));
            row.setOnClickListener(view -> launch(activity, game));
        } else {
            row.addView(text(activity, "No playtime yet", 11, MUTED, false));
        }
        return row;
    }

    private static void launch(Activity activity, Game game) {
        DebugLog.gameAction("Requested game launch", game.id);
        try {
            Method method = activity.getClass().getDeclaredMethod("launchGame", game.profile.getClass());
            method.setAccessible(true);
            method.invoke(activity, game.profile);
        } catch (Exception error) {
            DebugLog.failure("Game Families launch", error);
            ErrorExplainer.show(activity, "Could not open this game", String.valueOf(error));
        }
    }

    private static View history(Activity activity, LinearLayout body, List<Game> games, boolean compact) {
        LinearLayout section = new LinearLayout(activity);
        section.setOrientation(LinearLayout.VERTICAL);
        section.setPadding(dp(activity, 9), 0, 0, 0);
        LinearLayout heading = new LinearLayout(activity);
        heading.setGravity(Gravity.CENTER_VERTICAL);
        heading.addView(text(activity, "MOST PLAYED", compact ? 15 : 20, WHITE, true),
                new LinearLayout.LayoutParams(0, -1, 1));
        TextView playtime = text(activity, "VIEW PLAYTIME", compact ? 8 : 10, BLUE, false);
        playtime.setPadding(dp(activity, 4), 0, 0, 0);
        playtime.setOnClickListener(view -> {
            clear(activity);
            if (ThorScreen.bottomLayout(activity)) BottomPlaytimePage.show(activity, body);
            else TopPlaytimePage.show(activity, body);
        });
        heading.addView(playtime, new LinearLayout.LayoutParams(-2, -1));
        section.addView(heading, new LinearLayout.LayoutParams(-1, dp(activity, 34)));
        List<Game> ranked = new ArrayList<>();
        Game latest = null;
        for (Game game : games) {
            if (game.playtime > 0) ranked.add(game);
            if (game.lastLaunch > 0 && (latest == null || game.lastLaunch > latest.lastLaunch)) latest = game;
        }
        Collections.sort(ranked, new Comparator<Game>() {
            @Override public int compare(Game left, Game right) {
                int byTime = Long.compare(right.playtime, left.playtime);
                return byTime != 0 ? byTime : left.name.compareToIgnoreCase(right.name);
            }
        });
        for (int index = 0; index < 3; index++) {
            section.addView(historyRow(activity, index < ranked.size() ? ranked.get(index) : null,
                    index + 1, compact), new LinearLayout.LayoutParams(-1, 0, 1));
        }
        section.addView(separator(activity, false), new LinearLayout.LayoutParams(-1, dp(activity, 1)));
        TextView recentTitle = text(activity, "LAST PLAYED", compact ? 17 : 21, Color.rgb(226, 104, 234), true);
        section.addView(recentTitle, new LinearLayout.LayoutParams(-1, dp(activity, 34)));
        if (latest == null) {
            section.addView(text(activity, "No recently played game", 11, MUTED, false),
                    new LinearLayout.LayoutParams(-1, 0, 1));
        } else {
            LinearLayout recent = new LinearLayout(activity);
            recent.setGravity(Gravity.CENTER_VERTICAL);
            ImageView cover = new ImageView(activity);
            cover.setImageResource(latest.cover);
            cover.setScaleType(ImageView.ScaleType.FIT_CENTER);
            recent.addView(GameCoverView.wrap(activity, cover, latest.id, latest.name),
                    new LinearLayout.LayoutParams(dp(activity, compact ? 62 : 80), -1));
            TextView name = text(activity, latest.name, compact ? 12 : 14, WHITE, true);
            name.setMaxLines(3);
            LinearLayout.LayoutParams nameSize = new LinearLayout.LayoutParams(0, -1, 1);
            nameSize.leftMargin = dp(activity, 10);
            recent.addView(name, nameSize);
            Game recentGame = latest;
            recent.setOnClickListener(view -> launch(activity, recentGame));
            section.addView(recent, new LinearLayout.LayoutParams(-1, 0, 1));
        }
        return section;
    }

    public static String currentFamily(Activity activity) {
        return ACTIVE.get(activity);
    }

    public static void clear(Activity activity) {
        ACTIVE.remove(activity);
    }

    public static boolean handleBack(Activity activity) {
        if (ShellHeader.listTheme(activity) && GameListHome.handleBack(activity)) return true;
        if (currentFamily(activity) == null) return false;
        if (groupCrawlers(activity) && crawlerFamily(currentFamily(activity))) {
            try {
                java.lang.reflect.Field field = activity.getClass().getDeclaredField("body");
                field.setAccessible(true);
                showFamily(activity, (LinearLayout) field.get(activity), DUNGEON_CRAWLERS.id);
            } catch (Exception error) { openHub(activity); }
        } else openHub(activity);
        return true;
    }

    private static boolean groupCrawlers(Activity activity) {
        String theme = activity.getSharedPreferences("pixelnavigator_settings", 0)
                .getString("library_theme", "systems");
        return "families".equals(theme) || "clean".equals(theme);
    }

    private static boolean crawlerFamily(String id) {
        return "bards_tale".equals(id) || "might_magic".equals(id) || "wizardry".equals(id) || "swords_serpents".equals(id) || "advanced_dungeons_dragons".equals(id) || "dragon_wars".equals(id);
    }

    private static List<Family> hubFamilies(Activity activity) {
        List<Family> result = new ArrayList<>();
        for (Family family : FAMILIES)
            if (!groupCrawlers(activity) || !crawlerFamily(family.id)) result.add(family);
        if (groupCrawlers(activity)) result.add(DUNGEON_CRAWLERS);
        Collections.sort(result, (a, b) -> a.name.compareToIgnoreCase(b.name));
        return result;
    }

    private static int familyCount(Family family, List<Game> games) {
        int count = 0;
        for (Game game : games)
            if (family.id.equals(game.category)
                    || DUNGEON_CRAWLERS.id.equals(family.id) && crawlerFamily(game.category)) count++;
        return count;
    }

    public static void render(Activity activity, LinearLayout body) {
        if (body == null) return;
        clear(activity);
        body.removeAllViews();
        body.setBackgroundColor(BACKGROUND);
        ShellHeader.showFamiliesHubControl(activity);
        boolean compact = ThorScreen.bottomLayout(activity);
        boolean clean = ShellHeader.cleanTheme(activity);
        List<Game> games = games(activity);
        LinearLayout row = new LinearLayout(activity);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setPadding(dp(activity, 8), dp(activity, 3), dp(activity, 8), dp(activity, 5));
        View library;
        if (ShellHeader.listTheme(activity)) {
            library = GameListHome.create(activity, games);
        } else {
            LinearLayout families = new LinearLayout(activity);
            families.setOrientation(LinearLayout.VERTICAL);
            LinearLayout heading = new LinearLayout(activity);
            heading.setGravity(Gravity.CENTER_VERTICAL);
            TextView title = text(activity, "GAME FAMILIES", compact ? 19 : 25, WHITE, true);
            title.setGravity(Gravity.CENTER);
            heading.addView(title,
                    new LinearLayout.LayoutParams(0, -1, 1));
            if (!clean) families.addView(heading, new LinearLayout.LayoutParams(-1, dp(activity, compact ? 35 : 43)));
            int columns = clean && !compact ? 4 : 3;
            List<Family> shownFamilies = hubFamilies(activity);
            int rows = (shownFamilies.size() + columns - 1) / columns;
            for (int line = 0; line < rows; line++) {
                LinearLayout tiles = new LinearLayout(activity);
                tiles.setGravity(Gravity.CENTER);
                tiles.setWeightSum(columns);
                for (int column = 0; column < columns; column++) {
                    int index = line * columns + column;
                    if (index >= shownFamilies.size()) break;
                    Family family = shownFamilies.get(index);
                    int count = familyCount(family, games);
                    tiles.addView(familyTile(activity, body, family, count),
                            new LinearLayout.LayoutParams(0, -1, 1));
                }
                families.addView(tiles, new LinearLayout.LayoutParams(-1, 0, 1));
            }
            library = families;
        }
        row.addView(library, new LinearLayout.LayoutParams(0, -1, clean ? 1 : compact ? 1.8f : 2.15f));
        LinearLayout.LayoutParams dividerSize = new LinearLayout.LayoutParams(dp(activity, 2), -1);
        dividerSize.leftMargin = dp(activity, 8);
        dividerSize.rightMargin = dp(activity, 8);
        if (!clean) {
            row.addView(separator(activity, true), dividerSize);
            row.addView(history(activity, body, games, compact), new LinearLayout.LayoutParams(0, -1, 1));
        }
        body.addView(row, new LinearLayout.LayoutParams(-1, 0, 1));
    }

    static String familyName(String id) {
        Family result = family(id);
        return result == null ? id.replace('_', ' ') : result.name;
    }

    private static Family family(String id) {
        if (DUNGEON_CRAWLERS.id.equals(id)) return DUNGEON_CRAWLERS;
        for (Family family : FAMILIES) if (family.id.equals(id)) return family;
        return null;
    }

    private static void openHub(Activity activity) {
        clear(activity);
        try {
            Class<?> pageClass = Class.forName("com.chimeragaming.pixelnavigator.MainActivity$Page");
            Object systems = Enum.valueOf((Class) pageClass, "SYSTEMS");
            Method method = activity.getClass().getDeclaredMethod("showShell", pageClass);
            method.setAccessible(true);
            method.invoke(activity, systems);
        } catch (Exception error) {
            ErrorExplainer.show(activity, "Could not open game families", String.valueOf(error));
        }
    }

    private static void showCrawlerFamilies(Activity activity, LinearLayout body) {
        ACTIVE.put(activity, DUNGEON_CRAWLERS.id);
        ShellHeader.showFamiliesHubControl(activity);
        body.removeAllViews();
        body.setBackgroundColor(BACKGROUND);
        TextView back = text(activity, "Back to Game Families", 13, BLUE, true);
        back.setTag("family_back");
        back.setPadding(dp(activity, 12), 0, 0, 0);
        back.setOnClickListener(view -> openHub(activity));
        body.addView(back, new LinearLayout.LayoutParams(-1, dp(activity, 40)));
        body.addView(text(activity, DUNGEON_CRAWLERS.name, 24, WHITE, true),
                new LinearLayout.LayoutParams(-1, dp(activity, 42)));
        LinearLayout row = new LinearLayout(activity);
        row.setGravity(Gravity.CENTER);
        List<Game> games = games(activity);
        for (Family family : FAMILIES) if (crawlerFamily(family.id))
            row.addView(familyTile(activity, body, family, familyCount(family, games)),
                    new LinearLayout.LayoutParams(0, -1, 1));
        body.addView(row, new LinearLayout.LayoutParams(-1, dp(activity, 180)));
    }

    public static void showFamily(Activity activity, LinearLayout body, String id) {
        if (body == null) return;
        Family family = family(id);
        if (family == null) return;
        if (DUNGEON_CRAWLERS.id.equals(id)) {
            if (groupCrawlers(activity)) showCrawlerFamilies(activity, body);
            else openHub(activity);
            return;
        }
        ACTIVE.put(activity, id);
        ShellHeader.showGameCardControl(activity, true);
        body.removeAllViews();
        body.setBackgroundColor(BACKGROUND);
        boolean nested = groupCrawlers(activity) && crawlerFamily(id);
        TextView back = text(activity, nested ? "Back to Dungeon Crawlers" : "Back to Game Families", 13, BLUE, true);
        back.setPadding(dp(activity, 12), 0, 0, 0);
        back.setTag("family_back");
        back.setOnClickListener(view -> {
            if (nested) showFamily(activity, body, DUNGEON_CRAWLERS.id);
            else openHub(activity);
        });
        body.addView(back, new LinearLayout.LayoutParams(-1, dp(activity, 40)));
        body.addView(text(activity, family.name, 24, WHITE, true),
                new LinearLayout.LayoutParams(-1, dp(activity, 42)));
        List<Game> members = new ArrayList<>();
        for (Game game : games(activity)) if (id.equals(game.category)) members.add(game);
        Collections.sort(members, new Comparator<Game>() {
            @Override public int compare(Game left, Game right) {
                return LibraryOrder.compareGames(left.id, left.name, right.id, right.name);
            }
        });
        if (!ShellHeader.hideGameCounts(activity))
            body.addView(text(activity, members.size() + (members.size() == 1 ? " Game" : " Games"),
                    12, MUTED, false));
        int columns = ShellHeader.familyColumns(activity);
        int width;
        int height;
        Method cardMethod;
        try {
            Class<?> profileClass = Class.forName("com.chimeragaming.pixelnavigator.GameProfile");
            cardMethod = activity.getClass().getDeclaredMethod("gameCard", profileClass, int.class);
            cardMethod.setAccessible(true);
            Method widthMethod = activity.getClass().getDeclaredMethod("gridCardWidthPx", int.class);
            widthMethod.setAccessible(true);
            width = (Integer) widthMethod.invoke(activity, columns);
            Method footerMethod = activity.getClass().getDeclaredMethod("gameCardFooterDp", int.class);
            footerMethod.setAccessible(true);
            height = width + dp(activity, (Integer) footerMethod.invoke(activity, columns));
        } catch (Exception error) {
            ErrorExplainer.show(activity, "Could not open family games", String.valueOf(error));
            return;
        }
        GridLayout cards = new GridLayout(activity);
        cards.setColumnCount(columns);
        cards.setUseDefaultMargins(false);
        for (Game game : members) {
                LinearLayout cell = new LinearLayout(activity);
                cell.setOrientation(LinearLayout.VERTICAL);
                try {
                    View card = (View) cardMethod.invoke(activity, game.profile, columns);
                    cell.addView(card, new LinearLayout.LayoutParams(-1, height));
                } catch (Exception error) {
                    cell.addView(text(activity, game.name, 13, WHITE, false));
                }
                TextView system = text(activity, TopPlaytimePage.systemName(game.system), 11, BLUE, false);
                system.setGravity(Gravity.CENTER);
                cell.addView(system);
                GridLayout.LayoutParams size = new GridLayout.LayoutParams();
                size.width = width;
                size.height = -2;
                int margin = dp(activity, 3);
                size.setMargins(margin, margin, margin, margin);
                cards.addView(cell, size);
        }
        body.addView(cards, new LinearLayout.LayoutParams(-1, -2));
    }
}
