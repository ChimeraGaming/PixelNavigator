.class public final Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;
.super Ljava/lang/Object;
.source "PokemonDexLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/View;I)I
    .locals 0

    .line 15
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->dp(Landroid/view/View;I)I

    move-result p0

    return p0
.end method

.method public static card(Landroid/view/View;)V
    .locals 10

    .line 18
    check-cast p0, Landroid/widget/FrameLayout;

    .line 19
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 20
    const/16 v2, 0x50

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->dp(Landroid/view/View;I)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/widget/FrameLayout;->setMinimumHeight(I)V

    .line 21
    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->dp(Landroid/view/View;I)I

    move-result v3

    const/16 v4, 0x8

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->dp(Landroid/view/View;I)I

    move-result v5

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->dp(Landroid/view/View;I)I

    move-result v6

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->dp(Landroid/view/View;I)I

    move-result v7

    invoke-virtual {p0, v3, v5, v6, v7}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 22
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 23
    const/16 v5, 0x11

    const/16 v6, 0x1b

    invoke-static {v4, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v5, 0x6

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->dp(Landroid/view/View;I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 24
    const/4 v5, 0x1

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->dp(Landroid/view/View;I)I

    move-result v6

    const/16 v7, 0x39

    const/16 v8, 0x45

    const/16 v9, 0x28

    invoke-static {v9, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v3, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p0, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 25
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 26
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x40

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->dp(Landroid/view/View;I)I

    move-result v6

    const/4 v7, -0x1

    invoke-direct {v3, v7, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 27
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 28
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x12

    invoke-static {p0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->dp(Landroid/view/View;I)I

    move-result v9

    invoke-static {p0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->dp(Landroid/view/View;I)I

    move-result v8

    invoke-direct {v6, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 29
    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->dp(Landroid/view/View;I)I

    move-result v4

    iput v4, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v3, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 30
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 31
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x38

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->dp(Landroid/view/View;I)I

    move-result v8

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->dp(Landroid/view/View;I)I

    move-result v6

    invoke-direct {v4, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 32
    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 33
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v4, v0, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 34
    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->dp(Landroid/view/View;I)I

    move-result v2

    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 35
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 36
    const/high16 v6, 0x41300000    # 11.0f

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v6, 0xaa

    const/16 v8, 0xb7

    const/16 v9, 0x96

    invoke-static {v9, v6, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 37
    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v2, 0x0

    invoke-virtual {v4, v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 38
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 39
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 40
    const/4 v2, 0x4

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout;->dp(Landroid/view/View;I)I

    move-result v2

    invoke-virtual {v1, v0, v2, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 41
    move v2, v0

    :goto_0
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 42
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 43
    instance-of v4, v3, Landroid/widget/TextView;

    if-eqz v4, :cond_0

    check-cast v3, Landroid/widget/TextView;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 41
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 45
    :cond_1
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setDefaultFocusHighlightEnabled(Z)V

    .line 46
    return-void
.end method

.method private static dp(Landroid/view/View;I)I
    .locals 0

    .line 16
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static install(Landroid/widget/GridView;)V
    .locals 1

    .line 48
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexLayout$GridGeometry;-><init>(Landroid/widget/GridView;)V

    invoke-virtual {p0, v0}, Landroid/widget/GridView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 49
    return-void
.end method
