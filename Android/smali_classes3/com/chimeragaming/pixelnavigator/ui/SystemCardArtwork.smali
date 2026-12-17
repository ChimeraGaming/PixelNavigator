.class public final Lcom/chimeragaming/pixelnavigator/ui/SystemCardArtwork;
.super Ljava/lang/Object;
.source "SystemCardArtwork.java"


# static fields
.field private static nesLogo:Landroid/graphics/Bitmap;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adjust(Landroid/app/Activity;Ljava/lang/Object;Landroid/widget/LinearLayout;)V
    .locals 13

    .line 18
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/ImageView;

    if-nez v1, :cond_0

    goto/16 :goto_7

    .line 19
    :cond_0
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_1

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 20
    :cond_1
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 21
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 22
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 23
    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setScaleY(F)V

    .line 25
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getId"

    new-array v5, v0, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 26
    new-array v4, v0, [Ljava/lang/Object;

    invoke-virtual {v3, p1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 27
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "system_card:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 28
    const-string p2, "nes"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 29
    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/SystemCardArtwork;->nesLogo:Landroid/graphics/Bitmap;

    if-nez p1, :cond_e

    .line 30
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string p2, "system_nes"

    const-string v3, "drawable"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, p2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 31
    new-instance p2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 32
    iput-boolean v0, p2, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 33
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 34
    if-eqz p0, :cond_e

    .line 35
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    .line 36
    mul-int v3, p1, p2

    new-array v11, v3, [I

    new-array v12, v3, [I

    .line 37
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    move-object v3, p0

    move-object v4, v11

    move v6, p1

    move v9, p1

    move v10, p2

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 38
    nop

    .line 39
    move v3, v0

    move v4, v3

    :goto_0
    if-ge v3, p1, :cond_2

    .line 40
    invoke-static {v11, v12, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/SystemCardArtwork;->clearBackground([I[III)I

    move-result v4

    .line 41
    add-int/lit8 v5, p2, -0x1

    mul-int/2addr v5, p1

    add-int/2addr v5, v3

    invoke-static {v11, v12, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/SystemCardArtwork;->clearBackground([I[III)I

    move-result v4

    .line 39
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 43
    :cond_2
    move v3, v0

    :goto_1
    if-ge v3, p2, :cond_3

    .line 44
    mul-int v5, v3, p1

    invoke-static {v11, v12, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/SystemCardArtwork;->clearBackground([I[III)I

    move-result v4

    .line 45
    add-int/2addr v5, p1

    sub-int/2addr v5, v2

    invoke-static {v11, v12, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/SystemCardArtwork;->clearBackground([I[III)I

    move-result v4

    .line 43
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 47
    :cond_3
    move v2, v0

    :goto_2
    if-ge v2, v4, :cond_8

    .line 48
    aget v3, v12, v2

    rem-int v5, v3, p1

    div-int v6, v3, p1

    .line 49
    if-lez v5, :cond_4

    add-int/lit8 v7, v3, -0x1

    invoke-static {v11, v12, v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/SystemCardArtwork;->clearBackground([I[III)I

    move-result v4

    .line 50
    :cond_4
    add-int/lit8 v5, v5, 0x1

    if-ge v5, p1, :cond_5

    add-int/lit8 v5, v3, 0x1

    invoke-static {v11, v12, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/SystemCardArtwork;->clearBackground([I[III)I

    move-result v4

    .line 51
    :cond_5
    if-lez v6, :cond_6

    sub-int v5, v3, p1

    invoke-static {v11, v12, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/SystemCardArtwork;->clearBackground([I[III)I

    move-result v4

    .line 52
    :cond_6
    add-int/lit8 v6, v6, 0x1

    if-ge v6, p2, :cond_7

    add-int/2addr v3, p1

    invoke-static {v11, v12, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/SystemCardArtwork;->clearBackground([I[III)I

    move-result v3

    move v4, v3

    .line 47
    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 54
    :cond_8
    nop

    .line 55
    move v3, p1

    move v5, p2

    move v2, v0

    move v4, v2

    move v6, v4

    :goto_3
    if-ge v2, p2, :cond_b

    move v7, v0

    :goto_4
    if-ge v7, p1, :cond_a

    .line 56
    mul-int v8, v2, p1

    add-int/2addr v8, v7

    aget v8, v11, v8

    invoke-static {v8}, Landroid/graphics/Color;->alpha(I)I

    move-result v8

    if-lez v8, :cond_9

    .line 57
    invoke-static {v3, v7}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 58
    add-int/lit8 v8, v7, 0x1

    invoke-static {v4, v8}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/lit8 v8, v2, 0x1

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 55
    :cond_9
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_a
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 60
    :cond_b
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v11, p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 61
    if-ge v3, v4, :cond_c

    if-ge v5, v6, :cond_c

    .line 62
    sub-int/2addr v4, v3

    sub-int/2addr v6, v5

    invoke-static {p1, v3, v5, v4, v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p2

    goto :goto_5

    :cond_c
    move-object p2, p1

    :goto_5
    sput-object p2, Lcom/chimeragaming/pixelnavigator/ui/SystemCardArtwork;->nesLogo:Landroid/graphics/Bitmap;

    .line 63
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/SystemCardArtwork;->nesLogo:Landroid/graphics/Bitmap;

    if-eq p2, p1, :cond_d

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 64
    :cond_d
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 67
    :cond_e
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/SystemCardArtwork;->nesLogo:Landroid/graphics/Bitmap;

    if-eqz p0, :cond_f

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/SystemCardArtwork;->nesLogo:Landroid/graphics/Bitmap;

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    .line 69
    :catch_0
    move-exception p0

    :cond_f
    :goto_6
    nop

    .line 70
    return-void

    .line 18
    :cond_10
    :goto_7
    return-void
.end method

.method public static cardWidth(Landroid/app/Activity;I)I
    .locals 3

    .line 83
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 84
    if-gtz v0, :cond_0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    .line 85
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 86
    :cond_0
    if-gtz v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 87
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 88
    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    .line 89
    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr p0, v2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    mul-int/lit8 p0, p0, 0x2

    mul-int/2addr p0, p1

    .line 90
    sub-int/2addr v0, v1

    sub-int/2addr v0, p0

    const/4 p0, 0x1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    div-int/2addr v0, p1

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static clearBackground([I[III)I
    .locals 3

    .line 73
    aget v0, p0, p2

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v1

    .line 74
    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    if-lez v2, :cond_0

    const/16 v2, 0x50

    if-ge v1, v2, :cond_0

    .line 75
    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x4

    if-lt v1, v2, :cond_0

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    if-lt v1, v0, :cond_0

    .line 76
    const/4 v0, 0x0

    aput v0, p0, p2

    .line 77
    add-int/lit8 p0, p3, 0x1

    aput p2, p1, p3

    move p3, p0

    .line 79
    :cond_0
    return p3
.end method
