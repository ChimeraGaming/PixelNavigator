.class public final Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;
.super Landroid/widget/FrameLayout;
.source "WelcomePage.java"


# instance fields
.field private final actions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/Button;",
            ">;"
        }
    .end annotation
.end field

.field private final artwork:Landroid/widget/ImageView;

.field private final imageHeight:I

.field private final imageWidth:I


# direct methods
.method private constructor <init>(Landroid/app/Activity;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Landroid/widget/Button;",
            ">;)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 38
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->actions:Ljava/util/List;

    .line 39
    const/4 v0, 0x7

    const/16 v1, 0x11

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->setBackgroundColor(I)V

    .line 40
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->artwork:Landroid/widget/ImageView;

    .line 41
    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 42
    :goto_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->artwork:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    if-eqz v0, :cond_1

    const-string v0, "welcome_pixelnavigator_bottom"

    goto :goto_1

    :cond_1
    const-string v0, "welcome_pixelnavigator"

    .line 43
    :goto_1
    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 42
    const-string v6, "drawable"

    invoke-virtual {v4, v0, v6, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 44
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->artwork:Landroid/widget/ImageView;

    sget-object v3, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 45
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->artwork:Landroid/widget/ImageView;

    const-string v3, "Welcome to PixelNavigator. Open beta. PixelNavigator is being tested across ROM hacks, game versions, and emulator builds. Map and sprite data can vary between ROMs."

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 46
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->artwork:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->imageWidth:I

    .line 47
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->artwork:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->imageHeight:I

    .line 48
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->artwork:Landroid/widget/ImageView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 49
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 50
    invoke-virtual {v0}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 51
    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 52
    const-string v3, ""

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 53
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 54
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 55
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinHeight(I)V

    .line 56
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/Button;->setPadding(IIII)V

    .line 57
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 58
    goto :goto_2

    .line 59
    :cond_2
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage$$ExternalSyntheticLambda0;

    invoke-direct {p2, p1}, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    invoke-static {p1, p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/SetupPageClose;->add(Landroid/app/Activity;Landroid/widget/FrameLayout;Ljava/lang/Runnable;)V

    .line 60
    return-void
.end method

.method public static create(Landroid/app/Activity;Landroid/view/View;)Landroid/view/View;
    .locals 1

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 22
    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->findButtons(Landroid/view/View;Ljava/util/List;)V

    .line 23
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;

    invoke-direct {p1, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;-><init>(Landroid/app/Activity;Ljava/util/List;)V

    return-object p1
.end method

.method private static findButtons(Landroid/view/View;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Landroid/widget/Button;",
            ">;)V"
        }
    .end annotation

    .line 27
    instance-of v0, p0, Landroid/widget/Button;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/widget/Button;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 28
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 29
    check-cast p0, Landroid/view/ViewGroup;

    .line 30
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 31
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->findButtons(Landroid/view/View;Ljava/util/List;)V

    .line 30
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 34
    :cond_1
    return-void
.end method

.method static synthetic lambda$new$0(Landroid/app/Activity;)V
    .locals 0

    .line 59
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 10

    .line 64
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 65
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 66
    int-to-float v0, v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->imageWidth:I

    int-to-float v2, v2

    div-float v2, v0, v2

    int-to-float v1, v1

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->imageHeight:I

    int-to-float v3, v3

    div-float v3, v1, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 67
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->imageWidth:I

    int-to-float v3, v3

    mul-float/2addr v3, v2

    sub-float/2addr v0, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 68
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->imageHeight:I

    int-to-float v4, v4

    mul-float/2addr v4, v2

    sub-float/2addr v1, v4

    div-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 69
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->getContext()Landroid/content/Context;

    move-result-object v3

    check-cast v3, Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Display;->getDisplayId()I

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v4

    .line 70
    :goto_0
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 71
    invoke-virtual {v5, v2, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 72
    int-to-float v6, v0

    int-to-float v7, v1

    invoke-virtual {v5, v6, v7}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 73
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->artwork:Landroid/widget/ImageView;

    invoke-virtual {v6, v5}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 74
    nop

    :goto_1
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->actions:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_7

    .line 75
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->actions:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/Button;

    invoke-virtual {v5}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 76
    const/high16 v6, 0x44a80000    # 1344.0f

    if-eqz v3, :cond_1

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->imageWidth:I

    int-to-float v7, v7

    const/high16 v8, 0x43b40000    # 360.0f

    mul-float/2addr v7, v8

    div-float/2addr v7, v6

    goto :goto_2

    :cond_1
    const/high16 v7, 0x44040000    # 528.0f

    :goto_2
    mul-float/2addr v7, v2

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    add-int/2addr v7, v0

    iput v7, v5, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 77
    const v7, 0x44928000    # 1172.0f

    if-eqz v3, :cond_3

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->imageHeight:I

    int-to-float v8, v8

    if-nez v4, :cond_2

    const v9, 0x4431c000    # 711.0f

    goto :goto_3

    :cond_2
    const v9, 0x44474000    # 797.0f

    :goto_3
    mul-float/2addr v8, v9

    div-float/2addr v8, v7

    goto :goto_5

    :cond_3
    if-nez v4, :cond_4

    const/16 v8, 0x23e

    goto :goto_4

    :cond_4
    const/16 v8, 0x292

    :goto_4
    int-to-float v8, v8

    :goto_5
    mul-float/2addr v8, v2

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    add-int/2addr v8, v1

    iput v8, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 78
    if-eqz v3, :cond_5

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->imageWidth:I

    int-to-float v8, v8

    const v9, 0x441c4000    # 625.0f

    mul-float/2addr v8, v9

    div-float/2addr v8, v6

    goto :goto_6

    :cond_5
    const v8, 0x44188000    # 610.0f

    :goto_6
    mul-float/2addr v8, v2

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 79
    if-eqz v3, :cond_6

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/WelcomePage;->imageHeight:I

    int-to-float v6, v6

    const/high16 v8, 0x42940000    # 74.0f

    mul-float/2addr v6, v8

    div-float/2addr v6, v7

    goto :goto_7

    :cond_6
    const/high16 v6, 0x42900000    # 72.0f

    :goto_7
    mul-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 74
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 81
    :cond_7
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 82
    return-void
.end method
