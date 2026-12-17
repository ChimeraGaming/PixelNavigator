.class public final Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;
.super Landroid/widget/FrameLayout;
.source "ShellHeader.java"


# instance fields
.field private final artwork:Landroid/widget/ImageView;

.field private autoLabel:Landroid/view/View;

.field private autoSwitch:Landroid/view/View;

.field private final bottomDisplay:Z

.field private cardSizeButton:Landroid/view/View;

.field private cardSizeLabel:Landroid/view/View;

.field private final content:Landroid/view/View;

.field private final controls:Landroid/widget/LinearLayout;

.field private displayRefreshScheduled:Z

.field private final divider:Landroid/view/View;

.field private familyMode:Z

.field private libraryTab:Landroid/view/View;

.field private final navigation:Landroid/widget/LinearLayout;

.field private retroArchLink:Landroid/view/View;

.field private final sourceWidth:I

.field private themePicker:Landroid/view/View;

.field private final version:Landroid/widget/ImageView;


# direct methods
.method private constructor <init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View;)V
    .locals 16

    .line 61
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 62
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->navigation:Landroid/widget/LinearLayout;

    .line 63
    move-object/from16 v4, p5

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->content:Landroid/view/View;

    .line 64
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->displayId(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x4

    if-ne v4, v7, :cond_0

    move v4, v5

    goto :goto_0

    :cond_0
    move v4, v6

    :goto_0
    iput-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    .line 65
    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    if-nez v4, :cond_1

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->themeIndex(Landroid/content/Context;)I

    move-result v4

    if-ne v4, v7, :cond_1

    move v4, v5

    goto :goto_1

    :cond_1
    move v4, v6

    .line 66
    :goto_1
    const-string v8, "pixelnavigator_shell_header"

    invoke-virtual {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->setTag(Ljava/lang/Object;)V

    .line 67
    const/4 v8, 0x7

    const/16 v9, 0x11

    const/4 v10, 0x2

    invoke-static {v10, v8, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    invoke-virtual {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->setBackgroundColor(I)V

    .line 68
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->controls:Landroid/widget/LinearLayout;

    .line 69
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->controls:Landroid/widget/LinearLayout;

    const/16 v9, 0x10

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 70
    invoke-virtual/range {p2 .. p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v8

    const/16 v11, 0x2c

    const/4 v13, -0x1

    if-le v8, v7, :cond_a

    .line 71
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 72
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 73
    iget-boolean v14, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    if-eqz v14, :cond_2

    .line 74
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 75
    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 76
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x40400000    # 3.0f

    invoke-direct {v15, v6, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v8, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->headerBadge(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v8

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v12, v6, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    iput-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->retroArchLink:Landroid/view/View;

    .line 79
    goto :goto_4

    .line 80
    :cond_2
    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    .line 81
    if-eqz v4, :cond_3

    const/16 v14, 0x4a

    goto :goto_2

    :cond_3
    const/16 v14, 0x5f

    :goto_2
    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->dp(Landroid/content/Context;I)I

    move-result v14

    iput v14, v12, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 82
    invoke-virtual {v8, v12}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->controls:Landroid/widget/LinearLayout;

    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->controls:Landroid/widget/LinearLayout;

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->headerBadge(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v12

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    .line 85
    if-eqz v4, :cond_4

    const/16 v15, 0x1a

    goto :goto_3

    :cond_4
    const/16 v15, 0x1e

    :goto_3
    invoke-static {v1, v15}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-direct {v14, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 84
    invoke-virtual {v8, v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    :goto_4
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 88
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 89
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->controls:Landroid/widget/LinearLayout;

    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 90
    instance-of v12, v8, Landroid/view/ViewGroup;

    if-eqz v12, :cond_a

    check-cast v8, Landroid/view/ViewGroup;

    invoke-virtual {v8}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v12

    if-lt v12, v10, :cond_a

    .line 91
    invoke-virtual {v8, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    iput-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeLabel:Landroid/view/View;

    .line 92
    invoke-virtual {v8, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    iput-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeButton:Landroid/view/View;

    .line 93
    iget-boolean v12, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    if-nez v12, :cond_5

    .line 94
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeButton:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    .line 95
    invoke-static {v1, v11}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->dp(Landroid/content/Context;I)I

    move-result v14

    iput v14, v12, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 96
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeButton:Landroid/view/View;

    invoke-virtual {v14, v12}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 97
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeButton:Landroid/view/View;

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-virtual {v12, v14, v6, v15, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 99
    :cond_5
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeLabel:Landroid/view/View;

    if-eqz p4, :cond_6

    move v14, v6

    goto :goto_5

    :cond_6
    const/16 v14, 0x8

    :goto_5
    invoke-virtual {v12, v14}, Landroid/view/View;->setVisibility(I)V

    .line 100
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeButton:Landroid/view/View;

    if-eqz p4, :cond_7

    move v14, v6

    goto :goto_6

    :cond_7
    const/16 v14, 0x8

    :goto_6
    invoke-virtual {v12, v14}, Landroid/view/View;->setVisibility(I)V

    .line 101
    invoke-virtual {v8}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v12

    if-lt v12, v7, :cond_a

    .line 102
    invoke-virtual {v8, v10}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    iput-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoLabel:Landroid/view/View;

    .line 103
    const/4 v10, 0x3

    invoke-virtual {v8, v10}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoSwitch:Landroid/view/View;

    .line 104
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoLabel:Landroid/view/View;

    if-eqz p4, :cond_8

    move v10, v6

    goto :goto_7

    :cond_8
    const/16 v10, 0x8

    :goto_7
    invoke-virtual {v8, v10}, Landroid/view/View;->setVisibility(I)V

    .line 105
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoSwitch:Landroid/view/View;

    if-eqz p4, :cond_9

    move v10, v6

    goto :goto_8

    :cond_9
    const/16 v10, 0x8

    :goto_8
    invoke-virtual {v8, v10}, Landroid/view/View;->setVisibility(I)V

    .line 109
    :cond_a
    const/4 v8, -0x2

    if-nez p4, :cond_11

    .line 110
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 111
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 112
    if-eqz v4, :cond_b

    goto :goto_9

    :cond_b
    const/16 v7, 0x8

    :goto_9
    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->dp(Landroid/content/Context;I)I

    move-result v7

    .line 113
    invoke-virtual {v10, v7, v6, v7, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 114
    const-string v7, "Choose library theme"

    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 115
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 116
    const-string v12, "Theme:"

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    invoke-virtual {v7, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 118
    iget-boolean v12, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    const/high16 v15, 0x41600000    # 14.0f

    if-eqz v12, :cond_c

    const/high16 v12, 0x41300000    # 11.0f

    goto :goto_a

    :cond_c
    move v12, v15

    :goto_a
    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 119
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 120
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 121
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->themeName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " \u25be"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 122
    const/16 v11, 0xa0

    const/16 v12, 0xff

    const/16 v14, 0x50

    invoke-static {v14, v11, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v11

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 123
    iget-boolean v11, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    if-eqz v11, :cond_d

    const/high16 v11, 0x41300000    # 11.0f

    goto :goto_b

    :cond_d
    move v11, v15

    :goto_b
    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 124
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 125
    const/4 v11, 0x6

    invoke-static {v1, v11}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-virtual {v7, v11, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 126
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 127
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda1;

    invoke-direct {v7, v1, v10}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 145
    iput-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->themePicker:Landroid/view/View;

    .line 146
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->controls:Landroid/widget/LinearLayout;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->listTheme(Landroid/content/Context;)Z

    move-result v7

    if-eqz v7, :cond_11

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoLabel:Landroid/view/View;

    if-eqz v7, :cond_11

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoSwitch:Landroid/view/View;

    if-eqz v7, :cond_11

    .line 148
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoLabel:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    check-cast v7, Landroid/view/ViewGroup;

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoLabel:Landroid/view/View;

    invoke-virtual {v7, v10}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 149
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoSwitch:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    check-cast v7, Landroid/view/ViewGroup;

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoSwitch:Landroid/view/View;

    invoke-virtual {v7, v10}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 150
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoLabel:Landroid/view/View;

    invoke-virtual {v7, v6}, Landroid/view/View;->setVisibility(I)V

    .line 151
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoSwitch:Landroid/view/View;

    invoke-virtual {v7, v6}, Landroid/view/View;->setVisibility(I)V

    .line 152
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoLabel:Landroid/view/View;

    instance-of v7, v7, Landroid/widget/TextView;

    if-eqz v7, :cond_f

    .line 153
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoLabel:Landroid/view/View;

    check-cast v7, Landroid/widget/TextView;

    iget-boolean v10, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    if-eqz v10, :cond_e

    const/high16 v14, 0x41300000    # 11.0f

    goto :goto_c

    :cond_e
    move v14, v15

    :goto_c
    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 154
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoLabel:Landroid/view/View;

    check-cast v7, Landroid/widget/TextView;

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 156
    :cond_f
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoSwitch:Landroid/view/View;

    const-string v9, "Auto launch games"

    invoke-virtual {v7, v9}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 157
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->controls:Landroid/widget/LinearLayout;

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoLabel:Landroid/view/View;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->controls:Landroid/widget/LinearLayout;

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoSwitch:Landroid/view/View;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v4, :cond_10

    const/16 v11, 0x2c

    goto :goto_d

    :cond_10
    const/16 v11, 0x30

    :goto_d
    invoke-static {v1, v11}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-direct {v10, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    :cond_11
    move v4, v6

    :goto_e
    invoke-virtual/range {p2 .. p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v7

    if-ge v4, v7, :cond_13

    .line 162
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 163
    instance-of v9, v7, Landroid/widget/TextView;

    if-eqz v9, :cond_12

    move-object v9, v7

    check-cast v9, Landroid/widget/TextView;

    invoke-virtual {v9}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v10

    const-string v11, "Systems"

    invoke-virtual {v11, v10}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_12

    .line 164
    iput-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->libraryTab:Landroid/view/View;

    .line 165
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->libraryTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    :cond_12
    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    .line 168
    :cond_13
    invoke-static/range {p1 .. p2}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->styleNavigation(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 169
    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    if-eqz v4, :cond_14

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->themePicker:Landroid/view/View;

    if-eqz v4, :cond_14

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->libraryTab:Landroid/view/View;

    if-eqz v4, :cond_14

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->listTheme(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_14

    .line 170
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->controls:Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->themePicker:Landroid/view/View;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 171
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->themePicker:Landroid/view/View;

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->libraryTab:Landroid/view/View;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v7

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 173
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->libraryTab:Landroid/view/View;

    const/16 v7, 0x8

    invoke-virtual {v4, v7}, Landroid/view/View;->setVisibility(I)V

    .line 175
    :cond_14
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->controls:Landroid/widget/LinearLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->divider:Landroid/view/View;

    .line 177
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->divider:Landroid/view/View;

    const/16 v7, 0xc1

    const/16 v9, 0xe6

    const/16 v10, 0xa3

    invoke-static {v10, v7, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 178
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->divider:Landroid/view/View;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v13, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v7, "drawable"

    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "about_background"

    invoke-virtual {v4, v10, v7, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 180
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-static {v7, v4}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 181
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->sourceWidth:I

    .line 182
    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->sourceWidth:I

    const/16 v9, 0x5a

    invoke-static {v4, v6, v6, v7, v9}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 183
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->artwork:Landroid/widget/ImageView;

    .line 184
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->artwork:Landroid/widget/ImageView;

    invoke-virtual {v6, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 185
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->artwork:Landroid/widget/ImageView;

    sget-object v6, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 186
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->artwork:Landroid/widget/ImageView;

    const-string v6, "PixelNavigator"

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 187
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->artwork:Landroid/widget/ImageView;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->version:Landroid/widget/ImageView;

    .line 189
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->version:Landroid/widget/ImageView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "v"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->pixelVersion(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 190
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->version:Landroid/widget/ImageView;

    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 191
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->version:Landroid/widget/ImageView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Version "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 192
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->version:Landroid/widget/ImageView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->retroArchLink:Landroid/view/View;

    if-eqz v1, :cond_15

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->retroArchLink:Landroid/view/View;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    :cond_15
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->controls:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->bringToFront()V

    .line 195
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v13, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    return-void
.end method

.method public static apply(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 8

    .line 38
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->applyPageBackground(Landroid/view/View;)V

    .line 39
    const-string v0, "ABOUT"

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 40
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/LinearLayout;

    .line 41
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 42
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 43
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 44
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SYSTEMS"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 45
    :cond_1
    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 46
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 47
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 48
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->displayId(Landroid/content/Context;)I

    move-result v3

    const/4 v5, 0x4

    if-ne v3, v5, :cond_2

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 49
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41e00000    # 28.0f

    mul-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    goto :goto_0

    :cond_2
    move v3, v0

    .line 50
    :goto_0
    nop

    .line 51
    const-string v5, "SECRETS"

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    move v5, v0

    goto :goto_1

    :cond_3
    move v5, v1

    .line 50
    :goto_1
    invoke-virtual {v7, v1, v3, v1, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 52
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;

    .line 53
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    xor-int/lit8 v6, p3, 0x1

    move-object v2, v1

    move-object v3, p0

    move-object v5, p2

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, p3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 52
    invoke-virtual {p1, v1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 56
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 57
    return-void
.end method

.method public static applyBackground(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 199
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->applyPageBackground(Landroid/view/View;)V

    .line 200
    return-void
.end method

.method private static applyPageBackground(Landroid/view/View;)V
    .locals 3

    .line 203
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 204
    instance-of v1, v0, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/graphics/drawable/ColorDrawable;

    .line 205
    invoke-virtual {v0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v0

    const/high16 v1, -0x1000000

    if-ne v0, v1, :cond_0

    .line 206
    const/4 v0, 0x7

    const/16 v1, 0x11

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 208
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 209
    check-cast p0, Landroid/view/ViewGroup;

    .line 210
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 211
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->applyPageBackground(Landroid/view/View;)V

    .line 210
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 214
    :cond_1
    return-void
.end method

.method public static bindGameTap(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Object;Z)V
    .locals 1

    .line 216
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p3, p2}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;ZLjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 232
    return-void
.end method

.method public static cardWidth(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    .line 316
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->displayId(Landroid/content/Context;)I

    move-result v0

    .line 317
    const-string v1, "pixelnavigator_settings"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 318
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->isFamilyMode(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "family_width_display_"

    goto :goto_0

    :cond_0
    const-string v2, "card_width_display_"

    .line 319
    :goto_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->isFamilyMode(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "3x"

    goto :goto_1

    :cond_1
    if-nez v0, :cond_2

    const-string p0, "6x"

    goto :goto_1

    :cond_2
    const-string p0, "2x"

    .line 320
    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0, p0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static cleanTheme(Landroid/content/Context;)Z
    .locals 3

    .line 252
    const-string v0, "pixelnavigator_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 253
    const-string v0, "library_theme"

    const-string v2, "systems"

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 254
    const-string v0, "clean"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "list_clean"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private static current(Landroid/content/Context;)Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;
    .locals 2

    .line 334
    instance-of v0, p0, Landroid/app/Activity;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 335
    :cond_0
    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 336
    const-string v0, "pixelnavigator_shell_header"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 337
    instance-of v0, p0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;

    if-eqz v0, :cond_1

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;

    :cond_1
    return-object v1
.end method

.method private static displayId(Landroid/content/Context;)I
    .locals 1

    .line 234
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 235
    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    return p0

    .line 237
    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 241
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static familiesTheme(Landroid/content/Context;)Z
    .locals 3

    .line 245
    const-string v0, "pixelnavigator_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 246
    const-string v0, "library_theme"

    const-string v2, "systems"

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 247
    const-string v0, "families"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "clean"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 248
    const-string v0, "list"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "list_clean"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 v1, 0x1

    .line 247
    :cond_1
    return v1
.end method

.method public static familyColumns(Landroid/content/Context;)I
    .locals 3

    .line 324
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->displayId(Landroid/content/Context;)I

    move-result v0

    .line 325
    const-string v1, "pixelnavigator_settings"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "family_width_display_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 326
    const-string v1, "3x"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "x"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 328
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 329
    goto :goto_0

    :catch_0
    move-exception p0

    const/4 p0, 0x3

    .line 330
    :goto_0
    const/4 v0, 0x6

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static hideGameCountLabels(Landroid/app/Activity;Landroid/view/View;)V
    .locals 2

    .line 286
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->hideGameCounts(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 287
    :cond_0
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 288
    move-object v0, p1

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 289
    const-string v1, "(?i)([0-9]+|X|No) games?"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 291
    :cond_1
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 292
    check-cast p1, Landroid/view/ViewGroup;

    .line 293
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 294
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->hideGameCountLabels(Landroid/app/Activity;Landroid/view/View;)V

    .line 293
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 296
    :cond_2
    return-void
.end method

.method public static hideGameCounts(Landroid/content/Context;)Z
    .locals 2

    .line 281
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cleanTheme(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "pixelnavigator_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 282
    const-string v0, "hide_game_count"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 v1, 0x1

    .line 281
    :cond_1
    return v1
.end method

.method private static isFamilyMode(Landroid/content/Context;)Z
    .locals 0

    .line 341
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->current(Landroid/content/Context;)Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;

    move-result-object p0

    .line 342
    if-eqz p0, :cond_0

    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->familyMode:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$apply$0(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 56
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->hideGameCountLabels(Landroid/app/Activity;Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$bindGameTap$3(Landroid/app/Activity;ZLjava/lang/Object;Landroid/view/View;)V
    .locals 3

    .line 217
    const-string v0, "pixelnavigator_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 218
    const-string v1, "quick_launch"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 219
    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_1

    .line 224
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string p3, "launchGame"

    .line 225
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, p3, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 226
    invoke-virtual {p1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 227
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 230
    goto :goto_0

    .line 228
    :catch_0
    move-exception p1

    .line 229
    const-string p1, "Could not open this game"

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 231
    :goto_0
    return-void

    .line 220
    :cond_1
    :goto_1
    invoke-virtual {p3}, Landroid/view/View;->performLongClick()Z

    .line 221
    return-void
.end method

.method static synthetic lambda$new$1(Landroid/app/Activity;I)V
    .locals 5

    .line 130
    const-string v0, "list"

    const-string v1, "list_clean"

    const-string v2, "systems"

    const-string v3, "families"

    const-string v4, "clean"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 131
    const-string v1, "pixelnavigator_settings"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    aget-object v0, v0, p1

    .line 132
    const-string v3, "library_theme"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 133
    const/4 v1, 0x2

    const/4 v3, 0x1

    if-eq p1, v1, :cond_0

    const/4 v1, 0x4

    if-ne p1, v1, :cond_1

    :cond_0
    const-string p1, "hide_game_count"

    invoke-interface {v0, p1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 134
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 136
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "refreshVisibleLibrary"

    new-array v1, v2, [Ljava/lang/Class;

    .line 137
    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 138
    invoke-virtual {p1, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 139
    new-array v0, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 142
    goto :goto_0

    .line 140
    :catch_0
    move-exception p1

    .line 141
    const-string v0, "Could not change theme"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    :goto_0
    return-void
.end method

.method static synthetic lambda$new$2(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 4

    .line 128
    const-string p2, "List"

    const-string v0, "List Clean"

    const-string v1, "Systems"

    const-string v2, "Families"

    const-string v3, "Clean"

    filled-new-array {v1, v2, v3, p2, v0}, [Ljava/lang/String;

    move-result-object p2

    .line 129
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->themeIndex(Landroid/content/Context;)I

    move-result v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;)V

    .line 128
    invoke-static {p0, p1, p2, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->show(Landroid/app/Activity;Landroid/view/View;[Ljava/lang/String;ILcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;)V

    .line 144
    return-void
.end method

.method static synthetic lambda$showGameCardControl$4(Landroid/app/Activity;)V
    .locals 1

    .line 368
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->hideGameCountLabels(Landroid/app/Activity;Landroid/view/View;)V

    return-void
.end method

.method private static libraryTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 277
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->listTheme(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "GAMES"

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->familiesTheme(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "GAME FAMILIES"

    goto :goto_0

    :cond_1
    const-string p0, "Systems"

    :goto_0
    return-object p0
.end method

.method public static listTheme(Landroid/content/Context;)Z
    .locals 3

    .line 258
    const-string v0, "pixelnavigator_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 259
    const-string v0, "library_theme"

    const-string v2, "systems"

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 260
    const-string v0, "list"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "list_clean"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public static saveCardWidth(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 409
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->isFamilyMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "family_width_display_"

    goto :goto_0

    :cond_0
    const-string v0, "card_width_display_"

    .line 410
    :goto_0
    const-string v1, "pixelnavigator_settings"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 411
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->displayId(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 412
    return-void
.end method

.method private setLibraryScroll(Landroid/app/Activity;Z)V
    .locals 6

    .line 388
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->content:Landroid/view/View;

    instance-of v0, v0, Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 389
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->content:Landroid/view/View;

    check-cast v0, Landroid/widget/FrameLayout;

    .line 390
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    return-void

    .line 391
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 392
    const/4 v4, -0x1

    if-eqz p2, :cond_2

    instance-of v5, v3, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_2

    .line 393
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 394
    new-instance p2, Landroid/widget/ScrollView;

    invoke-direct {p2, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 395
    invoke-virtual {p2, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 396
    invoke-virtual {p2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 397
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 398
    :cond_2
    if-nez p2, :cond_4

    instance-of p1, v3, Landroid/widget/ScrollView;

    if-eqz p1, :cond_4

    .line 399
    check-cast v3, Landroid/widget/ScrollView;

    .line 400
    invoke-virtual {v3, v1}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 401
    if-nez p1, :cond_3

    return-void

    .line 402
    :cond_3
    invoke-virtual {v3, p1}, Landroid/widget/ScrollView;->removeView(Landroid/view/View;)V

    .line 403
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 404
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 398
    :cond_4
    :goto_0
    nop

    .line 406
    :goto_1
    return-void
.end method

.method public static showFamiliesHubControl(Landroid/app/Activity;)V
    .locals 5

    .line 372
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->current(Landroid/content/Context;)Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;

    move-result-object v0

    .line 373
    if-nez v0, :cond_0

    return-void

    .line 374
    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->familyMode:Z

    .line 375
    invoke-direct {v0, p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->setLibraryScroll(Landroid/app/Activity;Z)V

    .line 376
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->themePicker:Landroid/view/View;

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->themePicker:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 377
    :cond_1
    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    const/16 v3, 0x8

    if-eqz v2, :cond_2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->libraryTab:Landroid/view/View;

    if-eqz v2, :cond_2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->libraryTab:Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 378
    :cond_2
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeLabel:Landroid/view/View;

    if-eqz v2, :cond_3

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeLabel:Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 379
    :cond_3
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeButton:Landroid/view/View;

    if-eqz v2, :cond_4

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeButton:Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 380
    :cond_4
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoLabel:Landroid/view/View;

    if-eqz v2, :cond_6

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoLabel:Landroid/view/View;

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->listTheme(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_5

    move v4, v1

    goto :goto_0

    :cond_5
    move v4, v3

    :goto_0
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 381
    :cond_6
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoSwitch:Landroid/view/View;

    if-eqz v2, :cond_8

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoSwitch:Landroid/view/View;

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->listTheme(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_7

    move v3, v1

    :cond_7
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 382
    :cond_8
    iget-boolean p0, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    if-eqz p0, :cond_9

    iget-object p0, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->content:Landroid/view/View;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->content:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->content:Landroid/view/View;

    .line 383
    invoke-virtual {v3}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->content:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    .line 382
    invoke-virtual {p0, v2, v1, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 384
    :cond_9
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->requestLayout()V

    .line 385
    return-void
.end method

.method public static showGameCardControl(Landroid/app/Activity;Z)V
    .locals 6

    .line 346
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const-string v1, "pixelnavigator_shell_header"

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 347
    instance-of v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;

    if-nez v1, :cond_0

    return-void

    .line 348
    :cond_0
    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;

    .line 349
    iput-boolean p1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->familyMode:Z

    .line 350
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->themePicker:Landroid/view/View;

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->themePicker:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 351
    :cond_1
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->libraryTab:Landroid/view/View;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->libraryTab:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 352
    :cond_2
    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->setLibraryScroll(Landroid/app/Activity;Z)V

    .line 353
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeLabel:Landroid/view/View;

    if-eqz v1, :cond_3

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeLabel:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 354
    :cond_3
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeButton:Landroid/view/View;

    if-eqz v1, :cond_4

    .line 355
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeButton:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 356
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeButton:Landroid/view/View;

    instance-of v1, v1, Landroid/widget/TextView;

    if-eqz v1, :cond_4

    .line 357
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeButton:Landroid/view/View;

    check-cast v1, Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardWidth(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "  \u25be"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 359
    :cond_4
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoLabel:Landroid/view/View;

    if-eqz v1, :cond_5

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoLabel:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 360
    :cond_5
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoSwitch:Landroid/view/View;

    if-eqz v1, :cond_6

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->autoSwitch:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 361
    :cond_6
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    if-eqz v1, :cond_7

    .line 362
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->content:Landroid/view/View;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->content:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->content:Landroid/view/View;

    .line 363
    invoke-virtual {v4}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->content:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getPaddingBottom()I

    move-result v5

    .line 362
    invoke-virtual {v1, v3, v2, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 364
    if-eqz p1, :cond_7

    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->content:Landroid/view/View;

    instance-of p1, p1, Landroid/widget/ScrollView;

    if-eqz p1, :cond_7

    .line 365
    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->content:Landroid/view/View;

    check-cast p1, Landroid/widget/ScrollView;

    invoke-virtual {p1, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 367
    :cond_7
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->requestLayout()V

    .line 368
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->post(Ljava/lang/Runnable;)Z

    .line 369
    return-void
.end method

.method public static styleNavigation(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 7

    .line 299
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->displayId(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    .line 300
    :goto_0
    move v1, v3

    :goto_1
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    if-ge v1, v4, :cond_5

    .line 301
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 302
    instance-of v5, v4, Landroid/widget/TextView;

    if-nez v5, :cond_1

    goto :goto_3

    .line 303
    :cond_1
    check-cast v4, Landroid/widget/TextView;

    .line 304
    const-string v5, "Systems"

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "GAME FAMILIES"

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "GAMES"

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 305
    :cond_2
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->libraryTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 306
    :cond_3
    if-eqz v0, :cond_4

    const/high16 v5, 0x41300000    # 11.0f

    goto :goto_2

    :cond_4
    const/high16 v5, 0x41600000    # 14.0f

    :goto_2
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 307
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 308
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 309
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 310
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setMinimumWidth(I)V

    .line 311
    const/16 v5, 0x8

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v4, v6, v3, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 300
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 313
    :cond_5
    return-void
.end method

.method private static themeIndex(Landroid/content/Context;)I
    .locals 2

    .line 264
    const-string v0, "pixelnavigator_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 265
    const-string v0, "library_theme"

    const-string v1, "systems"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 266
    const-string v0, "list_clean"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x4

    return p0

    .line 267
    :cond_0
    const-string v0, "list"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x3

    return p0

    .line 268
    :cond_1
    const-string v0, "clean"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p0, 0x2

    return p0

    .line 269
    :cond_2
    const-string v0, "families"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static themeName(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    .line 273
    const-string v0, "List"

    const-string v1, "List Clean"

    const-string v2, "Systems"

    const-string v3, "Families"

    const-string v4, "Clean"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->themeIndex(Landroid/content/Context;)I

    move-result p0

    aget-object p0, v0, p0

    return-object p0
.end method


# virtual methods
.method synthetic lambda$onMeasure$5$com-chimeragaming-pixelnavigator-ui-ShellHeader()V
    .locals 3

    .line 418
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 419
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->displayId(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    if-eq v1, v2, :cond_1

    .line 420
    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V

    .line 421
    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 16

    .line 415
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->displayRefreshScheduled:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->displayId(Landroid/content/Context;)I

    move-result v1

    const/4 v4, 0x4

    if-ne v1, v4, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    if-eq v1, v4, :cond_1

    .line 416
    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->displayRefreshScheduled:Z

    .line 417
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;)V

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->post(Ljava/lang/Runnable;)Z

    .line 423
    :cond_1
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 424
    int-to-float v4, v1

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->sourceWidth:I

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 425
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    .line 426
    const/high16 v6, 0x42d20000    # 105.0f

    mul-float/2addr v6, v4

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 427
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    .line 428
    invoke-virtual {v7, v4, v4}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 429
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->artwork:Landroid/widget/ImageView;

    invoke-virtual {v8, v7}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 430
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->version:Landroid/widget/ImageView;

    invoke-virtual {v7}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroid/widget/FrameLayout$LayoutParams;

    .line 431
    const/high16 v8, 0x42d80000    # 108.0f

    mul-float/2addr v8, v4

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 432
    const/high16 v8, 0x41a80000    # 21.0f

    mul-float/2addr v8, v4

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 433
    const v8, 0x43d98000    # 435.0f

    mul-float/2addr v8, v4

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 434
    const/high16 v8, 0x42400000    # 48.0f

    mul-float/2addr v8, v4

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 435
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->controls:Landroid/widget/LinearLayout;

    invoke-static {v3, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    const/high16 v9, 0x42200000    # 40.0f

    mul-float/2addr v9, v5

    .line 436
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    const/high16 v11, 0x40000000    # 2.0f

    invoke-static {v10, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v10

    .line 435
    invoke-virtual {v7, v8, v10}, Landroid/widget/LinearLayout;->measure(II)V

    .line 437
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->navigation:Landroid/widget/LinearLayout;

    invoke-static {v3, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    .line 438
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v10, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v10

    .line 437
    invoke-virtual {v7, v8, v10}, Landroid/widget/LinearLayout;->measure(II)V

    .line 439
    const v7, 0x440a8000    # 554.0f

    mul-float/2addr v7, v4

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 440
    nop

    .line 441
    iget-boolean v8, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    if-eqz v8, :cond_2

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->retroArchLink:Landroid/view/View;

    if-eqz v8, :cond_2

    .line 442
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->retroArchLink:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/FrameLayout$LayoutParams;

    .line 443
    const/high16 v10, 0x43b40000    # 360.0f

    mul-float/2addr v10, v4

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    iput v10, v8, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 444
    const/high16 v10, 0x42b40000    # 90.0f

    mul-float/2addr v10, v4

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    iput v10, v8, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 445
    iput v7, v8, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 446
    const/high16 v10, 0x40000000    # 2.0f

    mul-float/2addr v10, v4

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    iput v10, v8, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 447
    const/high16 v8, 0x44610000    # 900.0f

    mul-float/2addr v8, v4

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    goto :goto_1

    .line 449
    :cond_2
    move v8, v7

    :goto_1
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->controls:Landroid/widget/LinearLayout;

    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v10

    .line 450
    iget-boolean v12, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    if-eqz v12, :cond_4

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeLabel:Landroid/view/View;

    if-eqz v12, :cond_3

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->cardSizeLabel:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v12

    if-eqz v12, :cond_5

    :cond_3
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->themePicker:Landroid/view/View;

    if-eqz v12, :cond_4

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->themePicker:Landroid/view/View;

    .line 451
    invoke-virtual {v12}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v12

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->controls:Landroid/widget/LinearLayout;

    if-ne v12, v13, :cond_4

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->themePicker:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v12

    if-eqz v12, :cond_5

    :cond_4
    if-lez v10, :cond_6

    add-int v12, v7, v10

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->navigation:Landroid/widget/LinearLayout;

    .line 453
    invoke-virtual {v13}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v13

    add-int/2addr v12, v13

    const/high16 v13, 0x41400000    # 12.0f

    mul-float/2addr v13, v5

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    add-int/2addr v12, v13

    if-le v12, v1, :cond_6

    :cond_5
    move v12, v2

    goto :goto_2

    :cond_6
    move v12, v3

    .line 454
    :goto_2
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->controls:Landroid/widget/LinearLayout;

    invoke-virtual {v13}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    check-cast v13, Landroid/widget/FrameLayout$LayoutParams;

    .line 455
    iput v10, v13, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 456
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v14

    iput v14, v13, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 457
    if-eqz v12, :cond_7

    move v14, v3

    goto :goto_3

    :cond_7
    move v14, v7

    :goto_3
    iput v14, v13, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 458
    const/high16 v14, 0x40800000    # 4.0f

    if-eqz v12, :cond_8

    move v15, v6

    goto :goto_4

    :cond_8
    mul-float v15, v5, v14

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    :goto_4
    iput v15, v13, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 459
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->navigation:Landroid/widget/LinearLayout;

    invoke-virtual {v15}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v15

    check-cast v15, Landroid/widget/FrameLayout$LayoutParams;

    .line 460
    iget-boolean v11, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    if-eqz v11, :cond_9

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->retroArchLink:Landroid/view/View;

    if-eqz v11, :cond_9

    .line 461
    move v7, v8

    goto :goto_5

    :cond_9
    if-eqz v12, :cond_a

    goto :goto_5

    :cond_a
    add-int/2addr v7, v10

    :goto_5
    iput v7, v15, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 462
    iget-boolean v7, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->bottomDisplay:Z

    if-eqz v7, :cond_b

    const/16 v7, 0x1c

    goto :goto_6

    :cond_b
    const/16 v7, 0xa

    :goto_6
    int-to-float v7, v7

    mul-float/2addr v7, v5

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v15, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 463
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->displayId(Landroid/content/Context;)I

    move-result v7

    if-nez v7, :cond_c

    mul-float v7, v5, v14

    goto :goto_7

    :cond_c
    mul-float v7, v4, v14

    :goto_7
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v15, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 464
    iget v7, v15, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    sub-int v7, v1, v7

    iget v8, v15, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    sub-int/2addr v7, v8

    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    iput v7, v15, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 465
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->displayId(Landroid/content/Context;)I

    move-result v7

    if-nez v7, :cond_d

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v7

    goto :goto_8

    :cond_d
    const/high16 v7, 0x42a00000    # 80.0f

    mul-float/2addr v7, v4

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    :goto_8
    iput v7, v15, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 466
    if-eqz v12, :cond_e

    iget v7, v13, Landroid/widget/FrameLayout$LayoutParams;->height:I

    mul-float/2addr v5, v14

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/2addr v7, v5

    add-int/2addr v6, v7

    .line 467
    :cond_e
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->divider:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 468
    const/high16 v7, 0x42940000    # 74.0f

    mul-float/2addr v7, v4

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    sub-int/2addr v1, v7

    iput v1, v5, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 469
    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v5, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 470
    const/high16 v1, 0x42140000    # 37.0f

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v5, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 471
    if-eqz v12, :cond_f

    iget v1, v5, Landroid/widget/FrameLayout$LayoutParams;->height:I

    sub-int v1, v6, v1

    goto :goto_9

    :cond_f
    const/high16 v1, 0x42ba0000    # 93.0f

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v1

    :goto_9
    iput v1, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 472
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->divider:Landroid/view/View;

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 473
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v6, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    move/from16 v2, p1

    invoke-super {v0, v2, v1}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 474
    return-void
.end method
