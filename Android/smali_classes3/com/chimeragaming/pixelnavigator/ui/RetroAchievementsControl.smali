.class public final Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl;
.super Ljava/lang/Object;
.source "RetroAchievementsControl.java"


# static fields
.field private static logo:Landroid/graphics/Bitmap;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static available(Landroid/content/Context;Ljava/lang/Object;)Z
    .locals 4

    .line 14
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getId"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->mapped(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-lez p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 15
    :catch_0
    move-exception p0

    return v0
.end method

.method public static draw(Landroid/graphics/Canvas;Landroid/content/Context;Ljava/lang/Object;Landroid/graphics/RectF;F)V
    .locals 5

    .line 50
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 51
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl;->available(Landroid/content/Context;Ljava/lang/Object;)Z

    move-result p2

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz p2, :cond_1

    .line 52
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl;->logo(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 53
    :cond_0
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p2

    const p4, 0x3f3851ec    # 0.72f

    mul-float/2addr p2, p4

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result p4

    const v2, 0x3f266666    # 0.65f

    mul-float/2addr p4, v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr p2, v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr p4, v2

    invoke-static {p2, p4}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 54
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    int-to-float p4, p4

    mul-float/2addr p4, p2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    .line 55
    new-instance p2, Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    div-float/2addr p4, v1

    sub-float/2addr v3, p4

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    div-float/2addr v2, v1

    sub-float/2addr v4, v2

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    add-float/2addr v1, p4

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result p3

    add-float/2addr p3, v2

    invoke-direct {p2, v3, v4, v1, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 p3, 0x0

    invoke-virtual {p0, p1, p3, p2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 56
    goto :goto_0

    .line 57
    :cond_1
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const p1, -0x6d6357

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 58
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p1

    const/high16 p2, 0x41100000    # 9.0f

    div-float/2addr p1, p2

    invoke-static {p4, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 59
    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    invoke-virtual {v0}, Landroid/graphics/Paint;->ascent()F

    move-result p2

    invoke-virtual {v0}, Landroid/graphics/Paint;->descent()F

    move-result p4

    add-float/2addr p2, p4

    div-float/2addr p2, v1

    sub-float/2addr p1, p2

    .line 60
    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTextSize()F

    move-result p4

    const v1, 0x3f0f5c29    # 0.56f

    mul-float/2addr p4, v1

    sub-float p4, p1, p4

    const-string v2, "No Retro"

    invoke-virtual {p0, v2, p2, p4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 61
    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTextSize()F

    move-result p3

    mul-float/2addr p3, v1

    add-float/2addr p1, p3

    const-string p3, "Achievements"

    invoke-virtual {p0, p3, p2, p1, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 63
    :goto_0
    return-void
.end method

.method public static hit(Landroid/content/Context;Ljava/lang/Object;)Landroid/view/View;
    .locals 2

    .line 21
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 22
    const-string v1, "ingame_achievements"

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 23
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl;->label(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 24
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl;->available(Landroid/content/Context;Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 25
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V

    .line 26
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl$$ExternalSyntheticLambda1;-><init>(Landroid/view/View;Landroid/content/Context;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 27
    return-object v0
.end method

.method public static label(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 18
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl;->available(Landroid/content/Context;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "RetroAchievements"

    goto :goto_0

    :cond_0
    const-string p0, "No RetroAchievements"

    :goto_0
    return-object p0
.end method

.method static synthetic lambda$hit$0(Landroid/view/View;Landroid/content/Context;Ljava/lang/Object;Landroid/view/View;)V
    .locals 0

    .line 26
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result p0

    if-eqz p0, :cond_0

    check-cast p1, Landroid/app/Activity;

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->showInGame(Landroid/app/Activity;Ljava/lang/Object;)Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method static synthetic lambda$row$1(Landroid/content/Context;Ljava/lang/Object;Landroid/view/View;)V
    .locals 0

    .line 46
    check-cast p0, Landroid/app/Activity;

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->showInGame(Landroid/app/Activity;Ljava/lang/Object;)Landroid/app/Dialog;

    return-void
.end method

.method private static logo(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 5

    .line 30
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl;->logo:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    .line 31
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 32
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v4, "retroachievements_plain"

    invoke-virtual {v2, v4, v3, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-static {v1, p0, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl;->logo:Landroid/graphics/Bitmap;

    .line 34
    :cond_0
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl;->logo:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public static row(Landroid/content/Context;Ljava/lang/Object;)Landroid/view/View;
    .locals 8

    .line 37
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl;->available(Landroid/content/Context;Ljava/lang/Object;)Z

    move-result v0

    .line 38
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 39
    const-string v2, "ingame_achievements"

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl;->label(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 40
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 41
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl;->logo(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 42
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, 0x42080000    # 34.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 43
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    div-int/lit8 v3, v3, 0x3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 44
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl;->label(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v0, :cond_0

    const/4 v4, -0x1

    goto :goto_0

    :cond_0
    const v4, -0x6d6357

    :goto_0
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41880000    # 17.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 45
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const v7, 0x3ecccccd    # 0.4f

    :goto_1
    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 46
    if-eqz v0, :cond_2

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "VIEW"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, -0xa75501

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 47
    :cond_2
    return-object v1
.end method
