.class public final Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;
.super Ljava/lang/Object;
.source "PlaytimeLeaderboard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;
    }
.end annotation


# static fields
.field private static final BLUE:I

.field private static final MUTED:I

.field private static final PURPLE:I

.field private static final WHITE:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 20
    const/16 v0, 0x3d

    const/16 v1, 0xb1

    const/16 v2, 0xff

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->BLUE:I

    .line 21
    const/16 v0, 0xac

    const/16 v1, 0xc3

    const/16 v3, 0x94

    invoke-static {v3, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->MUTED:I

    .line 22
    const/16 v0, 0xf3

    const/16 v1, 0xfb

    const/16 v3, 0xec

    invoke-static {v3, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->WHITE:I

    .line 23
    const/16 v0, 0xb0

    const/16 v1, 0x78

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->PURPLE:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 19
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->showDetails(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method public static attach(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 10

    .line 239
    if-nez p1, :cond_0

    return-void

    .line 240
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->entries(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v0

    .line 241
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ThorScreen;->bottomLayout(Landroid/app/Activity;)Z

    move-result v1

    .line 242
    if-eqz v1, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->recent(Landroid/app/Activity;)Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;

    move-result-object v2

    .line 243
    :goto_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->column(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 244
    const/16 v4, 0xc

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v5

    const/16 v6, 0xa

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v3, v5, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 245
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 246
    const/16 v6, 0x10

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 247
    const/16 v6, 0x11

    sget v7, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->WHITE:I

    const-string v9, "MOST PLAYED"

    invoke-static {p0, v9, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    .line 248
    sget-object v7, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    const/4 v9, 0x1

    invoke-virtual {v6, v7, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 249
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 250
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v9}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v7

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 251
    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-virtual {v6, v7, v8, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 252
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->rule(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v5, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    const-string v4, "VIEW PLAYTIME  >"

    sget v6, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->BLUE:I

    const/16 v7, 0xd

    invoke-static {p0, v4, v7, v6}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    .line 254
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 255
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$3;

    invoke-direct {v6, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$3;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 258
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 259
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    if-nez v2, :cond_2

    .line 260
    const-string v0, "Playtime will appear after you enable Usage Access and play a game."

    sget v1, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->MUTED:I

    invoke-static {p0, v0, v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 262
    :cond_2
    if-eqz v1, :cond_3

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->bottomPreview(Landroid/app/Activity;Ljava/util/List;)Landroid/view/View;

    move-result-object p0

    goto :goto_1

    :cond_3
    invoke-static {p0, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->topPreview(Landroid/app/Activity;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;)Landroid/view/View;

    move-result-object p0

    :goto_1
    invoke-virtual {v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 264
    :goto_2
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 265
    return-void
.end method

.method private static bottomPreview(Landroid/app/Activity;Ljava/util/List;)Landroid/view/View;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 195
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->rankedRow(Landroid/app/Activity;Ljava/util/List;Z)Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method private static column(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 1

    .line 110
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 111
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 112
    return-object v0
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 36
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

.method private static entries(Landroid/app/Activity;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;",
            ">;"
        }
    .end annotation

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 46
    :try_start_0
    const-string v1, "com.chimeragaming.pixelnavigator.GameRegistry"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 47
    const-string v2, "INSTANCE"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 48
    const-string v4, "getGames"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v5, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 49
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->sync(Landroid/content/Context;)V

    .line 50
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 51
    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;

    invoke-direct {v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$1;)V

    .line 52
    const-string v6, "getDisplayName"

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->value(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->name:Ljava/lang/String;

    .line 53
    const-string v6, "getId"

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->value(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->id:Ljava/lang/String;

    .line 54
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "getArtworkRes"

    new-array v8, v5, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v5, [Ljava/lang/Object;

    invoke-virtual {v6, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iput v6, v4, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->artwork:I

    .line 55
    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->id:Ljava/lang/String;

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->total(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v4, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->time:J

    .line 56
    iput-object v2, v4, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->profile:Ljava/lang/Object;

    .line 57
    iget-wide v6, v4, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->time:J

    const-wide/16 v8, 0x0

    cmp-long v2, v6, v8

    if-lez v2, :cond_0

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 58
    :cond_0
    goto :goto_0

    .line 61
    :cond_1
    nop

    .line 62
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$1;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$1;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 67
    return-object v0

    .line 59
    :catch_0
    move-exception p0

    .line 60
    return-object v0
.end method

.method private static label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 96
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 97
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 99
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 100
    return-object v0
.end method

.method static medal(Landroid/app/Activity;I)Landroid/graphics/Bitmap;
    .locals 12

    .line 116
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "playtime_medals"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 117
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 118
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 119
    if-nez p0, :cond_1

    return-object v1

    .line 120
    :cond_1
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    mul-int/2addr v0, p1

    div-int/lit8 v0, v0, 0x3

    .line 121
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr p1, v2

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x3

    .line 122
    sub-int/2addr v1, v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    const/4 v3, 0x0

    invoke-static {p0, v0, v3, v1, p1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 123
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v1, v0, [I

    .line 124
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, p1

    move-object v5, v1

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 125
    move v2, v3

    :goto_0
    if-ge v2, v0, :cond_3

    .line 126
    aget v4, v1, v2

    .line 127
    invoke-static {v4}, Landroid/graphics/Color;->red(I)I

    move-result v5

    invoke-static {v4}, Landroid/graphics/Color;->green(I)I

    move-result v6

    invoke-static {v4}, Landroid/graphics/Color;->blue(I)I

    move-result v4

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 128
    const/16 v5, 0xf5

    if-le v4, v5, :cond_2

    aput v3, v1, v2

    .line 125
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 130
    :cond_3
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, p1

    move-object v5, v1

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 131
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 132
    return-object p1
.end method

.method private static ranked(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;IZ)Landroid/view/View;
    .locals 8

    .line 136
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->column(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 137
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 138
    if-eqz p3, :cond_0

    const/16 v1, 0x7d

    goto :goto_0

    :cond_0
    const/16 v1, 0x91

    :goto_0
    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v1

    .line 139
    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->medal(Landroid/app/Activity;I)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 140
    const/16 v2, 0xa

    const/16 v3, 0x19

    const/16 v4, 0x18

    if-nez p3, :cond_2

    .line 141
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 142
    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 143
    if-nez p2, :cond_1

    .line 144
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 146
    :cond_1
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 147
    invoke-virtual {v6, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 148
    invoke-virtual {v0, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    :cond_2
    :goto_1
    const/16 v5, 0x11

    if-nez p1, :cond_3

    .line 152
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    if-eqz p3, :cond_4

    .line 154
    const-string v6, "No playtime yet"

    sget v7, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->MUTED:I

    invoke-static {p0, v6, v2, v7}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 155
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 156
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 157
    goto :goto_2

    .line 159
    :cond_3
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 160
    iget v6, p1, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->artwork:I

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 161
    sget-object v6, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 162
    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->id:Ljava/lang/String;

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->name:Ljava/lang/String;

    invoke-static {p0, v2, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->wrap(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    :cond_4
    :goto_2
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 166
    invoke-virtual {v2, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 167
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 168
    if-eqz p3, :cond_5

    if-eqz p2, :cond_5

    .line 169
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 170
    invoke-virtual {v6, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 171
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-direct {p2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    :cond_5
    if-nez p1, :cond_6

    const-string p1, ""

    goto :goto_3

    :cond_6
    iget-wide p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->time:J

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->readableDuration(J)Ljava/lang/String;

    move-result-object p1

    :goto_3
    const/16 p2, 0xc

    sget v3, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->BLUE:I

    invoke-static {p0, p1, p2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    .line 175
    invoke-virtual {p0, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 176
    if-eqz p3, :cond_7

    .line 177
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 179
    :cond_7
    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 180
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p1, -0x1

    const/4 p2, -0x2

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    return-object v0
.end method

.method private static rankedRow(Landroid/app/Activity;Ljava/util/List;Z)Landroid/widget/LinearLayout;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;",
            ">;Z)",
            "Landroid/widget/LinearLayout;"
        }
    .end annotation

    .line 185
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 186
    const/4 v1, 0x0

    if-eqz p2, :cond_0

    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-virtual {v0, v1, v2, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 187
    move v2, v1

    :goto_1
    const/4 v3, 0x3

    if-ge v2, v3, :cond_2

    .line 188
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;

    goto :goto_2

    :cond_1
    const/4 v3, 0x0

    :goto_2
    invoke-static {p0, v3, v2, p2}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->ranked(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;IZ)Landroid/view/View;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 191
    :cond_2
    return-object v0
.end method

.method private static recent(Landroid/app/Activity;)Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;
    .locals 11

    .line 72
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.chimeragaming.pixelnavigator.GameRegistry"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 73
    const-string v2, "INSTANCE"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 74
    const-string v3, "getGames"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 75
    nop

    .line 76
    nop

    .line 77
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v2, 0x0

    move-object v5, v0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 78
    const-string v7, "getId"

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->value(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 79
    invoke-static {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->lastLaunch(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v8

    .line 80
    cmp-long v10, v8, v2

    if-gtz v10, :cond_0

    goto :goto_0

    .line 81
    :cond_0
    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;

    invoke-direct {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$1;)V

    .line 82
    const-string v2, "getDisplayName"

    invoke-static {v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->value(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v5, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->name:Ljava/lang/String;

    .line 83
    iput-object v7, v5, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->id:Ljava/lang/String;

    .line 84
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getArtworkRes"

    new-array v7, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v6, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v5, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->artwork:I

    .line 85
    iput-object v6, v5, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->profile:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 86
    nop

    .line 87
    nop

    .line 88
    move-wide v2, v8

    goto :goto_0

    .line 89
    :cond_1
    return-object v5

    .line 90
    :catch_0
    move-exception p0

    .line 91
    return-object v0
.end method

.method private static rule(Landroid/app/Activity;)Landroid/view/View;
    .locals 3

    .line 104
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 105
    const/16 p0, 0x66

    const/16 v1, 0x8b

    const/16 v2, 0x17

    invoke-static {v2, p0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 106
    return-object v0
.end method

.method private static showDetails(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 1

    .line 268
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ThorScreen;->bottomLayout(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 269
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->show(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    goto :goto_0

    .line 271
    :cond_0
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->show(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 273
    :goto_0
    return-void
.end method

.method private static topPreview(Landroid/app/Activity;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;)Landroid/view/View;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;",
            ")",
            "Landroid/view/View;"
        }
    .end annotation

    .line 199
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 200
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 201
    const/4 v2, 0x0

    invoke-static {p0, p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->rankedRow(Landroid/app/Activity;Ljava/util/List;Z)Landroid/widget/LinearLayout;

    move-result-object p1

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x40400000    # 3.0f

    const/4 v5, -0x2

    invoke-direct {v3, v2, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x1

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v4

    const/16 v6, 0xa5

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-direct {p1, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 203
    const/4 v4, 0x4

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v4

    const/16 v6, 0xe

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-virtual {p1, v4, v2, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 204
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->rule(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->column(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 206
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 207
    const-string v4, "RECENT"

    sget v6, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->PURPLE:I

    invoke-static {p0, v4, v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 208
    sget-object v4, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v4, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 209
    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 210
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    if-nez p2, :cond_0

    .line 212
    const/16 p2, 0xc

    sget v1, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->MUTED:I

    const-string v3, "No recent game"

    invoke-static {p0, v3, p2, v1}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->label(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 214
    :cond_0
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 215
    iget v3, p2, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->artwork:I

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 216
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 217
    iget-object v3, p2, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->id:Ljava/lang/String;

    iget-object v4, p2, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->name:Ljava/lang/String;

    invoke-static {p0, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->wrap(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 218
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Launch "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p2, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 219
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$2;

    invoke-direct {v3, p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$2;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 230
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x9b

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-direct {p2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 231
    const/16 v3, 0x8

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->dp(Landroid/app/Activity;I)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 232
    invoke-virtual {p1, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    :goto_0
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2, v5, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    return-object v0
.end method

.method private static value(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 40
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
