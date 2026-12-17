.class public final Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;
.super Ljava/lang/Object;
.source "BottomPlaytimePage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;
    }
.end annotation


# static fields
.field private static final BLUE:I

.field private static final LINE:I

.field private static final MUTED:I

.field private static final PAGE_SIZE:I = 0x5

.field private static final SORTS:[Ljava/lang/String;

.field private static final WHITE:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 31
    const/16 v0, 0xf2

    const/16 v1, 0xfb

    const/16 v2, 0xea

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->WHITE:I

    .line 32
    const/16 v0, 0xb8

    const/16 v1, 0xd0

    const/16 v2, 0x9e

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->MUTED:I

    .line 33
    const/16 v0, 0xb1

    const/16 v1, 0xff

    const/16 v2, 0x3d

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->BLUE:I

    .line 34
    const/16 v0, 0x46

    const/16 v1, 0x62

    const/16 v2, 0x1e

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->LINE:I

    .line 36
    const-string v0, "Last Played"

    const-string v1, "Times Played"

    const-string v2, "Playtime"

    const-string v3, "Title"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->SORTS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V
    .locals 0

    .line 30
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->render(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V

    return-void
.end method

.method private static box(Landroid/app/Activity;)Landroid/graphics/drawable/GradientDrawable;
    .locals 4

    .line 72
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 73
    const/16 v1, 0x15

    const/16 v2, 0x24

    const/4 v3, 0x5

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 74
    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v1

    sget v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->LINE:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 75
    const/4 v1, 0x4

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 76
    return-object v0
.end method

.method private static button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 80
    const/16 v0, 0xa

    sget v1, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->WHITE:I

    invoke-static {p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 81
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 82
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->box(Landroid/app/Activity;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 83
    const/4 v0, 0x5

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result p0

    invoke-virtual {p1, v1, v2, p0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 84
    return-object p1
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    .line 51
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

.method private static filteredCount(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)I
    .locals 7

    .line 294
    nop

    .line 295
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->query:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 296
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->games:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;

    .line 297
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systemIndex:I

    if-lez v4, :cond_0

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->system:Ljava/lang/String;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->systemName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systems:Ljava/util/List;

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systemIndex:I

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    .line 298
    :cond_0
    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->title:Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    .line 299
    :cond_1
    goto :goto_0

    .line 300
    :cond_2
    return v2
.end method

.method private static gameRow(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;IZ)Landroid/view/View;
    .locals 12

    .line 93
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 94
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 95
    const/4 v2, 0x6

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 96
    if-eqz p3, :cond_0

    const/16 p3, 0x12

    const/16 v2, 0x1f

    const/4 v3, 0x4

    goto :goto_0

    :cond_0
    const/16 p3, 0xd

    const/16 v2, 0x18

    const/4 v3, 0x2

    :goto_0
    invoke-static {v3, p3, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 98
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    sget p3, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->MUTED:I

    const/16 v2, 0xb

    invoke-static {p0, p2, v2, p3}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    .line 99
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x14

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v3

    const/4 v5, -0x1

    invoke-direct {p3, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 102
    iget p3, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->art:I

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 103
    sget-object p3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 104
    iget-object p3, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->id:Ljava/lang/String;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->title:Ljava/lang/String;

    invoke-static {p0, p2, p3, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameCoverView;->wrap(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    .line 105
    const/16 v3, 0x28

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-direct {p3, v6, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 104
    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 108
    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 109
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 110
    const/16 v1, 0x8

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v3

    const/4 v6, 0x3

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-virtual {p2, v3, v4, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 111
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->title:Ljava/lang/String;

    sget v6, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->WHITE:I

    invoke-static {p0, v3, v2, v6}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 112
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->system:Ljava/lang/String;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->systemName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget v6, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->MUTED:I

    const/16 v7, 0x9

    invoke-static {p0, v3, v7, v6}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 113
    iget-wide v8, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->launches:J

    const-wide/16 v10, 0x0

    cmp-long v3, v8, v10

    if-lez v3, :cond_1

    iget-wide v8, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->launches:J

    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    iget-wide v8, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->last:J

    cmp-long v3, v8, v10

    if-lez v3, :cond_2

    const-string v3, "-"

    goto :goto_1

    :cond_2
    const-string v3, "0"

    .line 114
    :goto_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Last played: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v8, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->last:J

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->playedAt(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "   Plays: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget v6, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->MUTED:I

    invoke-static {p0, v3, v7, v6}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 115
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 117
    iget-wide v3, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->time:J

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->compactDuration(J)Ljava/lang/String;

    move-result-object p2

    sget v3, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->BLUE:I

    invoke-static {p0, p2, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    .line 118
    const/16 v3, 0x15

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 119
    iget-wide v3, p1, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->time:J

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->readableDuration(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 120
    invoke-virtual {p2, v1, v2, p3, p3}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 121
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p3, 0x64

    invoke-static {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result p0

    invoke-direct {p1, p0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    return-object v0
.end method

.method static synthetic lambda$show$0(Landroid/view/View;ILandroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 2

    .line 201
    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p4

    .line 202
    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    .line 201
    invoke-virtual {p0, p4, p1, v0, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 203
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "showSystems"

    const/4 p4, 0x0

    new-array v0, p4, [Ljava/lang/Class;

    invoke-virtual {p0, p1, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 204
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 205
    invoke-virtual {p3}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 206
    new-array p1, p4, [Ljava/lang/Object;

    invoke-virtual {p0, p2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 207
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 208
    return-void
.end method

.method static synthetic lambda$show$1(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;I)V
    .locals 3

    .line 253
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systemIndex:I

    .line 254
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systemButton:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systems:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u25be"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 255
    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->page:I

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->render(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V

    .line 256
    return-void
.end method

.method static synthetic lambda$show$2(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;Landroid/view/View;)V
    .locals 3

    .line 251
    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systemButton:Landroid/widget/TextView;

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systems:Ljava/util/List;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    .line 252
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systemIndex:I

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$$ExternalSyntheticLambda5;

    invoke-direct {v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V

    .line 251
    invoke-static {p0, p2, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->show(Landroid/app/Activity;Landroid/view/View;[Ljava/lang/String;ILcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;)V

    return-void
.end method

.method static synthetic lambda$show$3(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;I)V
    .locals 3

    .line 261
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->sortIndex:I

    .line 262
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->sortButton:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Sort: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->SORTS:[Ljava/lang/String;

    aget-object p1, v2, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u25be"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 263
    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->page:I

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->render(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V

    .line 264
    return-void
.end method

.method static synthetic lambda$show$4(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;Landroid/view/View;)V
    .locals 3

    .line 259
    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->sortButton:Landroid/widget/TextView;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->SORTS:[Ljava/lang/String;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->sortIndex:I

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$$ExternalSyntheticLambda6;

    invoke-direct {v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V

    invoke-static {p0, p2, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->show(Landroid/app/Activity;Landroid/view/View;[Ljava/lang/String;ILcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;)V

    return-void
.end method

.method static synthetic lambda$show$5(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;Landroid/view/View;)V
    .locals 0

    .line 284
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->page:I

    if-lez p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->page:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->page:I

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->render(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$show$6(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;Landroid/view/View;)V
    .locals 1

    .line 285
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->page:I

    add-int/lit8 p1, p1, 0x1

    mul-int/lit8 p1, p1, 0x5

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->filteredCount(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)I

    move-result v0

    if-ge p1, v0, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->page:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->page:I

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->render(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V

    :cond_0
    return-void
.end method

.method private static line(Landroid/app/Activity;)Landroid/view/View;
    .locals 1

    .line 66
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 67
    sget p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->LINE:I

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 68
    return-object v0
.end method

.method private static playedAt(J)Ljava/lang/String;
    .locals 3

    .line 88
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    const-string p0, "-"

    return-object p0

    .line 89
    :cond_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MMM d, yyyy  h:mm a"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static render(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V
    .locals 12

    .line 126
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 127
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->query:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 128
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->games:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;

    .line 129
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systemIndex:I

    if-lez v4, :cond_0

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->system:Ljava/lang/String;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->systemName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systems:Ljava/util/List;

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systemIndex:I

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    .line 130
    :cond_0
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->title:Ljava/lang/String;

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 131
    :cond_1
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    goto :goto_0

    .line 133
    :cond_2
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 145
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x5

    add-int/2addr v1, v2

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    div-int/2addr v1, v2

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 146
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->page:I

    sub-int/2addr v1, v3

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->page:I

    .line 147
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 148
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->page:I

    mul-int/2addr v1, v2

    .line 149
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 150
    const/4 v5, 0x0

    move v6, v5

    :goto_1
    if-ge v6, v4, :cond_4

    .line 151
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->rows:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->activity:Landroid/app/Activity;

    add-int v9, v1, v6

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;

    add-int/2addr v9, v3

    rem-int/lit8 v11, v6, 0x2

    if-ne v11, v3, :cond_3

    move v11, v3

    goto :goto_2

    :cond_3
    move v11, v5

    :goto_2
    invoke-static {v8, v10, v9, v11}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->gameRow(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;IZ)Landroid/view/View;

    move-result-object v8

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->activity:Landroid/app/Activity;

    .line 152
    const/16 v11, 0x31

    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v10

    const/4 v11, -0x1

    invoke-direct {v9, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 151
    invoke-virtual {v7, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->rows:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->activity:Landroid/app/Activity;

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->line(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v8

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->activity:Landroid/app/Activity;

    invoke-static {v10, v3}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-direct {v9, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 155
    :cond_4
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->range:Landroid/widget/TextView;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5

    const-string v0, "Showing 0 games"

    goto :goto_3

    .line 156
    :cond_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Showing "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v6, v1, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/2addr v1, v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " games"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 155
    :goto_3
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->pageNumber:Landroid/widget/TextView;

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->page:I

    add-int/2addr p0, v3

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 158
    return-void
.end method

.method public static show(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 16

    .line 161
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;-><init>(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$1;)V

    .line 162
    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->activity:Landroid/app/Activity;

    .line 163
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->load(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v4

    iput-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->games:Ljava/util/List;

    .line 164
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systems:Ljava/util/List;

    .line 165
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systems:Ljava/util/List;

    const-string v5, "All Systems"

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 166
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->games:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;

    .line 167
    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->system:Ljava/lang/String;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->systemName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 168
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systems:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systems:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    :cond_0
    goto :goto_0

    .line 170
    :cond_1
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systems:Ljava/util/List;

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systems:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    invoke-interface {v4, v6, v5}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 172
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    .line 173
    instance-of v5, v4, Landroid/widget/ScrollView;

    if-eqz v5, :cond_2

    invoke-interface {v4}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v5, v5, Landroid/view/ViewGroup;

    if-eqz v5, :cond_2

    .line 174
    check-cast v4, Landroid/widget/ScrollView;

    .line 175
    invoke-virtual {v4}, Landroid/widget/ScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    .line 176
    invoke-virtual {v5, v4}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v7

    .line 177
    invoke-virtual {v4}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    .line 178
    invoke-virtual {v4, v1}, Landroid/widget/ScrollView;->removeView(Landroid/view/View;)V

    .line 179
    invoke-virtual {v5, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 180
    invoke-virtual {v5, v1, v7, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 182
    :cond_2
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v4, v4, Landroid/view/View;

    if-eqz v4, :cond_3

    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 183
    :cond_3
    const/4 v4, 0x0

    if-nez v3, :cond_4

    move v5, v4

    goto :goto_1

    :cond_4
    invoke-virtual {v3}, Landroid/view/View;->getPaddingTop()I

    move-result v5

    .line 184
    :goto_1
    if-eqz v3, :cond_5

    invoke-virtual {v3}, Landroid/view/View;->getPaddingLeft()I

    move-result v7

    .line 185
    invoke-virtual {v3}, Landroid/view/View;->getPaddingRight()I

    move-result v8

    invoke-virtual {v3}, Landroid/view/View;->getPaddingBottom()I

    move-result v9

    .line 184
    invoke-virtual {v3, v7, v4, v8, v9}, Landroid/view/View;->setPadding(IIII)V

    .line 186
    :cond_5
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 187
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 188
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 189
    const/16 v8, 0xc

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v9

    const/16 v10, 0x8

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v8

    const/16 v12, 0xa

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v13

    invoke-virtual {v7, v9, v11, v8, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 190
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    .line 191
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v8, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 194
    const/16 v11, 0x10

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 195
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 196
    invoke-virtual {v13, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 197
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->listTheme(Landroid/content/Context;)Z

    move-result v14

    if-eqz v14, :cond_6

    const-string v14, "Back to Games"

    goto :goto_2

    :cond_6
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->familiesTheme(Landroid/content/Context;)Z

    move-result v14

    if-eqz v14, :cond_7

    .line 198
    const-string v14, "Back to Game Families"

    goto :goto_2

    :cond_7
    const-string v14, "Back to Systems"

    :goto_2
    sget v15, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->BLUE:I

    .line 197
    invoke-static {v0, v14, v12, v15}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v14

    .line 199
    new-instance v15, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$$ExternalSyntheticLambda0;

    invoke-direct {v15, v3, v5, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;ILandroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 209
    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 210
    const/16 v1, 0x12

    sget v3, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->WHITE:I

    const-string v5, "PLAYTIME"

    invoke-static {v0, v5, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 211
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 212
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 213
    const-string v1, "ON THIS DEVICE"

    sget v3, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->MUTED:I

    const/16 v5, 0x9

    invoke-static {v0, v1, v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 214
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v4, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 216
    nop

    .line 217
    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->games:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v13, 0x0

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;

    iget-wide v3, v15, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage$Game;->time:J

    add-long/2addr v13, v3

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    goto :goto_3

    .line 218
    :cond_8
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 219
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 220
    const/16 v3, 0x15

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 221
    const-string v3, "Total Playtime"

    sget v4, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->MUTED:I

    invoke-static {v0, v3, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 222
    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->readableDuration(J)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xd

    sget v13, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->BLUE:I

    invoke-static {v0, v3, v4, v13}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 223
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->games:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Games"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->MUTED:I

    invoke-static {v0, v3, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 224
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x36

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-direct {v1, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 227
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 228
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 229
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 230
    invoke-virtual {v3, v6}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 231
    const/high16 v5, 0x41200000    # 10.0f

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setTextSize(F)V

    .line 232
    sget v5, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->WHITE:I

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setTextColor(I)V

    .line 233
    sget v5, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->MUTED:I

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 234
    const-string v5, "Search games..."

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 235
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->box(Landroid/app/Activity;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 236
    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v8

    const/4 v10, 0x0

    invoke-virtual {v3, v5, v10, v8, v10}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 237
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x1e

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v13

    const v14, 0x3f99999a    # 1.2f

    invoke-direct {v5, v10, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 238
    const/4 v13, 0x5

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-virtual {v5, v10, v10, v14, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 239
    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$2;

    invoke-direct {v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$2;-><init>(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 247
    const-string v3, "All Systems \u25be"

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systemButton:Landroid/widget/TextView;

    .line 248
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v5

    const v10, 0x3f866666    # 1.05f

    const/4 v14, 0x0

    invoke-direct {v3, v14, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 249
    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-virtual {v3, v14, v14, v5, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 250
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systemButton:Landroid/widget/TextView;

    invoke-virtual {v1, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->systemButton:Landroid/widget/TextView;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$$ExternalSyntheticLambda1;

    invoke-direct {v5, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 257
    const-string v3, "Sort: Playtime \u25be"

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->sortButton:Landroid/widget/TextView;

    .line 258
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->sortButton:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v8

    const v10, 0x3f8ccccd    # 1.1f

    const/4 v14, 0x0

    invoke-direct {v5, v14, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 259
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->sortButton:Landroid/widget/TextView;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$$ExternalSyntheticLambda2;

    invoke-direct {v5, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 265
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x2a

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-direct {v3, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 267
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->rows:Landroid/widget/LinearLayout;

    .line 268
    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 269
    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->rows:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v3, v9, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 272
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 273
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 274
    const-string v3, ""

    sget v4, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->MUTED:I

    invoke-static {v0, v3, v12, v4}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->range:Landroid/widget/TextView;

    .line 275
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->range:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    invoke-direct {v4, v6, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    const-string v3, "<"

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 277
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x1c

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v6

    const/16 v8, 0x1a

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-direct {v4, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    const-string v4, "1"

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->pageNumber:Landroid/widget/TextView;

    .line 279
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-direct {v4, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 280
    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v10

    const/4 v11, 0x0

    invoke-virtual {v4, v6, v11, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 281
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;->pageNumber:Landroid/widget/TextView;

    invoke-virtual {v1, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 282
    const-string v4, ">"

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->button(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    .line 283
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-direct {v6, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 284
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$$ExternalSyntheticLambda3;

    invoke-direct {v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 285
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$$ExternalSyntheticLambda4;

    invoke-direct {v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 286
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-direct {v3, v9, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 287
    const/4 v4, 0x4

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->dp(Landroid/app/Activity;I)I

    move-result v0

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v0, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 288
    invoke-virtual {v7, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 289
    invoke-virtual {v7}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 290
    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage;->render(Lcom/chimeragaming/pixelnavigator/ui/BottomPlaytimePage$State;)V

    .line 291
    return-void
.end method

.method private static text(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 55
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 56
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 57
    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 58
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 59
    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 60
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 61
    sget-object p0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 62
    return-object v0
.end method
