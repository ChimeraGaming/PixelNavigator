.class public final Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;
.super Landroid/view/View;
.source "SecretsCredits.java"


# static fields
.field private static final BACKGROUND:I

.field private static final BLUE:I

.field private static final HEIGHT:I = 0xf8

.field private static final LIGHT:I

.field private static final MUTED:I

.field private static final PANEL:I


# instance fields
.field private final destination:Landroid/graphics/Rect;

.field private final paint:Landroid/graphics/Paint;

.field private final pixels:Landroid/graphics/Bitmap;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 17
    const/4 v0, 0x7

    const/16 v1, 0x11

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->BACKGROUND:I

    .line 18
    const/16 v0, 0x16

    const/16 v1, 0x2a

    const/16 v2, 0x8

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->PANEL:I

    .line 19
    const/16 v0, 0xa6

    const/16 v1, 0xde

    const/16 v2, 0x22

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->BLUE:I

    .line 20
    const/16 v0, 0xf6

    const/16 v1, 0xff

    const/16 v2, 0xe5

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->LIGHT:I

    .line 21
    const/16 v0, 0xbe

    const/16 v1, 0xda

    const/16 v2, 0x9b

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->MUTED:I

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;I)V
    .locals 11

    .line 42
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 24
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->paint:Landroid/graphics/Paint;

    .line 25
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->destination:Landroid/graphics/Rect;

    .line 43
    const-string v0, "Secrets. You found the Viking\'s hidden page. Beta testers: OneVikings22."

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 44
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 45
    const/16 v0, 0xf8

    mul-int/2addr p1, v0

    int-to-float p1, p1

    int-to-float p2, p2

    div-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/16 p2, 0x140

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 46
    sget-object p2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, v0, p2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->pixels:Landroid/graphics/Bitmap;

    .line 47
    new-instance p2, Landroid/graphics/Canvas;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->pixels:Landroid/graphics/Bitmap;

    invoke-direct {p2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 48
    sget v0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->BACKGROUND:I

    invoke-virtual {p2, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 49
    add-int/lit8 v4, p1, -0x4

    const/16 v5, 0xf4

    sget v6, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->BLUE:I

    const/4 v2, 0x4

    const/4 v3, 0x4

    move-object v0, p0

    move-object v1, p2

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->box(Landroid/graphics/Canvas;IIIII)V

    .line 50
    add-int/lit8 v4, p1, -0x7

    const/16 v5, 0xf1

    sget v6, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->PANEL:I

    const/4 v2, 0x7

    const/4 v3, 0x7

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->box(Landroid/graphics/Canvas;IIIII)V

    .line 51
    add-int/lit8 v7, p1, -0xe

    const/16 v0, 0x26

    const/16 v1, 0x41

    const/16 v2, 0xc

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    const/16 v2, 0xe

    const/16 v3, 0xe

    const/16 v5, 0x42

    move-object v0, p0

    move-object v1, p2

    move v4, v7

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->box(Landroid/graphics/Canvas;IIIII)V

    .line 52
    div-int/lit8 v8, p1, 0x2

    const/16 v5, 0x1a

    sget v6, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->LIGHT:I

    const-string v2, "SECRETS"

    const/16 v4, 0x32

    move v3, v8

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->textCentered(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 53
    const/16 v5, 0x44

    sget v6, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->BLUE:I

    const/16 v2, 0xe

    const/16 v3, 0x42

    move v4, v7

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->box(Landroid/graphics/Canvas;IIIII)V

    .line 55
    const/16 v5, 0xd

    sget v6, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->MUTED:I

    const-string v2, "YOU FOUND THE VIKING\'S"

    const/16 v4, 0x65

    move v3, v8

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->textCentered(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 56
    sget v6, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->MUTED:I

    const-string v2, "HIDDEN PAGE."

    const/16 v4, 0x7a

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->textCentered(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 57
    add-int/lit8 p1, p1, -0x16

    const/16 v7, 0x1e

    const/16 v9, 0x5b

    const/16 v10, 0x81

    invoke-static {v7, v9, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    const/16 v2, 0x16

    const/16 v3, 0x8a

    const/16 v5, 0x8b

    move v4, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->box(Landroid/graphics/Canvas;IIIII)V

    .line 59
    const/16 v5, 0x10

    sget v6, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->BLUE:I

    const-string v2, "BETA TESTERS"

    const/16 v4, 0xa5

    move v3, v8

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->textCentered(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 60
    const/16 v5, 0x16

    sget v6, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->LIGHT:I

    const-string v2, "OneVikings22"

    const/16 v4, 0xcc

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->textCentered(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 61
    const/16 v5, 0xdd

    invoke-static {v7, v9, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    const/16 v2, 0x16

    const/16 v3, 0xdc

    move v4, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->box(Landroid/graphics/Canvas;IIIII)V

    .line 62
    return-void
.end method

.method private box(Landroid/graphics/Canvas;IIIII)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 66
    int-to-float p2, p2

    int-to-float p3, p3

    int-to-float p4, p4

    int-to-float p5, p5

    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 67
    return-void
.end method

.method public static replace(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 4

    .line 28
    nop

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    goto :goto_0

    .line 29
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v2, v2, Landroid/widget/TextView;

    if-eqz v2, :cond_1

    .line 30
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 31
    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-static {v3, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 32
    invoke-virtual {v2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 33
    invoke-virtual {v2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setSubpixelText(Z)V

    .line 35
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 36
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 37
    const/high16 v2, 0x43c80000    # 400.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x428c0000    # 70.0f

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sub-int/2addr v1, v0

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 38
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;

    invoke-direct {v1, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;-><init>(Landroid/app/Activity;I)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {p0, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 39
    return-void
.end method

.method private text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V
    .locals 2

    .line 70
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 71
    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->paint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p6, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 72
    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->paint:Landroid/graphics/Paint;

    invoke-virtual {p6, v0}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    .line 73
    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p6, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 74
    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->paint:Landroid/graphics/Paint;

    int-to-float p5, p5

    invoke-virtual {p6, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 75
    int-to-float p3, p3

    int-to-float p4, p4

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 76
    return-void
.end method

.method private textCentered(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V
    .locals 7

    .line 79
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 80
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->paint:Landroid/graphics/Paint;

    int-to-float v1, p5

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 81
    int-to-float p3, p3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sub-float/2addr p3, v0

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result v3

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 82
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 85
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 86
    sget v0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->BACKGROUND:I

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 87
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->pixels:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x43780000    # 248.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 88
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->pixels:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 89
    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 90
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->destination:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->getWidth()I

    move-result v3

    sub-int/2addr v3, v1

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->getHeight()I

    move-result v4

    sub-int/2addr v4, v0

    div-int/lit8 v4, v4, 0x2

    .line 91
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->getWidth()I

    move-result v5

    add-int/2addr v5, v1

    div-int/lit8 v5, v5, 0x2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->getHeight()I

    move-result v1

    add-int/2addr v1, v0

    div-int/lit8 v1, v1, 0x2

    .line 90
    invoke-virtual {v2, v3, v4, v5, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 92
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 93
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 94
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->pixels:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->destination:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/SecretsCredits;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 95
    return-void
.end method
