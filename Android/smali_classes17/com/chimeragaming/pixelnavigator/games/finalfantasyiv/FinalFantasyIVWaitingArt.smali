.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;
.super Ljava/lang/Object;
.source "FinalFantasyIVWaitingArt.java"


# instance fields
.field final artwork:Landroid/graphics/Bitmap;

.field private final context:Landroid/content/Context;

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->paint:Landroid/graphics/Paint;

    .line 26
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->context:Landroid/content/Context;

    .line 27
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v1, "shared/final_fantasy_iv_advance/waiting.png"

    invoke-virtual {p1, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    :try_start_1
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 29
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, v0, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 30
    if-eqz p1, :cond_1

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .line 27
    :catchall_0
    move-exception v1

    if-eqz p1, :cond_0

    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw v1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 30
    :catch_0
    move-exception p1

    .line 31
    :cond_1
    :goto_1
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->artwork:Landroid/graphics/Bitmap;

    .line 32
    return-void
.end method

.method public static configure(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 4

    .line 50
    instance-of v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    if-nez v0, :cond_0

    return-void

    .line 51
    :cond_0
    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;

    .line 52
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->artwork:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    return-void

    .line 53
    :cond_1
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 54
    nop

    .line 55
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 56
    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v0, 0x10

    const/16 v1, 0x8

    invoke-virtual {p1, v0, v1, v0, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 57
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    const/16 v2, 0x31

    const/4 v3, -0x1

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 58
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt$$ExternalSyntheticLambda0;

    const-string v1, "Make sure AYN Dashboard is not showing on the bottom screen."

    invoke-direct {v0, p0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;Ljava/lang/String;Landroid/widget/TextView;)V

    .line 60
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    new-instance p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt$$ExternalSyntheticLambda1;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 61
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method static synthetic lambda$configure$0(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 0

    .line 59
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->top(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method static synthetic lambda$configure$1(Ljava/lang/Runnable;Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 60
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private static top(Landroid/view/View;)Z
    .locals 2

    .line 34
    invoke-virtual {p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 35
    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    instance-of v1, v1, Landroid/app/Activity;

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 36
    :cond_0
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;Landroid/view/View;)V
    .locals 5

    .line 40
    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 41
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->artwork:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 42
    :cond_0
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->top(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/high16 v0, 0x42300000    # 44.0f

    goto :goto_0

    :cond_1
    const/high16 v0, 0x41000000    # 8.0f

    :goto_0
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->dp(F)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x428c0000    # 70.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->dp(F)I

    move-result v1

    int-to-float v1, v1

    .line 43
    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v0

    sub-float/2addr v2, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 44
    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->artwork:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->artwork:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float v3, v1, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 45
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->artwork:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->artwork:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v2

    .line 46
    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p2

    int-to-float p2, p2

    sub-float/2addr p2, v3

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p2, v2

    sub-float/2addr v1, v4

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 47
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->artwork:Landroid/graphics/Bitmap;

    new-instance v2, Landroid/graphics/RectF;

    add-float/2addr v3, p2

    add-float/2addr v4, v0

    invoke-direct {v2, p2, v0, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVWaitingArt;->paint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v1, v0, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 48
    return-void
.end method
