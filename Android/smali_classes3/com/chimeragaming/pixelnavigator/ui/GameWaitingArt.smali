.class public final Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;
.super Ljava/lang/Object;
.source "GameWaitingArt.java"


# static fields
.field private static final WARNING:Ljava/lang/String; = "Make sure AYN Dashboard is not showing on the bottom screen."


# instance fields
.field private final artwork:Landroid/graphics/Bitmap;

.field private final backgroundColor:I

.field private final context:Landroid/content/Context;

.field private final foregroundColor:I

.field private instruction:Ljava/lang/String;

.field private listener:Landroid/view/View$OnLayoutChangeListener;

.field private original:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private readiness:Landroid/widget/TextView;

.field private tracker:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;II)V
    .locals 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->paint:Landroid/graphics/Paint;

    .line 30
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->instruction:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->original:Ljava/lang/String;

    .line 33
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->context:Landroid/content/Context;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->backgroundColor:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->foregroundColor:I

    .line 34
    const/4 p3, 0x0

    if-eqz p2, :cond_1

    const-string p4, "shared/"

    invoke-virtual {p2, p4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_1

    const-string p4, ".."

    invoke-virtual {p2, p4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p4

    if-nez p4, :cond_1

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    :try_start_1
    new-instance p2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 p4, 0x0

    iput-boolean p4, p2, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    sget-object p4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object p4, p2, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 36
    invoke-static {p1, p3, p2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 37
    if-eqz p1, :cond_1

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .line 34
    :catchall_0
    move-exception p2

    if-eqz p1, :cond_0

    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw p2
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 37
    :catch_0
    move-exception p1

    .line 38
    :cond_1
    :goto_1
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->artwork:Landroid/graphics/Bitmap;

    .line 39
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->context:Landroid/content/Context;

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

.method static fitBounds(IIIIFZI)[F
    .locals 3

    .line 77
    const/4 v0, 0x4

    if-lez p0, :cond_3

    if-lez p1, :cond_3

    if-lez p2, :cond_3

    if-lez p3, :cond_3

    const/4 v1, 0x0

    cmpg-float v2, p4, v1

    if-gtz v2, :cond_0

    goto :goto_2

    .line 78
    :cond_0
    int-to-float p1, p1

    if-eqz p5, :cond_1

    const/16 p5, 0x2c

    goto :goto_0

    :cond_1
    const/16 p5, 0x8

    :goto_0
    int-to-float p5, p5

    mul-float/2addr p5, p4

    if-lez p6, :cond_2

    int-to-float p6, p6

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, p4

    add-float/2addr p6, v2

    goto :goto_1

    :cond_2
    move p6, v1

    :goto_1
    invoke-static {p5, p6}, Ljava/lang/Math;->max(FF)F

    move-result p5

    invoke-static {p1, p5}, Ljava/lang/Math;->min(FF)F

    move-result p5

    .line 79
    sub-float/2addr p1, p5

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p6

    const/high16 v2, 0x428c0000    # 70.0f

    mul-float/2addr p4, v2

    invoke-static {p6, p4}, Ljava/lang/Math;->min(FF)F

    move-result p4

    sub-float/2addr p1, p4

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 80
    int-to-float p0, p0

    int-to-float p2, p2

    div-float p4, p0, p2

    int-to-float p3, p3

    div-float p6, p1, p3

    invoke-static {p4, p6}, Ljava/lang/Math;->min(FF)F

    move-result p4

    mul-float/2addr p2, p4

    mul-float/2addr p3, p4

    .line 81
    sub-float/2addr p0, p2

    const/high16 p4, 0x40000000    # 2.0f

    div-float/2addr p0, p4

    sub-float/2addr p1, p3

    div-float/2addr p1, p4

    add-float/2addr p5, p1

    add-float/2addr p2, p0

    add-float/2addr p3, p5

    new-array p1, v0, [F

    const/4 p4, 0x0

    aput p0, p1, p4

    const/4 p0, 0x1

    aput p5, p1, p0

    const/4 p0, 0x2

    aput p2, p1, p0

    const/4 p0, 0x3

    aput p3, p1, p0

    return-object p1

    .line 77
    :cond_3
    :goto_2
    new-array p0, v0, [F

    fill-array-data p0, :array_0

    return-object p0

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method static readinessText(ZLjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 73
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 74
    :cond_0
    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Make sure AYN Dashboard is not showing on the bottom screen.\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_1
    return-object p1

    .line 73
    :cond_2
    :goto_0
    if-eqz p0, :cond_3

    const-string p0, "Make sure AYN Dashboard is not showing on the bottom screen."

    goto :goto_1

    :cond_3
    const-string p0, ""

    :goto_1
    return-object p0
.end method

.method private refresh()V
    .locals 3

    .line 68
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->readiness:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->tracker:Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->tracker:Landroid/view/View;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->top(Landroid/view/View;)Z

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->instruction:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->readinessText(ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 69
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->readiness:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->readiness:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->readiness:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->original:Ljava/lang/String;

    :cond_2
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->tracker:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 71
    return-void

    .line 68
    :cond_3
    :goto_0
    return-void
.end method

.method private static top(Landroid/view/View;)Z
    .locals 2

    .line 42
    invoke-virtual {p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 43
    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    instance-of v1, v1, Landroid/app/Activity;

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 44
    :cond_0
    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 45
    :cond_1
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method


# virtual methods
.method public configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 3

    .line 58
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->artwork:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 59
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->readiness:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->listener:Landroid/view/View$OnLayoutChangeListener;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->readiness:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->listener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 60
    :cond_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->tracker:Landroid/view/View;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->readiness:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->original:Ljava/lang/String;

    .line 61
    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->foregroundColor:I

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 62
    const/16 p1, 0x11

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x41800000    # 16.0f

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->dp(F)I

    move-result v0

    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->dp(F)I

    move-result p1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->dp(F)I

    move-result v1

    invoke-virtual {p2, v0, v2, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 63
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x2

    const/16 v1, 0x31

    const/4 v2, -0x1

    invoke-direct {p1, v2, v0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->listener:Landroid/view/View$OnLayoutChangeListener;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->listener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->refresh()V

    .line 65
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;Landroid/view/View;)V
    .locals 9

    .line 49
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->backgroundColor:I

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->artwork:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_5

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    goto/16 :goto_3

    .line 50
    :cond_0
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->top(Landroid/view/View;)Z

    move-result v6

    .line 51
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->readiness:Landroid/widget/TextView;

    const/4 v8, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->readiness:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->readiness:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->length()I

    move-result v0

    if-lez v0, :cond_3

    .line 52
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->instruction:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const/high16 v0, 0x42300000    # 44.0f

    :goto_0
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->dp(F)I

    move-result v0

    goto :goto_1

    :cond_1
    if-eqz v6, :cond_2

    const/high16 v0, 0x42a00000    # 80.0f

    goto :goto_0

    :cond_2
    const/high16 v0, 0x42600000    # 56.0f

    goto :goto_0

    :goto_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->readiness:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getHeight()I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v7, v0

    goto :goto_2

    .line 54
    :cond_3
    move v7, v8

    :goto_2
    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v2

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->artwork:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->artwork:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->context:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget v5, p2, Landroid/util/DisplayMetrics;->density:F

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->fitBounds(IIIIFZI)[F

    move-result-object p2

    .line 55
    const/4 v0, 0x2

    aget v1, p2, v0

    aget v2, p2, v8

    cmpl-float v1, v1, v2

    if-lez v1, :cond_4

    const/4 v1, 0x3

    aget v2, p2, v1

    const/4 v3, 0x1

    aget v4, p2, v3

    cmpl-float v2, v2, v4

    if-lez v2, :cond_4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->artwork:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/RectF;

    aget v5, p2, v8

    aget v3, p2, v3

    aget v0, p2, v0

    aget p2, p2, v1

    invoke-direct {v4, v5, v3, v0, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->paint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v2, v0, v4, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 56
    :cond_4
    return-void

    .line 49
    :cond_5
    :goto_3
    return-void
.end method

.method public hasArtwork()Z
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->artwork:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$configureReadiness$0$com-chimeragaming-pixelnavigator-ui-GameWaitingArt(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->refresh()V

    return-void
.end method

.method public updateReadiness(Ljava/lang/String;)V
    .locals 0

    .line 66
    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->instruction:Ljava/lang/String;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->refresh()V

    return-void
.end method
