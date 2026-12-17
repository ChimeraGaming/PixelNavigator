.class public final Lcom/chimeragaming/pixelnavigator/ui/GameLibraryUi;
.super Ljava/lang/Object;
.source "GameLibraryUi.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 21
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

.method public static installSort(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 10

    .line 25
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 26
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 27
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 29
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 30
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 31
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 32
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 33
    const/16 v4, 0x26

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v6, -0x2

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 32
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 34
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v7, 0x1

    invoke-direct {v3, v0, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 36
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 37
    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 38
    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 39
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 40
    const/16 v5, 0xbd

    const/16 v8, 0xe7

    const/16 v9, 0x7b

    invoke-static {v9, v5, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 41
    const/16 v5, 0xa

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v1, v8, v0, v5, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 42
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Sort By: "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->mode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 43
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 44
    const/4 v8, 0x2

    const/4 v9, 0x7

    invoke-static {v8, v9, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v5, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 45
    invoke-static {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v7, 0x37

    const/16 v8, 0x44

    const/16 v9, 0x23

    invoke-static {v9, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v5, v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 46
    const/4 v3, 0x4

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v5, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 47
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 48
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 49
    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameLibraryUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 48
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 50
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/GameLibraryUi$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/GameLibraryUi$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Landroid/widget/TextView;Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    invoke-direct {p0, p2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v2, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 67
    return-void
.end method

.method static synthetic lambda$installSort$0(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;I)V
    .locals 2

    .line 54
    aget-object p1, p1, p4

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->setMode(Landroid/content/Context;Ljava/lang/String;)V

    .line 56
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string p4, "showGames"

    .line 57
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    .line 56
    invoke-virtual {p1, p4, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 58
    const/4 p4, 0x1

    invoke-virtual {p1, p4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 59
    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 62
    goto :goto_0

    .line 60
    :catch_0
    move-exception p1

    .line 61
    const-string p1, "Could not refresh games"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 63
    :goto_0
    return-void
.end method

.method static synthetic lambda$installSort$1(Landroid/app/Activity;Landroid/widget/TextView;Ljava/lang/Object;Ljava/lang/String;Landroid/view/View;)V
    .locals 2

    .line 51
    const-string p4, "Alphanumerical"

    const-string v0, "Recent"

    filled-new-array {v0, p4}, [Ljava/lang/String;

    move-result-object p4

    .line 52
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->mode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 53
    xor-int/lit8 v0, v0, 0x1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameLibraryUi$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p4, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/GameLibraryUi$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1, p4, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown;->show(Landroid/app/Activity;Landroid/view/View;[Ljava/lang/String;ILcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;)V

    .line 64
    return-void
.end method
