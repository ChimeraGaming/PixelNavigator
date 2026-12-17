.class public final Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;
.super Ljava/lang/Object;
.source "GameActionDialog.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 141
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

.method private static gameName(Ljava/lang/Object;)Ljava/lang/String;
    .locals 4

    .line 133
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getDisplayName"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 134
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 135
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_0

    return-object p0

    .line 136
    :catch_0
    move-exception p0

    :cond_0
    nop

    .line 137
    const-string p0, "Game"

    return-object p0
.end method

.method static synthetic lambda$show$0(Landroid/app/Dialog;Ljava/lang/Object;Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 75
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    .line 76
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DragonQuestVMods;->isTarget(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/DragonQuestVMods;->showSettings(Landroid/app/Activity;)V

    goto :goto_0

    .line 77
    :cond_0
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DragonQuestIVMods;->isTarget(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/DragonQuestIVMods;->showSettings(Landroid/app/Activity;)V

    goto :goto_0

    .line 78
    :cond_1
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyIIIMods;->isTarget(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyIIIMods;->showSettings(Landroid/app/Activity;)V

    goto :goto_0

    .line 79
    :cond_2
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->isTarget(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->showSettings(Landroid/app/Activity;)V

    goto :goto_0

    .line 80
    :cond_3
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/AlttpMods;->isTarget(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/AlttpMods;->showSettings(Landroid/app/Activity;)V

    goto :goto_0

    .line 81
    :cond_4
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->showSettings(Landroid/app/Activity;)V

    .line 82
    :goto_0
    return-void
.end method

.method static synthetic lambda$show$1(Landroid/app/Dialog;Landroid/view/MenuItem;Landroid/app/Activity;Ljava/lang/Object;Landroid/widget/PopupMenu$OnMenuItemClickListener;Landroid/view/View;)V
    .locals 0

    .line 101
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    .line 102
    const-string p0, "View Achievements"

    invoke-interface {p1}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object p5

    invoke-virtual {p0, p5}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->show(Landroid/app/Activity;Ljava/lang/Object;)Landroid/app/Dialog;

    goto :goto_0

    .line 103
    :cond_0
    invoke-interface {p4, p1}, Landroid/widget/PopupMenu$OnMenuItemClickListener;->onMenuItemClick(Landroid/view/MenuItem;)Z

    .line 104
    :goto_0
    return-void
.end method

.method public static show(Landroid/app/Activity;Ljava/lang/Object;Landroid/widget/PopupMenu;Landroid/widget/PopupMenu$OnMenuItemClickListener;)V
    .locals 23

    .line 26
    move-object/from16 v6, p0

    invoke-virtual/range {p2 .. p2}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v7

    .line 27
    nop

    .line 28
    const/4 v8, 0x0

    move v0, v8

    move v1, v0

    :goto_0
    invoke-interface {v7}, Landroid/view/Menu;->size()I

    move-result v2

    const-string v3, "No RetroAchievements"

    const-string v4, "View Achievements"

    const/4 v9, 0x1

    if-ge v0, v2, :cond_2

    .line 29
    invoke-interface {v7, v0}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-interface {v7, v0}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    move v1, v9

    .line 28
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 30
    :cond_2
    if-nez v1, :cond_3

    invoke-interface {v7, v4}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 31
    :cond_3
    invoke-static/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->unsupportedRom(Landroid/content/Context;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 32
    move v0, v8

    :goto_1
    invoke-interface {v7}, Landroid/view/Menu;->size()I

    move-result v1

    if-ge v0, v1, :cond_5

    .line 33
    invoke-interface {v7, v0}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v1

    .line 34
    invoke-interface {v1}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 35
    invoke-interface {v1, v3}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v1

    invoke-interface {v1, v8}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 32
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 38
    :cond_5
    new-instance v10, Landroid/app/Dialog;

    invoke-direct {v10, v6}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 39
    invoke-virtual {v10, v9}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 40
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 41
    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 42
    const/16 v12, 0x10

    invoke-static {v6, v12}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v0

    const/16 v13, 0xe

    invoke-static {v6, v13}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v1

    invoke-static {v6, v12}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-static {v6, v13}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-virtual {v11, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 43
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 44
    const/4 v1, 0x7

    const/4 v2, 0x2

    const/16 v14, 0x11

    invoke-static {v2, v1, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 45
    invoke-static {v6, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v1

    const/16 v3, 0x4e

    const/16 v4, 0x63

    const/16 v15, 0x28

    invoke-static {v15, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v0, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 46
    const/16 v5, 0xa

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 47
    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 49
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 50
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->gameName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    const/4 v4, -0x1

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 52
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 53
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 54
    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 55
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 56
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 57
    const/16 v1, 0x8

    invoke-static {v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v2

    const/4 v3, 0x4

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-static {v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v1

    invoke-static {v6, v13}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-virtual {v0, v2, v3, v1, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 58
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    invoke-direct {v1, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->isTarget(Ljava/lang/Object;)Z

    move-result v0

    const/16 v3, 0xf7

    const/16 v2, 0xf0

    const/high16 v14, 0x41800000    # 16.0f

    if-nez v0, :cond_7

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/AlttpMods;->isTarget(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyIIIMods;->isTarget(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/DragonQuestIVMods;->isTarget(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/DragonQuestVMods;->isTarget(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->isTarget(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_2

    :cond_6
    move-object/from16 v9, p1

    goto :goto_3

    .line 61
    :cond_7
    :goto_2
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 62
    const-string v9, "Modified with Mods"

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 63
    const/high16 v9, 0x41700000    # 15.0f

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 64
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 65
    const/16 v9, 0xd3

    const/16 v12, 0xee

    const/16 v1, 0x66

    invoke-static {v1, v9, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 66
    invoke-static {v6, v13}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v1

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v9

    const/4 v12, 0x6

    invoke-static {v6, v12}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v12

    invoke-virtual {v0, v1, v8, v9, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 67
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 68
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 69
    const-string v1, "Game Settings - View mods"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 71
    const/16 v1, 0xe8

    invoke-static {v1, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 72
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 73
    invoke-static {v6, v13}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v1

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-virtual {v0, v1, v8, v9, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 74
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog$$ExternalSyntheticLambda0;

    move-object/from16 v9, p1

    invoke-direct {v1, v10, v9, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog$$ExternalSyntheticLambda0;-><init>(Landroid/app/Dialog;Ljava/lang/Object;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 83
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v12, 0x2c

    invoke-static {v6, v12}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-direct {v1, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    :goto_3
    new-instance v12, Landroid/widget/ScrollView;

    invoke-direct {v12, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 87
    invoke-virtual {v12, v8}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 88
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 89
    const/4 v0, 0x1

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 90
    move v1, v8

    :goto_4
    invoke-interface {v7}, Landroid/view/Menu;->size()I

    move-result v0

    if-ge v1, v0, :cond_b

    .line 91
    invoke-interface {v7, v1}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v18

    .line 92
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 93
    invoke-interface/range {v18 .. v18}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 95
    invoke-interface/range {v18 .. v18}, Landroid/view/MenuItem;->isEnabled()Z

    move-result v4

    if-eqz v4, :cond_8

    const/16 v4, 0xe8

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v17

    move/from16 v2, v17

    goto :goto_5

    .line 96
    :cond_8
    const/16 v4, 0xe8

    const/16 v2, 0x94

    const/16 v3, 0xa0

    const/16 v4, 0x85

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    .line 95
    :goto_5
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 97
    const/16 v4, 0x10

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 98
    invoke-static {v6, v13}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-virtual {v0, v2, v8, v3, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 99
    invoke-interface/range {v18 .. v18}, Landroid/view/MenuItem;->isEnabled()Z

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 100
    invoke-interface/range {v18 .. v18}, Landroid/view/MenuItem;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_9

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog$$ExternalSyntheticLambda1;

    move-object v2, v0

    move-object v0, v3

    move/from16 v16, v1

    const/16 v21, 0xe8

    move-object v1, v10

    move-object v8, v2

    const/16 v17, 0xf0

    move-object/from16 v2, v18

    move-object v13, v3

    const/16 v20, 0xf7

    move-object/from16 v3, p0

    move/from16 v19, v4

    const/4 v14, -0x1

    move-object/from16 v4, p1

    move/from16 v22, v5

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog$$ExternalSyntheticLambda1;-><init>(Landroid/app/Dialog;Landroid/view/MenuItem;Landroid/app/Activity;Ljava/lang/Object;Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_6

    :cond_9
    move-object v8, v0

    move/from16 v16, v1

    move/from16 v19, v4

    move/from16 v22, v5

    const/4 v14, -0x1

    const/16 v17, 0xf0

    const/16 v20, 0xf7

    const/16 v21, 0xe8

    .line 105
    :goto_6
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x2c

    invoke-static {v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-direct {v0, v14, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    add-int/lit8 v1, v16, 0x1

    invoke-interface {v7}, Landroid/view/Menu;->size()I

    move-result v0

    if-ge v1, v0, :cond_a

    .line 107
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 108
    const/16 v2, 0x2e

    const/16 v3, 0x3e

    const/16 v4, 0x18

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 109
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x1

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-direct {v2, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_7

    .line 106
    :cond_a
    const/4 v3, 0x1

    .line 90
    :goto_7
    move v4, v14

    move/from16 v2, v17

    move/from16 v3, v20

    move/from16 v5, v22

    const/4 v8, 0x0

    const/16 v13, 0xe

    const/high16 v14, 0x41800000    # 16.0f

    goto/16 :goto_4

    .line 112
    :cond_b
    move v14, v4

    invoke-virtual {v12, v15}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 113
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 114
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/DawnOfSoulsMods;->isTarget(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/AlttpMods;->isTarget(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyIIIMods;->isTarget(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/DragonQuestIVMods;->isTarget(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/DragonQuestVMods;->isTarget(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/WizardryLegacyMods;->isTarget(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_8

    :cond_c
    const/16 v1, 0x82

    goto :goto_9

    :cond_d
    :goto_8
    const/16 v1, 0xd2

    :goto_9
    invoke-static {v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v1

    sub-int/2addr v0, v1

    .line 115
    invoke-interface {v7}, Landroid/view/Menu;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2d

    invoke-static {v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v1

    .line 116
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 117
    const/16 v3, 0x2c

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-direct {v2, v14, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 116
    invoke-virtual {v11, v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    invoke-virtual {v10, v11}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 120
    invoke-virtual {v10}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 121
    if-eqz v0, :cond_e

    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 122
    :cond_e
    invoke-virtual {v10}, Landroid/app/Dialog;->show()V

    .line 123
    if-eqz v0, :cond_f

    .line 124
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 125
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v2, 0x28

    invoke-static {v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v2

    sub-int/2addr v1, v2

    .line 126
    const/16 v2, 0x1e0

    invoke-static {v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    .line 129
    :cond_f
    return-void
.end method
