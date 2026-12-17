package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.Typeface;
import android.text.Html;
import android.text.method.LinkMovementMethod;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

public final class FaqDialog {
    private static final int BACKGROUND = Color.rgb(13, 17, 23);
    private static final int OUTLINE = Color.rgb(48, 54, 61);
    private static final int TEXT = Color.rgb(201, 209, 217);
    private static final int ACCENT = Color.rgb(88, 166, 255);
    private static final String ISSUES = "https://github.com/ChimeraGaming/PixelNavigator/issues";

    private FaqDialog() { }

    public static View createPage(Activity activity, Runnable onBack) {
        LinearLayout page = new LinearLayout(activity);
        page.setOrientation(LinearLayout.VERTICAL);
        page.setPadding(dp(activity, 16), dp(activity, 12), dp(activity, 16), dp(activity, 12));
        page.setBackgroundColor(BACKGROUND);

        LinearLayout heading = new LinearLayout(activity);
        heading.setOrientation(LinearLayout.HORIZONTAL);
        heading.setGravity(Gravity.CENTER_VERTICAL);
        TextView title = label(activity, "Frequently Asked Questions", 18, TEXT, true);
        heading.addView(title, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        TextView close = label(activity, "Back to About", 14, ACCENT, true);
        close.setPadding(dp(activity, 12), dp(activity, 8), dp(activity, 4), dp(activity, 8));
        close.setOnClickListener(view -> onBack.run());
        heading.addView(close);
        page.addView(heading);

        ScrollView scroll = new ScrollView(activity);
        scroll.setFillViewport(false);
        LinearLayout sections = new LinearLayout(activity);
        sections.setOrientation(LinearLayout.VERTICAL);
        sections.setPadding(0, dp(activity, 6), 0, 0);
        scroll.addView(sections);
        page.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));

        LinearLayout gettingStarted = section(activity, sections, "Getting Started", false);
        question(activity, gettingStarted, "Why do I need RetroArch Nightly?",
                "PixelNavigator uses RetroArch Network Commands for live tracking. The current stable "
                + "RetroArch build can have connection problems because its Android Network Commands fix "
                + "has not reached a stable release. Download Nightly from PixelNavigator's RetroArch linker.");
        question(activity, gettingStarted, "Can I install more than one RetroArch build?",
                "Use one RetroArch build with PixelNavigator. Builds with the same Android package ID "
                + "replace each other, while builds with different IDs can leave PixelNavigator linked "
                + "to the wrong app. Before switching builds, back up your saves, states, cores and settings. "
                + "Then install the supported Nightly build and run the RetroArch linker again.");
        question(activity, gettingStarted, "I can't find the supported game version. What should I do?",
                "Press and hold the game's box art in PixelNavigator, then select Download. "
                + "The supported version is linked there.");
        question(activity, gettingStarted, "How do I know what works for my game?",
                "Check the <a href='https://github.com/ChimeraGaming/PixelNavigator#compatibility-chart'>"
                + "compatibility chart</a>. A check mark means the feature is supported for the listed "
                + "ROM version. A blank cell means it is unfinished or unverified. N/A means it does not apply.");

        LinearLayout commonIssues = section(activity, sections, "Common Issues", false);
        question(activity, commonIssues, "I installed Nightly, but PixelNavigator won't connect.",
                "Check which RetroArch app PixelNavigator opened. If you switched builds, relink Nightly. "
                + "If another build is still installed, back up saves, states, cores and settings, then "
                + "remove the unused build and relink Nightly. Different build numbers can also prevent "
                + "an APK from updating the build already installed under the same package ID.");
        question(activity, commonIssues, "I have the game, but it isn't working.",
                "Confirm the ROM, region and patch version match the supported version linked from the "
                + "box art. Update PixelNavigator and its map pack too. Maps are updated frequently, so an "
                + "older app may no longer match. If it still fails, <a href='" + ISSUES + "'>open an issue</a> "
                + "with your game version, app version and a screenshot.");

        LinearLayout suggestions = section(activity, sections, "Bugs & Suggestions", false);
        question(activity, suggestions, "How can I request a game?",
                "<a href='" + ISSUES + "'>Open a GitHub issue</a> with the game title, system, region "
                + "and exact version. For a ROM hack, link the patch file on its official source. "
                + "Do not include prepatched ROM links or ROM downloads.");
        question(activity, suggestions, "What if the game's family isn't supported?",
                "<a href='" + ISSUES + "'>Request it on GitHub</a>. Include a specific game. "
                + "A new family needs its own tracking and map support.");
        question(activity, suggestions, "What if the game's system isn't supported?",
                "<a href='" + ISSUES + "'>Request it on GitHub</a> with the game and RetroArch core. "
                + "We will check whether live tracking is possible before promising support.");
        question(activity, suggestions, "What if I find a bug?",
                "<a href='" + ISSUES + "'>Open a GitHub issue</a> with the game and ROM version, "
                + "PixelNavigator and RetroArch versions, steps to reproduce, expected and actual behavior, "
                + "and a screenshot. For layout bugs, include both Thor displays if possible.");
        question(activity, suggestions, "Can I request a feature?",
                "<a href='" + ISSUES + "'>Open a GitHub issue</a>. Describe what you want to do, "
                + "which games it applies to and what gets in the way today.");

        LinearLayout license = section(activity, sections, "License", false);
        question(activity, license, "Can I modify and share PixelNavigator?",
                "The original PixelNavigator code is copyright 2026 ChimeraGaming and licensed under "
                + "<a href='https://github.com/ChimeraGaming/PixelNavigator/blob/main/LICENSE'>"
                + "GNU GPL version 3 only</a>. You can use, study, modify and distribute it under those terms. "
                + "Third-party libraries, game artwork, maps and data have separate rights; see the "
                + "<a href='https://github.com/ChimeraGaming/PixelNavigator/blob/main/NOTICE.md'>third-party notices</a>.");

        return page;
    }

    private static LinearLayout section(Activity activity, LinearLayout parent,
            String name, boolean initiallyOpen) {
        LinearLayout body = new LinearLayout(activity);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setVisibility(initiallyOpen ? View.VISIBLE : View.GONE);
        TextView heading = label(activity, (initiallyOpen ? "-  " : "+  ") + name,
                16, initiallyOpen ? ACCENT : TEXT, true);
        heading.setTag(name);
        body.setTag(heading);
        heading.setPadding(dp(activity, 4), dp(activity, 9), dp(activity, 4), dp(activity, 9));
        heading.setOnClickListener(view -> {
            boolean open = body.getVisibility() != View.VISIBLE;
            if (open) {
                for (int index = 0; index < parent.getChildCount(); index++) {
                    View child = parent.getChildAt(index);
                    if (child == body || !(child instanceof LinearLayout)
                            || !(child.getTag() instanceof TextView)) continue;
                    closeAnswers((LinearLayout) child);
                    child.setVisibility(View.GONE);
                    TextView otherHeading = (TextView) child.getTag();
                    otherHeading.setText("+  " + otherHeading.getTag());
                    otherHeading.setTextColor(TEXT);
                }
            }
            if (!open) closeAnswers(body);
            body.setVisibility(open ? View.VISIBLE : View.GONE);
            heading.setText((open ? "-  " : "+  ") + name);
            heading.setTextColor(open ? ACCENT : TEXT);
        });
        LinearLayout.LayoutParams headingParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        headingParams.topMargin = dp(activity, 3);
        parent.addView(heading, headingParams);
        parent.addView(body);
        View divider = new View(activity);
        divider.setBackgroundColor(OUTLINE);
        LinearLayout.LayoutParams line = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(activity, 1));
        line.topMargin = dp(activity, 3);
        parent.addView(divider, line);
        return body;
    }

    private static void question(Activity activity, LinearLayout parent,
            String title, String answerHtml) {
        LinearLayout item = new LinearLayout(activity);
        item.setOrientation(LinearLayout.VERTICAL);
        item.setPadding(dp(activity, 4), 0, dp(activity, 4), 0);
        TextView prompt = label(activity, "+  " + title, 14, TEXT, true);
        prompt.setTag(title);
        prompt.setPadding(dp(activity, 6), dp(activity, 7), dp(activity, 6), dp(activity, 7));
        TextView answer = label(activity, "", 13, TEXT, false);
        answer.setText(Html.fromHtml(answerHtml, Html.FROM_HTML_MODE_LEGACY));
        answer.setLinkTextColor(ACCENT);
        answer.setMovementMethod(LinkMovementMethod.getInstance());
        answer.setPadding(dp(activity, 20), 0, dp(activity, 8), dp(activity, 8));
        answer.setVisibility(View.GONE);
        prompt.setOnClickListener(view -> {
            boolean open = answer.getVisibility() != View.VISIBLE;
            if (open) closeAnswers(parent);
            answer.setVisibility(open ? View.VISIBLE : View.GONE);
            prompt.setText((open ? "-  " : "+  ") + title);
            prompt.setTextColor(open ? ACCENT : TEXT);
        });
        item.addView(prompt);
        item.addView(answer);
        if (parent.getChildCount() > 0) {
            View divider = new View(activity);
            divider.setBackgroundColor(OUTLINE);
            parent.addView(divider, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(activity, 1)));
        }
        parent.addView(item);
    }

    private static void closeAnswers(LinearLayout section) {
        for (int index = 0; index < section.getChildCount(); index++) {
            View child = section.getChildAt(index);
            if (!(child instanceof LinearLayout)) continue;
            LinearLayout item = (LinearLayout) child;
            if (item.getChildCount() != 2) continue;
            TextView prompt = (TextView) item.getChildAt(0);
            TextView answer = (TextView) item.getChildAt(1);
            answer.setVisibility(View.GONE);
            prompt.setText("+  " + prompt.getTag());
            prompt.setTextColor(TEXT);
        }
    }

    private static TextView label(Activity activity, String value, int size,
            int color, boolean bold) {
        TextView view = new TextView(activity);
        view.setText(value);
        view.setTextSize(size);
        view.setTextColor(color);
        if (bold) view.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        return view;
    }

    private static int dp(Activity activity, int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }
}
