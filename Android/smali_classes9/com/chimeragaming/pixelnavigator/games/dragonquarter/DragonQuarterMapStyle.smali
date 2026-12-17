.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle;
.super Ljava/lang/Object;
.source "DragonQuarterMapStyle.java"


# static fields
.field private static final KEY:Ljava/lang/String; = "game.breath_of_fire_dragon_quarter.map_style"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 0

    .line 17
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static attach(Ljava/lang/Object;Landroid/widget/LinearLayout;)V
    .locals 13

    .line 31
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "game"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 32
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 33
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 34
    const-string v2, "breath_of_fire_dragon_quarter"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getId"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 35
    :cond_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 36
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 37
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 38
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 39
    const/high16 v4, 0x41000000    # 8.0f

    mul-float/2addr v4, v2

    float-to-int v4, v4

    invoke-virtual {v3, v5, v4, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 40
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 41
    const-string v6, "Map Style"

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 42
    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 43
    const/16 v6, 0xeb

    const/16 v7, 0xe6

    const/16 v8, 0xe0

    invoke-static {v8, v7, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 44
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 45
    new-instance v4, Landroid/widget/Spinner;

    invoke-direct {v4, v0, v1}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;I)V

    .line 46
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle$1;

    const-string v10, "3D"

    const-string v11, "Top Down"

    const-string v12, "Collision"

    filled-new-array {v10, v11, v12}, [Ljava/lang/String;

    move-result-object v10

    const v11, 0x1090008

    invoke-direct {v9, v0, v11, v10, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle$1;-><init>(Landroid/content/Context;I[Ljava/lang/String;F)V

    .line 64
    const v10, 0x1090009

    invoke-virtual {v9, v10}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 65
    invoke-virtual {v4, v9}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 66
    invoke-static {v8, v7, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/Spinner;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 67
    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    const/4 v7, 0x7

    const/16 v8, 0x11

    const/4 v9, 0x2

    invoke-static {v9, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-direct {v6, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v4, v6}, Landroid/widget/Spinner;->setPopupBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 68
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle;->style(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    .line 69
    const-string v7, "rendering"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    move v1, v5

    goto :goto_0

    :cond_1
    const-string v7, "topdown"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_0

    :cond_2
    move v1, v9

    :goto_0
    invoke-virtual {v4, v1, v5}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 70
    const/high16 v1, 0x42400000    # 48.0f

    mul-float/2addr v2, v1

    float-to-int v1, v2

    invoke-virtual {v4, v1}, Landroid/widget/Spinner;->setMinimumHeight(I)V

    .line 71
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle$2;

    invoke-direct {v1, v0, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle$2;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    invoke-virtual {v4, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 85
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p0, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    nop

    .line 90
    return-void

    .line 87
    :catch_0
    move-exception p0

    .line 88
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Dragon Quarter map settings could not be created"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 26
    const-string v0, "pixelnavigator_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static style(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 22
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "game.breath_of_fire_dragon_quarter.map_style"

    const-string v1, "topdown"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
