.class public final Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;
.super Ljava/lang/Object;
.source "FaqDialog.java"


# static fields
.field private static final ACCENT:I

.field private static final BACKGROUND:I

.field private static final ISSUES:Ljava/lang/String; = "https://github.com/ChimeraGaming/PixelNavigator/issues"

.field private static final OUTLINE:I

.field private static final TEXT:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 16
    const/16 v0, 0x11

    const/16 v1, 0x17

    const/16 v2, 0xd

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->BACKGROUND:I

    .line 17
    const/16 v0, 0x36

    const/16 v1, 0x3d

    const/16 v2, 0x30

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->OUTLINE:I

    .line 18
    const/16 v0, 0xd1

    const/16 v1, 0xd9

    const/16 v2, 0xc9

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->TEXT:I

    .line 19
    const/16 v0, 0xa6

    const/16 v1, 0xff

    const/16 v2, 0x58

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->ACCENT:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static closeAnswers(Landroid/widget/LinearLayout;)V
    .locals 5

    .line 179
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 180
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 181
    instance-of v3, v2, Landroid/widget/LinearLayout;

    if-nez v3, :cond_0

    goto :goto_1

    .line 182
    :cond_0
    check-cast v2, Landroid/widget/LinearLayout;

    .line 183
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    const/4 v4, 0x2

    if-eq v3, v4, :cond_1

    goto :goto_1

    .line 184
    :cond_1
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 185
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 186
    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 187
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "+  "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v3}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 188
    sget v2, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->TEXT:I

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 179
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 190
    :cond_2
    return-void
.end method

.method public static createPage(Landroid/app/Activity;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 10

    .line 25
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 26
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 27
    const/16 v2, 0x10

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    const/16 v4, 0xc

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-virtual {v0, v3, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 28
    sget v3, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->BACKGROUND:I

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 30
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 31
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 32
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 33
    const/16 v2, 0x12

    sget v6, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->TEXT:I

    const-string v7, "Frequently Asked Questions"

    invoke-static {p0, v7, v2, v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->label(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 34
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 36
    const/16 v2, 0xe

    sget v6, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->ACCENT:I

    const-string v7, "Back to About"

    invoke-static {p0, v7, v2, v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->label(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 37
    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v4

    const/16 v6, 0x8

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v7

    const/4 v9, 0x4

    invoke-static {p0, v9}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-virtual {v2, v4, v7, v9, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 38
    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog$$ExternalSyntheticLambda1;

    invoke-direct {v4, p1}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 39
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 40
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 42
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 43
    invoke-virtual {p1, v5}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 44
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 45
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 46
    const/4 v1, 0x6

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v1

    invoke-virtual {v2, v5, v1, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 47
    invoke-virtual {p1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 48
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 51
    const-string p1, "Getting Started"

    invoke-static {p0, v2, p1, v5}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->section(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 52
    const-string v1, "Why do I need RetroArch Nightly?"

    const-string v3, "PixelNavigator uses RetroArch Network Commands for live tracking. The current stable RetroArch build can have connection problems because its Android Network Commands fix has not reached a stable release. Download Nightly from PixelNavigator\'s RetroArch linker."

    invoke-static {p0, p1, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->question(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    const-string v1, "Can I install more than one RetroArch build?"

    const-string v3, "Use one RetroArch build with PixelNavigator. Builds with the same Android package ID replace each other, while builds with different IDs can leave PixelNavigator linked to the wrong app. Before switching builds, back up your saves, states, cores and settings. Then install the supported Nightly build and run the RetroArch linker again."

    invoke-static {p0, p1, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->question(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    const-string v1, "I can\'t find the supported game version. What should I do?"

    const-string v3, "Press and hold the game\'s box art in PixelNavigator, then select Download. The supported version is linked there."

    invoke-static {p0, p1, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->question(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    const-string v1, "How do I know what works for my game?"

    const-string v3, "Check the <a href=\'https://github.com/ChimeraGaming/PixelNavigator#compatibility-chart\'>compatibility chart</a>. A check mark means the feature is supported for the listed ROM version. A blank cell means it is unfinished or unverified. N/A means it does not apply."

    invoke-static {p0, p1, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->question(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    const-string p1, "Common Issues"

    invoke-static {p0, v2, p1, v5}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->section(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 70
    const-string v1, "I installed Nightly, but PixelNavigator won\'t connect."

    const-string v3, "Check which RetroArch app PixelNavigator opened. If you switched builds, relink Nightly. If another build is still installed, back up saves, states, cores and settings, then remove the unused build and relink Nightly. Different build numbers can also prevent an APK from updating the build already installed under the same package ID."

    invoke-static {p0, p1, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->question(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    const-string v1, "I have the game, but it isn\'t working."

    const-string v3, "Confirm the ROM, region and patch version match the supported version linked from the box art. Update PixelNavigator and its map pack too. Maps are updated frequently, so an older app may no longer match. If it still fails, <a href=\'https://github.com/ChimeraGaming/PixelNavigator/issues\'>open an issue</a> with your game version, app version and a screenshot."

    invoke-static {p0, p1, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->question(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    const-string p1, "Bugs & Suggestions"

    invoke-static {p0, v2, p1, v5}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->section(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 82
    const-string v1, "How can I request a game?"

    const-string v2, "<a href=\'https://github.com/ChimeraGaming/PixelNavigator/issues\'>Open a GitHub issue</a> with the game title, system, region and exact version. For a ROM hack, link the patch file on its official source. Do not include prepatched ROM links or ROM downloads."

    invoke-static {p0, p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->question(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    const-string v1, "What if the game\'s family isn\'t supported?"

    const-string v2, "<a href=\'https://github.com/ChimeraGaming/PixelNavigator/issues\'>Request it on GitHub</a>. Include a specific game. A new family needs its own tracking and map support."

    invoke-static {p0, p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->question(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    const-string v1, "What if the game\'s system isn\'t supported?"

    const-string v2, "<a href=\'https://github.com/ChimeraGaming/PixelNavigator/issues\'>Request it on GitHub</a> with the game and RetroArch core. We will check whether live tracking is possible before promising support."

    invoke-static {p0, p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->question(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    const-string v1, "What if I find a bug?"

    const-string v2, "<a href=\'https://github.com/ChimeraGaming/PixelNavigator/issues\'>Open a GitHub issue</a> with the game and ROM version, PixelNavigator and RetroArch versions, steps to reproduce, expected and actual behavior, and a screenshot. For layout bugs, include both Thor displays if possible."

    invoke-static {p0, p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->question(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    const-string v1, "Can I request a feature?"

    const-string v2, "<a href=\'https://github.com/ChimeraGaming/PixelNavigator/issues\'>Open a GitHub issue</a>. Describe what you want to do, which games it applies to and what gets in the way today."

    invoke-static {p0, p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->question(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    return-object v0
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 203
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static label(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    .line 194
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 195
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 196
    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 197
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 198
    if-eqz p4, :cond_0

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 199
    :cond_0
    return-object v0
.end method

.method static synthetic lambda$createPage$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 38
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$question$2(Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 161
    invoke-virtual {p0}, Landroid/widget/TextView;->getVisibility()I

    move-result p4

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    const/4 p4, 0x1

    goto :goto_0

    :cond_0
    move p4, v0

    .line 162
    :goto_0
    if-eqz p4, :cond_1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->closeAnswers(Landroid/widget/LinearLayout;)V

    .line 163
    :cond_1
    if-eqz p4, :cond_2

    goto :goto_1

    :cond_2
    const/16 v0, 0x8

    :goto_1
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 164
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p4, :cond_3

    const-string p1, "-  "

    goto :goto_2

    :cond_3
    const-string p1, "+  "

    :goto_2
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 165
    if-eqz p4, :cond_4

    sget p0, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->ACCENT:I

    goto :goto_3

    :cond_4
    sget p0, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->TEXT:I

    :goto_3
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 166
    return-void
.end method

.method static synthetic lambda$section$1(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/lang/String;Landroid/view/View;)V
    .locals 7

    .line 114
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p4

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    const/4 p4, 0x1

    goto :goto_0

    :cond_0
    move p4, v0

    .line 115
    :goto_0
    const-string v1, "+  "

    const/16 v2, 0x8

    if-eqz p4, :cond_3

    .line 116
    move v3, v0

    :goto_1
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 117
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 118
    if-eq v4, p0, :cond_2

    instance-of v5, v4, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_2

    .line 119
    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    instance-of v5, v5, Landroid/widget/TextView;

    if-nez v5, :cond_1

    goto :goto_2

    .line 120
    :cond_1
    move-object v5, v4

    check-cast v5, Landroid/widget/LinearLayout;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->closeAnswers(Landroid/widget/LinearLayout;)V

    .line 121
    invoke-virtual {v4, v2}, Landroid/view/View;->setVisibility(I)V

    .line 122
    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 123
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 124
    sget v5, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->TEXT:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 116
    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 127
    :cond_3
    if-nez p4, :cond_4

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->closeAnswers(Landroid/widget/LinearLayout;)V

    .line 128
    :cond_4
    if-eqz p4, :cond_5

    goto :goto_3

    :cond_5
    move v0, v2

    :goto_3
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 129
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p4, :cond_6

    const-string v1, "-  "

    :cond_6
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 130
    if-eqz p4, :cond_7

    sget p0, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->ACCENT:I

    goto :goto_4

    :cond_7
    sget p0, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->TEXT:I

    :goto_4
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 131
    return-void
.end method

.method private static question(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 148
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 149
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 150
    const/4 v2, 0x4

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 151
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "+  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xe

    sget v5, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->TEXT:I

    invoke-static {p0, v2, v3, v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->label(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 152
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 153
    const/4 v3, 0x6

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v5

    const/4 v6, 0x7

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-virtual {v2, v5, v7, v3, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 154
    const/16 v3, 0xd

    sget v5, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->TEXT:I

    const-string v6, ""

    invoke-static {p0, v6, v3, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->label(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 155
    invoke-static {p3, v4}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    move-result-object p3

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    sget p3, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->ACCENT:I

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setLinkTextColor(I)V

    .line 157
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p3

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 158
    const/16 p3, 0x14

    invoke-static {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result p3

    const/16 v5, 0x8

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-virtual {v3, p3, v4, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 159
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 160
    new-instance p3, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog$$ExternalSyntheticLambda2;

    invoke-direct {p3, v3, p1, v2, p2}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog$$ExternalSyntheticLambda2;-><init>(Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 167
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 168
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 169
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p2

    if-lez p2, :cond_0

    .line 170
    new-instance p2, Landroid/view/View;

    invoke-direct {p2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 171
    sget p3, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->OUTLINE:I

    invoke-virtual {p2, p3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 172
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    .line 173
    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result p0

    const/4 v1, -0x1

    invoke-direct {p3, v1, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 172
    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    :cond_0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    return-void
.end method

.method private static section(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Z)Landroid/widget/LinearLayout;
    .locals 6

    .line 105
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 106
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 107
    if-eqz p3, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/16 v2, 0x8

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 108
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p3, :cond_1

    const-string v3, "-  "

    goto :goto_1

    :cond_1
    const-string v3, "+  "

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 109
    if-eqz p3, :cond_2

    sget p3, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->ACCENT:I

    goto :goto_2

    :cond_2
    sget p3, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->TEXT:I

    .line 108
    :goto_2
    const/16 v3, 0x10

    invoke-static {p0, v2, v3, p3, v1}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->label(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p3

    .line 110
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 111
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 112
    const/4 v2, 0x4

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    const/16 v4, 0x9

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-virtual {p3, v3, v5, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 113
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0, p1, p3, p2}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog$$ExternalSyntheticLambda0;-><init>(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x1

    invoke-direct {p2, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 134
    const/4 v2, 0x3

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v4

    iput v4, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 135
    invoke-virtual {p1, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 137
    new-instance p2, Landroid/view/View;

    invoke-direct {p2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 138
    sget p3, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->OUTLINE:I

    invoke-virtual {p2, p3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 139
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    .line 140
    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result v1

    invoke-direct {p3, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 141
    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->dp(Landroid/app/Activity;I)I

    move-result p0

    iput p0, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 142
    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    return-object v0
.end method
