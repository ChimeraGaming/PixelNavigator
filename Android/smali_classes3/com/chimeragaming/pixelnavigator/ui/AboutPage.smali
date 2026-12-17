.class public final Lcom/chimeragaming/pixelnavigator/ui/AboutPage;
.super Landroid/widget/FrameLayout;
.source "AboutPage.java"


# instance fields
.field private final background:Landroid/widget/ImageView;

.field private final card:Landroid/widget/LinearLayout;

.field private final coffee:Landroid/widget/ImageView;

.field private faqPage:Landroid/view/View;

.field private final imageHeight:I

.field private final imageWidth:I

.field private landscapeBottom:I

.field private landscapeScale:F

.field private final navigation:Landroid/widget/LinearLayout;

.field private final secrets:Landroid/view/View;

.field private final versionLabel:Landroid/widget/ImageView;


# direct methods
.method public static synthetic $r8$lambda$Pd0XiOzsXjoOZl6j5uNbGesrls0(Lcom/chimeragaming/pixelnavigator/ui/AboutPage;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->hideFaqPage()V

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 16

    .line 59
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 60
    const/4 v6, 0x2

    const/4 v7, 0x7

    const/16 v8, 0x11

    invoke-static {v6, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->setBackgroundColor(I)V

    .line 61
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->navigation:Landroid/widget/LinearLayout;

    .line 62
    invoke-static/range {p1 .. p2}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->styleNavigation(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 63
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$1;

    invoke-direct {v7, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/AboutPage;Landroid/content/Context;)V

    iput-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->background:Landroid/widget/ImageView;

    .line 84
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    .line 85
    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v9

    .line 84
    const-string v10, "about_background"

    const-string v11, "drawable"

    invoke-virtual {v7, v10, v11, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    .line 86
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->background:Landroid/widget/ImageView;

    invoke-virtual {v9, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 87
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->background:Landroid/widget/ImageView;

    sget-object v9, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v7, v9}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 88
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->background:Landroid/widget/ImageView;

    const-string v9, "PixelNavigator night landscape"

    invoke-virtual {v7, v9}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 89
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->background:Landroid/widget/ImageView;

    invoke-virtual {v7}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v7

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->imageWidth:I

    .line 90
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->background:Landroid/widget/ImageView;

    invoke-virtual {v7}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v7

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->imageHeight:I

    .line 91
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->background:Landroid/widget/ImageView;

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v9, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v9}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    .line 94
    const/16 v9, 0x2c

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v9

    const/16 v12, 0x30

    invoke-direct {v7, v10, v9, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 93
    invoke-virtual {v0, v2, v7}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->card:Landroid/widget/LinearLayout;

    .line 97
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->card:Landroid/widget/LinearLayout;

    const/4 v7, 0x1

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 98
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->card:Landroid/widget/LinearLayout;

    const/16 v9, 0x8

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v12

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v13

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v14

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v9

    invoke-virtual {v2, v12, v13, v14, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 99
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->card:Landroid/widget/LinearLayout;

    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 100
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->card:Landroid/widget/LinearLayout;

    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v13, 0x17c

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v13

    const/4 v14, -0x2

    invoke-direct {v12, v13, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v12}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->versionLabel:Landroid/widget/ImageView;

    .line 103
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->versionLabel:Landroid/widget/ImageView;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "v"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "-"

    invoke-virtual {v3, v13, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v15

    aget-object v15, v15, v9

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->pixelVersion(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v12

    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 104
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->versionLabel:Landroid/widget/ImageView;

    sget-object v12, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 105
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->versionLabel:Landroid/widget/ImageView;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Version "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 106
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->versionLabel:Landroid/widget/ImageView;

    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v15, 0x46

    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v15

    const/16 v6, 0xe

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v6

    invoke-direct {v12, v15, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v12}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    invoke-virtual {v3, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 108
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 109
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 111
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 112
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 113
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->card:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v10, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    :cond_0
    const-string v2, "Check Updates"

    invoke-direct {v0, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->styleButton(Landroid/view/View;Ljava/lang/String;)V

    .line 117
    const-string v2, "Check Updates. Hold to include prereleases."

    invoke-virtual {v4, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 118
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 119
    const-string v2, "GitHub"

    invoke-direct {v0, v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->styleButton(Landroid/view/View;Ljava/lang/String;)V

    .line 120
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 121
    const-string v6, "Current Changelog"

    invoke-direct {v0, v2, v6}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->styleButton(Landroid/view/View;Ljava/lang/String;)V

    .line 122
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda1;

    invoke-direct {v6, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 124
    const-string v6, "FAQ"

    invoke-direct {v0, v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->styleButton(Landroid/view/View;Ljava/lang/String;)V

    .line 125
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda2;

    invoke-direct {v6, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/ui/AboutPage;Landroid/app/Activity;)V

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 127
    const-string v8, "Request a game"

    invoke-direct {v0, v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->styleButton(Landroid/view/View;Ljava/lang/String;)V

    .line 128
    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda3;

    invoke-direct {v8, v1}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v6, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    const/4 v8, 0x5

    new-array v12, v8, [Landroid/view/View;

    aput-object v4, v12, v9

    aput-object v2, v12, v7

    const/4 v2, 0x2

    aput-object v3, v12, v2

    const/4 v2, 0x3

    aput-object v5, v12, v2

    const/4 v2, 0x4

    aput-object v6, v12, v2

    move v2, v9

    :goto_0
    if-ge v2, v8, :cond_1

    aget-object v3, v12, v2

    .line 131
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->card:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 132
    const/16 v6, 0x28

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v6

    invoke-direct {v5, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 131
    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 134
    :cond_1
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->coffee:Landroid/widget/ImageView;

    .line 135
    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    if-eqz v2, :cond_2

    move v9, v7

    .line 136
    :cond_2
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->coffee:Landroid/widget/ImageView;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    if-eqz v9, :cond_3

    const-string v4, "about_coffee_banner"

    goto :goto_1

    :cond_3
    const-string v4, "about_coffee_top"

    .line 137
    :goto_1
    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 136
    invoke-virtual {v3, v4, v11, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 138
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->coffee:Landroid/widget/ImageView;

    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 139
    if-nez v9, :cond_4

    .line 140
    new-instance v2, Landroid/graphics/ColorMatrix;

    const/16 v3, 0x14

    new-array v3, v3, [F

    fill-array-data v3, :array_0

    invoke-direct {v2, v3}, Landroid/graphics/ColorMatrix;-><init>([F)V

    .line 146
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->coffee:Landroid/widget/ImageView;

    new-instance v4, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v4, v2}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 147
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->coffee:Landroid/widget/ImageView;

    const v3, 0x3f333333    # 0.7f

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 149
    :cond_4
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->coffee:Landroid/widget/ImageView;

    const-string v3, "Buy me a coffee"

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 150
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->coffee:Landroid/widget/ImageView;

    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 151
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->coffee:Landroid/widget/ImageView;

    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 152
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->coffee:Landroid/widget/ImageView;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda4;

    invoke-direct {v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 154
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->coffee:Landroid/widget/ImageView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->secrets:Landroid/view/View;

    .line 156
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->secrets:Landroid/view/View;

    const-string v2, "Open secrets"

    invoke-virtual {v1, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 157
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->secrets:Landroid/view/View;

    invoke-virtual {v1, v7}, Landroid/view/View;->setClickable(Z)V

    .line 158
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->secrets:Landroid/view/View;

    invoke-virtual {v1, v7}, Landroid/view/View;->setFocusable(Z)V

    .line 159
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->secrets:Landroid/view/View;

    move-object/from16 v2, p6

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 160
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->secrets:Landroid/view/View;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x3c

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v3

    const/16 v4, 0x50

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x433e0000    # 190.0f
        0x0
        0x0
        0x0
        0x0
        0x43520000    # 210.0f
        0x0
        0x0
        0x0
        0x0
        0x436b0000    # 235.0f
        -0x41555561
        -0x41555561
        -0x41555561
        0x0
        0x437f0000    # 255.0f
    .end array-data
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/ui/AboutPage;)I
    .locals 0

    .line 30
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->landscapeBottom:I

    return p0
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/ui/AboutPage;)F
    .locals 0

    .line 30
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->landscapeScale:F

    return p0
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/ui/AboutPage;)I
    .locals 0

    .line 30
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->imageHeight:I

    return p0
.end method

.method private dp(I)I
    .locals 1

    .line 357
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private hideFaqPage()V
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->faqPage:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 182
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->faqPage:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->removeView(Landroid/view/View;)V

    .line 183
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->faqPage:Landroid/view/View;

    .line 184
    return-void
.end method

.method static synthetic lambda$new$0(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View;)Z
    .locals 0

    .line 118
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck;->start(Landroid/app/Activity;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$new$1(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 122
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->showChangelog(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$new$3(Landroid/app/Activity;Landroid/view/View;)V
    .locals 2

    .line 128
    new-instance p1, Landroid/content/Intent;

    .line 129
    const-string v0, "https://github.com/ChimeraGaming/PixelNavigator/issues"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 128
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic lambda$new$4(Landroid/app/Activity;Landroid/view/View;)V
    .locals 2

    .line 152
    new-instance p1, Landroid/content/Intent;

    .line 153
    const-string v0, "https://buymeacoffee.com/chimeragaming"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 152
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic lambda$showChangelog$6(Landroid/app/Activity;Landroid/app/AlertDialog;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 247
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 248
    if-nez p2, :cond_2

    .line 249
    const-string p2, "Could not"

    invoke-virtual {p3, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, "Exception"

    invoke-virtual {p3, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 253
    :cond_0
    invoke-virtual {p1, p3}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 250
    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 251
    const-string p1, "Could not load the latest GitHub release"

    invoke-static {p0, p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 257
    :cond_2
    :try_start_0
    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->showReleasePage(Landroid/app/Activity;Lorg/json/JSONObject;)V

    .line 258
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 262
    goto :goto_1

    .line 259
    :catch_0
    move-exception p2

    .line 260
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 261
    const-string p1, "Could not open the release changelog"

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    :cond_3
    :goto_1
    return-void
.end method

.method static synthetic lambda$showChangelog$7(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 9

    .line 207
    const-string v0, ""

    .line 208
    nop

    .line 210
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/net/URL;

    const-string v3, "https://api.github.com/repos/ChimeraGaming/PixelNavigator/releases/latest"

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 212
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 213
    const/16 v3, 0x2710

    :try_start_1
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 214
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 215
    const-string v3, "Accept"

    const-string v4, "application/vnd.github+json"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    const-string v3, "User-Agent"

    const-string v4, "PixelNavigator"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 218
    const/16 v4, 0x194

    if-ne v3, v4, :cond_0

    .line 219
    const-string v0, "No published GitHub release is available."

    goto/16 :goto_5

    .line 220
    :cond_0
    const/16 v4, 0xc8

    if-eq v3, v4, :cond_1

    .line 221
    const-string v0, "Could not load the latest GitHub release. Please try again."

    goto/16 :goto_5

    .line 223
    :cond_1
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 224
    :try_start_2
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 225
    const/16 v5, 0x1000

    :try_start_3
    new-array v5, v5, [B

    .line 227
    :goto_0
    invoke-virtual {v3, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_2

    const/4 v7, 0x0

    invoke-virtual {v4, v5, v7, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 228
    :cond_2
    new-instance v5, Lorg/json/JSONObject;

    const-string v6, "UTF-8"

    invoke-virtual {v4, v6}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 229
    nop

    .line 230
    :try_start_4
    const-string v1, "tag_name"

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 231
    const-string v6, "name"

    invoke-virtual {v5, v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 232
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    move-object v6, v1

    .line 233
    :cond_3
    const-string v7, "body"

    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 234
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    :goto_1
    goto :goto_2

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " ("

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :goto_2
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 235
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 236
    const-string v7, "This release has no changelog notes."

    goto :goto_3

    :cond_5
    nop

    :goto_3
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 237
    :try_start_5
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v3, :cond_6

    :try_start_6
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_4

    .line 239
    :catch_0
    move-exception v0

    goto :goto_a

    .line 242
    :cond_6
    :goto_4
    move-object v1, v5

    :goto_5
    if-eqz v2, :cond_9

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_c

    .line 223
    :catchall_0
    move-exception v0

    move-object v1, v5

    goto :goto_8

    :catchall_1
    move-exception v0

    move-object v1, v5

    goto :goto_6

    :catchall_2
    move-exception v0

    :goto_6
    :try_start_7
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception v4

    :try_start_8
    invoke-virtual {v0, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception v0

    :goto_8
    if-eqz v3, :cond_7

    :try_start_9
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_9

    :catchall_5
    move-exception v3

    :try_start_a
    invoke-virtual {v0, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_9
    throw v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 242
    :catchall_6
    move-exception p0

    move-object v1, v2

    goto :goto_d

    .line 239
    :catch_1
    move-exception v0

    move-object v5, v1

    :goto_a
    move-object v1, v2

    goto :goto_b

    .line 242
    :catchall_7
    move-exception p0

    goto :goto_d

    .line 239
    :catch_2
    move-exception v0

    move-object v5, v1

    .line 240
    :goto_b
    :try_start_b
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    .line 242
    if-eqz v1, :cond_8

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 244
    :cond_8
    move-object v1, v5

    :cond_9
    :goto_c
    nop

    .line 245
    nop

    .line 246
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, p1, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda9;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 266
    return-void

    .line 242
    :goto_d
    if-eqz v1, :cond_a

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 243
    :cond_a
    throw p0
.end method

.method static synthetic lambda$showReleasePage$8(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 283
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "invoke"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 284
    new-instance p2, Landroid/content/Intent;

    const-string p3, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p2, p3, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 285
    const-string p0, "kotlin.Unit"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string p1, "INSTANCE"

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 287
    :cond_0
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "hashCode"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 288
    :cond_1
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "equals"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x0

    aget-object p1, p4, p0

    if-ne p2, p1, :cond_2

    const/4 p0, 0x1

    :cond_2
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 289
    :cond_3
    const-string p0, "OpenRelease"

    return-object p0
.end method

.method public static pixelVersion(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 15

    .line 312
    const-string v8, "01110100011000101110100011000101110"

    const-string v9, "01110100011000101111000010000101110"

    const-string v0, "01110100011001110101110011000101110"

    const-string v1, "00100011000010000100001000010001110"

    const-string v2, "01110100010000100010001000100011111"

    const-string v3, "11110000010000101110000010000111110"

    const-string v4, "00010001100101010010111110001000010"

    const-string v5, "11111100001000011110000010000111110"

    const-string v6, "01110100001000011110100011000101110"

    const-string v7, "11111000010001000100010000100001000"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    .line 324
    nop

    .line 325
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    mul-int/lit8 v1, v1, 0x6

    mul-int/lit8 v1, v1, 0x3

    const/16 v2, 0x15

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 327
    new-instance v8, Landroid/graphics/Canvas;

    invoke-direct {v8, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 328
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9}, Landroid/graphics/Paint;-><init>()V

    .line 329
    const/4 v2, -0x1

    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 330
    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 331
    move v11, v10

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v11, v2, :cond_5

    .line 332
    invoke-virtual {p0, v11}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 333
    const/16 v3, 0x30

    if-lt v2, v3, :cond_0

    const/16 v3, 0x39

    if-gt v2, v3, :cond_0

    add-int/lit8 v2, v2, -0x30

    aget-object v2, v0, v2

    move-object v12, v2

    goto :goto_1

    .line 334
    :cond_0
    const/16 v3, 0x76

    if-ne v2, v3, :cond_1

    const-string v2, "00000000001000110001100010101000100"

    move-object v12, v2

    goto :goto_1

    .line 335
    :cond_1
    const-string v2, "00000000000000000000000000000000100"

    move-object v12, v2

    .line 336
    :goto_1
    move v13, v10

    :goto_2
    const/4 v2, 0x7

    if-ge v13, v2, :cond_4

    .line 337
    move v14, v10

    :goto_3
    const/4 v2, 0x5

    if-ge v14, v2, :cond_3

    .line 338
    mul-int/lit8 v2, v13, 0x5

    add-int/2addr v2, v14

    invoke-virtual {v12, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x31

    if-ne v2, v3, :cond_2

    .line 339
    mul-int/lit8 v2, v11, 0x6

    add-int/2addr v2, v14

    mul-int/lit8 v2, v2, 0x3

    .line 340
    int-to-float v3, v2

    mul-int/lit8 v4, v13, 0x3

    int-to-float v4, v4

    add-int/lit8 v2, v2, 0x3

    int-to-float v5, v2

    add-int/lit8 v2, v13, 0x1

    mul-int/lit8 v2, v2, 0x3

    int-to-float v6, v2

    move-object v2, v8

    move-object v7, v9

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 337
    :cond_2
    add-int/lit8 v14, v14, 0x1

    goto :goto_3

    .line 336
    :cond_3
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    .line 331
    :cond_4
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 345
    :cond_5
    return-object v1
.end method

.method public static populate(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 9

    .line 46
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 47
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/LinearLayout;

    .line 48
    invoke-virtual {p1, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 49
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 50
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 51
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;

    move-object v2, p1

    move-object v3, p0

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 53
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 54
    return-void
.end method

.method private static replaceReleaseHeading(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 301
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 302
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 304
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 305
    check-cast p0, Landroid/view/ViewGroup;

    .line 306
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 307
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->replaceReleaseHeading(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 306
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 310
    :cond_1
    return-void
.end method

.method public static settingsLabelWidth(Landroid/content/Context;)I
    .locals 4

    .line 348
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 349
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 350
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 351
    const-string v2, "Pickup Items & TMs"

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 352
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/lit8 p0, p0, 0x2

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v0, v2

    .line 353
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sub-int/2addr p0, v0

    .line 354
    const/4 v0, 0x0

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static showChangelog(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    .line 199
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 200
    const-string v0, "Current Changelog"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 201
    const-string v0, "Loading the latest GitHub release..."

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 202
    const-string v0, "Close"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 203
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 204
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->apply(Landroid/app/Dialog;)V

    .line 205
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda7;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    const-string p0, "CurrentChangelog"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 266
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 267
    return-void
.end method

.method private showFaqPage(Landroid/app/Activity;)V
    .locals 1

    .line 164
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->faqPage:Landroid/view/View;

    if-eqz v0, :cond_0

    return-void

    .line 165
    :cond_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/ui/AboutPage;)V

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->createPage(Landroid/app/Activity;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->faqPage:Landroid/view/View;

    .line 166
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->faqPage:Landroid/view/View;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 167
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->faqPage:Landroid/view/View;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/ui/AboutPage;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 172
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 174
    const/16 v0, 0x2c

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 175
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->faqPage:Landroid/view/View;

    invoke-virtual {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->navigation:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->bringToFront()V

    .line 177
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->faqPage:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 178
    return-void
.end method

.method private static showReleasePage(Landroid/app/Activity;Lorg/json/JSONObject;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 269
    const-string v0, "tag_name"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 270
    const-string v1, "name"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 271
    const-string v2, "body"

    const-string v3, ""

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 272
    const-string v3, "html_url"

    const-string v4, "https://github.com/ChimeraGaming/PixelNavigator/releases"

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 274
    const-string v3, "com.chimeragaming.pixelnavigator.updates.GitHubUpdateChecker$Result$UpdateAvailable"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 276
    const-string v4, "com.chimeragaming.pixelnavigator.updates.GitHubUpdateChecker$ApkAsset"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 278
    const-class v5, Ljava/lang/String;

    const-class v6, Ljava/lang/String;

    const-class v7, Ljava/lang/String;

    const-class v8, Ljava/lang/String;

    filled-new-array {v5, v6, v7, v8, v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    const/4 v5, 0x0

    filled-new-array {v0, v1, v2, p1, v5}, [Ljava/lang/Object;

    move-result-object v1

    .line 279
    invoke-virtual {v4, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 280
    const-string v2, "kotlin.jvm.functions.Function0"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 281
    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v5

    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda8;

    invoke-direct {v6, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage$$ExternalSyntheticLambda8;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-static {v4, v5, v6}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    .line 291
    const-string v4, "com.chimeragaming.pixelnavigator.updates.ReleaseChangelogDialog"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 293
    const-class v5, Landroid/content/Context;

    filled-new-array {v5, v3, v2, v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    filled-new-array {p0, v1, p1, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 294
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Dialog;

    .line 295
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    .line 296
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PixelNavigator "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " is available."

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " changelog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->replaceReleaseHeading(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    return-void
.end method

.method private styleButton(Landroid/view/View;Ljava/lang/String;)V
    .locals 4

    .line 187
    check-cast p1, Landroid/widget/Button;

    .line 188
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 189
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 190
    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextSize(F)V

    .line 191
    const/16 v0, 0xd2

    const/16 v1, 0xeb

    const/16 v2, 0xd7

    const/16 v3, 0xbe

    invoke-static {v2, v3, v0, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 192
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setMinWidth(I)V

    .line 193
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 194
    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v1

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v0

    invoke-virtual {p1, v1, p2, v0, p2}, Landroid/widget/Button;->setPadding(IIII)V

    .line 195
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 196
    return-void
.end method


# virtual methods
.method synthetic lambda$new$2$com-chimeragaming-pixelnavigator-ui-AboutPage(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 125
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->showFaqPage(Landroid/app/Activity;)V

    return-void
.end method

.method synthetic lambda$showFaqPage$5$com-chimeragaming-pixelnavigator-ui-AboutPage(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 168
    const/4 p1, 0x4

    if-eq p2, p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 169
    :cond_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->hideFaqPage()V

    .line 170
    :cond_1
    return p2
.end method

.method protected onMeasure(II)V
    .locals 17

    .line 362
    move-object/from16 v0, p0

    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 363
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    .line 364
    int-to-float v3, v1

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->imageWidth:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    int-to-float v4, v2

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->imageHeight:I

    int-to-float v5, v5

    div-float v5, v4, v5

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 365
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->imageWidth:I

    int-to-float v5, v5

    mul-float/2addr v5, v3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 366
    iget v6, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->imageHeight:I

    int-to-float v6, v6

    mul-float/2addr v6, v3

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 367
    sub-int v7, v1, v5

    div-int/lit8 v7, v7, 0x2

    .line 368
    new-instance v8, Landroid/graphics/Matrix;

    invoke-direct {v8}, Landroid/graphics/Matrix;-><init>()V

    .line 369
    invoke-virtual {v8, v3, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 370
    int-to-float v9, v7

    const/4 v10, 0x0

    invoke-virtual {v8, v9, v10}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 371
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->background:Landroid/widget/ImageView;

    invoke-virtual {v9, v8}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 373
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->versionLabel:Landroid/widget/ImageView;

    invoke-virtual {v8}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/FrameLayout$LayoutParams;

    .line 374
    const v9, 0x43d98000    # 435.0f

    mul-float/2addr v9, v3

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    add-int/2addr v9, v7

    iput v9, v8, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 375
    const/high16 v9, 0x42400000    # 48.0f

    mul-float/2addr v9, v3

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    iput v9, v8, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 376
    const/high16 v9, 0x42d80000    # 108.0f

    mul-float/2addr v9, v3

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    iput v9, v8, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 377
    const/high16 v9, 0x41a80000    # 21.0f

    mul-float/2addr v9, v3

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    iput v9, v8, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 379
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->navigation:Landroid/widget/LinearLayout;

    invoke-virtual {v8}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/FrameLayout$LayoutParams;

    .line 380
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->getContext()Landroid/content/Context;

    move-result-object v9

    check-cast v9, Landroid/app/Activity;

    invoke-virtual {v9}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v9

    invoke-interface {v9}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/Display;->getDisplayId()I

    move-result v9

    const/4 v11, 0x0

    const/4 v12, 0x4

    if-ne v9, v12, :cond_0

    const/4 v9, 0x1

    goto :goto_0

    :cond_0
    move v9, v11

    .line 381
    :goto_0
    const v13, 0x440a8000    # 554.0f

    mul-float/2addr v13, v3

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    add-int/2addr v13, v7

    iput v13, v8, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 382
    sub-int v13, v1, v7

    sub-int/2addr v13, v5

    if-eqz v9, :cond_1

    const/16 v14, 0x1c

    goto :goto_1

    :cond_1
    const/16 v14, 0xa

    :goto_1
    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v14

    add-int/2addr v13, v14

    iput v13, v8, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 383
    if-eqz v9, :cond_2

    const/high16 v12, 0x40800000    # 4.0f

    mul-float/2addr v12, v3

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    goto :goto_2

    :cond_2
    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v12

    :goto_2
    iput v12, v8, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 384
    iget v12, v8, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    sub-int v12, v1, v12

    iget v13, v8, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    sub-int/2addr v12, v13

    invoke-static {v11, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    iput v12, v8, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 385
    const/high16 v12, 0x42a00000    # 80.0f

    const/16 v13, 0x28

    if-eqz v9, :cond_3

    mul-float v9, v3, v12

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    goto :goto_3

    :cond_3
    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v9

    :goto_3
    iput v9, v8, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 387
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v8}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/FrameLayout$LayoutParams;

    .line 388
    const/16 v9, 0x1b8

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v9

    int-to-float v5, v5

    const v14, 0x3edc28f6    # 0.43f

    mul-float/2addr v14, v5

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-static {v9, v14}, Ljava/lang/Math;->min(II)I

    move-result v9

    iput v9, v8, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 389
    const v9, 0x3e99999a    # 0.3f

    mul-float/2addr v5, v9

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/2addr v5, v7

    iput v5, v8, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 390
    int-to-float v5, v6

    const v9, 0x3e23d70a    # 0.16f

    mul-float v14, v5, v9

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    iput v14, v8, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 391
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->card:Landroid/widget/LinearLayout;

    const/16 v15, 0x8

    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v10

    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v15

    invoke-virtual {v14, v10, v11, v15, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 392
    move v10, v11

    :goto_4
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v14

    if-ge v10, v14, :cond_4

    .line 393
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v14

    invoke-virtual {v14}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v14

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v15

    mul-float v16, v3, v12

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v15, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    iput v12, v14, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 392
    add-int/lit8 v10, v10, 0x1

    const/high16 v12, 0x42a00000    # 80.0f

    goto :goto_4

    .line 395
    :cond_4
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->getContext()Landroid/content/Context;

    move-result-object v10

    check-cast v10, Landroid/app/Activity;

    invoke-virtual {v10}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v10

    .line 396
    invoke-interface {v10}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v10

    invoke-virtual {v10}, Landroid/view/Display;->getDisplayId()I

    move-result v10

    if-eqz v10, :cond_5

    const/4 v10, 0x1

    goto :goto_5

    :cond_5
    move v10, v11

    .line 397
    :goto_5
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->coffee:Landroid/widget/ImageView;

    invoke-virtual {v12, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 398
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->coffee:Landroid/widget/ImageView;

    invoke-virtual {v12}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    check-cast v12, Landroid/widget/FrameLayout$LayoutParams;

    .line 399
    sub-int v13, v2, v6

    .line 400
    mul-float/2addr v4, v9

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/16 v9, 0x18

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v9

    sub-int/2addr v13, v9

    invoke-static {v11, v13}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static {v4, v9}, Ljava/lang/Math;->min(II)I

    move-result v4

    iput v4, v12, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 401
    iput v1, v12, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 402
    iget v4, v12, Landroid/widget/FrameLayout$LayoutParams;->width:I

    sub-int/2addr v1, v4

    div-int/lit8 v1, v1, 0x2

    iput v1, v12, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 403
    iget v1, v12, Landroid/widget/FrameLayout$LayoutParams;->height:I

    sub-int/2addr v2, v1

    const/16 v1, 0xc

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v1

    sub-int/2addr v2, v1

    iput v2, v12, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 404
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->coffee:Landroid/widget/ImageView;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 405
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->coffee:Landroid/widget/ImageView;

    if-eqz v10, :cond_6

    const/16 v2, 0xff

    const/16 v4, 0xdd

    invoke-static {v2, v4, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    goto :goto_6

    :cond_6
    move v2, v11

    :goto_6
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 406
    if-nez v10, :cond_7

    .line 407
    const/16 v1, 0x64

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->dp(I)I

    move-result v1

    iput v1, v12, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 408
    iget v1, v12, Landroid/widget/FrameLayout$LayoutParams;->width:I

    int-to-float v1, v1

    const/high16 v2, 0x42d40000    # 106.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x43480000    # 200.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v12, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 409
    iget v1, v8, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget v2, v8, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget v4, v12, Landroid/widget/FrameLayout$LayoutParams;->width:I

    sub-int/2addr v2, v4

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iput v1, v12, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 410
    const v1, 0x3f228f5c    # 0.635f

    mul-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v2, v12, Landroid/widget/FrameLayout$LayoutParams;->height:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, v12, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 412
    :cond_7
    if-eqz v10, :cond_8

    iget v11, v12, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    :cond_8
    iput v11, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->landscapeBottom:I

    .line 413
    iput v3, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->landscapeScale:F

    .line 414
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->background:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->invalidate()V

    .line 415
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->secrets:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 416
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->imageWidth:I

    int-to-float v2, v2

    const v4, 0x3dae147b    # 0.085f

    mul-float/2addr v2, v4

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 417
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->imageHeight:I

    int-to-float v2, v2

    const v4, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, v4

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 418
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->imageWidth:I

    int-to-float v2, v2

    const v4, 0x3e0a3d71    # 0.135f

    mul-float/2addr v2, v4

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v7, v2

    iput v7, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 419
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->imageHeight:I

    int-to-float v2, v2

    const v4, 0x3f170a3d    # 0.59f

    mul-float/2addr v2, v4

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 420
    if-eqz v10, :cond_9

    .line 421
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/AboutPage;->landscapeBottom:I

    sub-int/2addr v2, v6

    .line 422
    iget v3, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    add-int/2addr v3, v2

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 423
    iget v1, v8, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    add-int/2addr v1, v2

    iput v1, v8, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 425
    :cond_9
    invoke-super/range {p0 .. p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 426
    return-void
.end method
