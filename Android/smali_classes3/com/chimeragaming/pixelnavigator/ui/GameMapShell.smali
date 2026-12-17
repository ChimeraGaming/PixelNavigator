.class public final Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;
.super Ljava/lang/Object;
.source "GameMapShell.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;
    }
.end annotation


# static fields
.field private static final installed:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final touches:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 27
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->installed:Ljava/util/Map;

    .line 28
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 29
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->touches:Ljava/util/Map;

    .line 28
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 6

    .line 325
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 326
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 327
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 328
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 329
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 330
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda10;

    invoke-direct {v2, p4}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda10;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 331
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x3a

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {p4, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 332
    const/16 p4, 0x11

    invoke-static {p0, p2, p4, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 333
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/4 v5, -0x2

    invoke-direct {p4, v4, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 334
    const/16 p2, 0xf

    const p4, -0xa75501

    invoke-static {p0, p3, p2, p4, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 335
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 336
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->rule(Landroid/content/Context;)Landroid/view/View;

    move-result-object p2

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-direct {p3, v3, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 337
    return-void
.end method

.method private static battleActive(Landroid/view/View;)Z
    .locals 2

    .line 288
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 289
    :cond_0
    const-string v0, "shownBattle"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->optionalField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    .line 290
    const-string v0, "liveBattle"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->optionalField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 291
    :cond_1
    const-string v0, "current"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->optionalField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 292
    const-string v0, "state"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->optionalField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 293
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "battle"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->optionalField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 290
    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static column(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 3

    .line 317
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 318
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 319
    const/16 v1, 0x1c

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v2, 0xe

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result p0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 320
    return-object v0
.end method

.method private static controlContains(Landroid/view/View;IILandroid/graphics/Rect;[I)Z
    .locals 2

    .line 273
    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->isClickable()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 274
    :cond_0
    invoke-virtual {p0, p3}, Landroid/view/View;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 275
    :cond_1
    invoke-virtual {p0, p4}, Landroid/view/View;->getLocationOnScreen([I)V

    aget p0, p4, v1

    const/4 v0, 0x1

    aget p4, p4, v0

    invoke-virtual {p3, p0, p4}, Landroid/graphics/Rect;->offset(II)V

    .line 276
    invoke-virtual {p3, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p0

    return p0

    .line 273
    :cond_2
    :goto_0
    return v1
.end method

.method private static directControlAt(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 249
    instance-of v0, p0, Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 250
    :cond_0
    check-cast p0, Landroid/widget/FrameLayout;

    .line 251
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    const/4 v2, 0x2

    new-array v2, v2, [I

    .line 252
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    .line 253
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    :goto_0
    if-lez v4, :cond_2

    .line 254
    invoke-virtual {p0, v4}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-static {v6, v3, p1, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->controlContains(Landroid/view/View;IILandroid/graphics/Rect;[I)Z

    move-result v6

    if-eqz v6, :cond_1

    return v5

    .line 253
    :cond_1
    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    .line 257
    :cond_2
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v4

    if-lez v4, :cond_3

    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v3, p1, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->taggedControlAt(Landroid/view/View;IILandroid/graphics/Rect;[I)Z

    move-result p0

    if-eqz p0, :cond_3

    move v1, v5

    :cond_3
    return v1
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 355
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

.method private static field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    .line 360
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 361
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 362
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 363
    :catch_0
    move-exception p0

    .line 364
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing companion field: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static geometry(Landroid/view/View;II)V
    .locals 4

    .line 310
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->isMapOnly(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 311
    :cond_0
    const-string v0, "contentRect"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, p1, p2}, Landroid/graphics/Rect;->set(IIII)V

    .line 312
    const-string p1, "dexRect"

    const-string p2, "hubRect"

    const-string v0, "questsRect"

    const-string v2, "mapRect"

    const-string v3, "settingsRect"

    filled-new-array {v0, v2, v3, p1, p2}, [Ljava/lang/String;

    move-result-object p1

    :goto_0
    const/4 p2, 0x5

    if-ge v1, p2, :cond_1

    aget-object p2, p1, v1

    .line 313
    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->setEmpty()V

    .line 312
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 314
    :cond_1
    return-void
.end method

.method public static install(Landroid/view/View;Landroid/view/View;)V
    .locals 27

    .line 44
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    instance-of v0, v8, Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 45
    :cond_0
    const-string v0, "game"

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    .line 46
    const-string v0, "getCategoryId"

    invoke-static {v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->profile(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "pokemon"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 47
    :cond_1
    const-string v0, "content"

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Landroid/widget/FrameLayout;

    .line 48
    const-string v0, "mapHit"

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Landroid/view/View;

    .line 49
    const-string v0, "settingsHit"

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Landroid/view/View;

    .line 50
    const-string v0, "hubHit"

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Landroid/view/View;

    .line 51
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v15

    .line 52
    instance-of v0, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;

    if-eqz v0, :cond_2

    .line 53
    move-object v0, v9

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;

    move-object v6, v0

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    .line 54
    :goto_0
    instance-of v0, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    if-eqz v0, :cond_3

    .line 55
    move-object v0, v9

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;

    move-object v5, v0

    goto :goto_1

    :cond_3
    const/4 v5, 0x0

    .line 56
    :goto_1
    const-string v0, "getId"

    invoke-static {v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->profile(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 57
    const-string v1, "getDisplayName"

    invoke-static {v10, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->profile(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 58
    if-eqz v6, :cond_4

    const-string v0, "oracle_seasons.map_only"

    goto :goto_2

    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "map_only."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2
    move-object v3, v0

    .line 59
    const-string v0, "pixelnavigator_settings"

    const/4 v4, 0x0

    invoke-virtual {v15, v0, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 60
    const/4 v2, 0x1

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 61
    if-eqz v6, :cond_5

    invoke-virtual {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->setMapOnly(Z)V

    .line 62
    :cond_5
    if-eqz v5, :cond_6

    invoke-virtual {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->setMapOnly(Z)V

    .line 64
    :cond_6
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v15}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 65
    const/high16 v7, -0x1000000

    invoke-virtual {v4, v7}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 66
    invoke-virtual {v4, v2}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 67
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v2, " tap menu"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 69
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 70
    const/4 v2, 0x1

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 71
    const/high16 v2, -0x1000000

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 72
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    move-object/from16 v17, v14

    const/4 v14, -0x1

    invoke-direct {v2, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v7, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 75
    const/4 v14, 0x1

    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 76
    const/16 v14, 0x1c

    move-object/from16 v19, v4

    invoke-static {v15, v14}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v9, 0x1e

    invoke-static {v15, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v9

    move-object/from16 v20, v10

    invoke-static {v15, v14}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v10

    const/16 v14, 0x12

    invoke-static {v15, v14}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-virtual {v2, v4, v9, v10, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 77
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/4 v10, -0x1

    invoke-direct {v4, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    const v14, -0xa75501

    const/16 v4, 0x1c

    const/4 v9, 0x1

    invoke-static {v15, v1, v4, v14, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v10

    .line 79
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 80
    const-string v4, "Tap Menu"

    const/16 v9, 0x17

    const/4 v10, -0x1

    const/4 v14, 0x0

    invoke-static {v15, v4, v9, v10, v14}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 81
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v9, v10, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 82
    const/4 v10, 0x6

    invoke-static {v15, v10}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v14

    iput v14, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 83
    invoke-virtual {v2, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Map and game options for "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, "."

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/16 v9, 0xe

    const v14, -0x635a4d

    const/4 v10, 0x0

    invoke-static {v15, v4, v9, v14, v10}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 86
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/4 v14, -0x1

    invoke-direct {v10, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 87
    const/16 v9, 0x8

    invoke-static {v15, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v14

    iput v14, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 88
    invoke-virtual {v2, v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    const-string v4, "Hold items on the map to see their contents."

    const/4 v9, 0x0

    const v10, -0x635a4d

    const/16 v14, 0xe

    invoke-static {v15, v4, v14, v10, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 91
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/4 v14, -0x1

    invoke-direct {v9, v14, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 92
    const/4 v10, 0x6

    invoke-static {v15, v10}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 93
    invoke-virtual {v2, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    invoke-static {v15}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->rule(Landroid/content/Context;)Landroid/view/View;

    move-result-object v2

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, 0x1

    invoke-static {v15, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-direct {v4, v14, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 97
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 98
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v9, v14, v4, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    invoke-static {v15}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 100
    invoke-static {v15}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 101
    move-object/from16 v21, v7

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v22, v13

    const/4 v13, 0x0

    invoke-direct {v7, v13, v14, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    invoke-static {v15}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->rule(Landroid/content/Context;)Landroid/view/View;

    move-result-object v7

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v23, v9

    const/4 v13, 0x1

    invoke-static {v15, v13}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-direct {v10, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    invoke-direct {v7, v10, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    const-string v2, "EXIT SETTINGS"

    const/16 v9, 0x10

    const v7, -0xa75501

    invoke-static {v15, v2, v9, v7, v10}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v13

    .line 106
    const/16 v10, 0x15

    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 107
    const/4 v2, 0x1

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 108
    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 109
    const-string v2, "Exit settings"

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 110
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 111
    const/16 v7, 0x30

    invoke-static {v15, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v14, 0x35

    const/4 v10, -0x2

    invoke-direct {v2, v10, v7, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 112
    invoke-static {v15, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v15, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v10

    const/16 v14, 0x1c

    invoke-static {v15, v14}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v9

    const/4 v14, 0x0

    invoke-virtual {v2, v7, v10, v9, v14}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 113
    invoke-virtual {v11, v13, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    const/16 v2, 0x8

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 115
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda0;

    invoke-direct {v2, v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;Landroid/widget/TextView;)V

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    const-string v2, "settingsPage"

    invoke-static {v8, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/ScrollView;

    .line 121
    const/4 v7, 0x0

    invoke-virtual {v2, v7}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Landroid/widget/LinearLayout;

    .line 122
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 123
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " view"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 124
    const/16 v1, -0x2a48

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 125
    const/high16 v1, 0x41880000    # 17.0f

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 126
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 127
    const/16 v1, 0x18

    invoke-static {v15, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v7, 0x8

    invoke-static {v15, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v10

    const/4 v7, 0x0

    invoke-virtual {v2, v7, v1, v7, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 128
    const/4 v7, 0x1

    invoke-virtual {v9, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 129
    new-instance v10, Landroid/widget/Switch;

    invoke-direct {v10, v15}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 130
    const-string v1, "Map-only view with tap menu"

    invoke-virtual {v10, v1}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 131
    const/4 v1, -0x1

    invoke-virtual {v10, v1}, Landroid/widget/Switch;->setTextColor(I)V

    .line 132
    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v10, v1}, Landroid/widget/Switch;->setTextSize(F)V

    .line 133
    const/16 v1, 0x8

    invoke-static {v15, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v1, 0x10

    invoke-static {v15, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v14

    const/4 v1, 0x0

    invoke-virtual {v10, v1, v2, v1, v14}, Landroid/widget/Switch;->setPadding(IIII)V

    .line 134
    invoke-virtual {v10, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 135
    const/4 v2, 0x2

    invoke-virtual {v9, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 136
    new-instance v14, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;

    move/from16 v16, v0

    move-object v0, v14

    move/from16 v18, v1

    move-object/from16 v1, p0

    move-object v2, v15

    move-object v8, v4

    move-object/from16 v24, v19

    move/from16 v26, v18

    move-object/from16 v18, v11

    move/from16 v11, v26

    move-object v4, v6

    move-object/from16 v25, v6

    move-object/from16 v6, v24

    move v11, v7

    move-object v7, v13

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda1;-><init>(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Landroid/widget/FrameLayout;Landroid/widget/TextView;)V

    invoke-virtual {v10, v14}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 148
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda2;

    move-object/from16 v1, v22

    move-object/from16 v2, v24

    invoke-direct {v0, v1, v2, v13}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda2;-><init>(Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/TextView;)V

    const-string v1, "Settings"

    const-string v3, "OPEN"

    move-object/from16 v4, v23

    invoke-static {v15, v4, v1, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 153
    move-object/from16 v0, v20

    invoke-static {v15, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsControl;->row(Landroid/content/Context;Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 154
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x3a

    invoke-static {v15, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v1, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    invoke-static {v15}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->rule(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v15, v11}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-direct {v1, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda3;

    invoke-direct {v0, v12, v13, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda3;-><init>(Landroid/view/View;Landroid/widget/TextView;Landroid/widget/FrameLayout;)V

    const-string v1, "Map"

    const-string v5, "VIEW"

    invoke-static {v15, v8, v1, v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 161
    move-object/from16 v0, p1

    instance-of v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    if-eqz v1, :cond_7

    .line 162
    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    .line 163
    invoke-virtual {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->addMapSettings(Landroid/widget/LinearLayout;)V

    .line 164
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda4;

    invoke-direct {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda4;-><init>(Landroid/widget/FrameLayout;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    const-string v5, "Items"

    invoke-static {v15, v8, v5, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 168
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda5;

    invoke-direct {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda5;-><init>(Landroid/widget/FrameLayout;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    const-string v5, "HUD"

    invoke-static {v15, v8, v5, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 172
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda6;

    invoke-direct {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda6;-><init>(Landroid/widget/FrameLayout;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    const-string v0, "Switch Map"

    const-string v3, "SWITCH"

    invoke-static {v15, v4, v0, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 177
    :cond_7
    invoke-static {v15}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->rule(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v15, v11}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v3, v21

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 179
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 180
    const/16 v1, 0x1c

    invoke-static {v15, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v15, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 181
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x4a

    invoke-static {v15, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v6, -0x1

    invoke-direct {v1, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    const-string v1, "EXIT MAP"

    const v3, -0xa75501

    const/16 v4, 0x10

    invoke-static {v15, v1, v4, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 183
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 184
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda7;

    move-object/from16 v6, v17

    invoke-direct {v3, v2, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda7;-><init>(Landroid/widget/FrameLayout;Landroid/view/View;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 188
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x1

    invoke-direct {v3, v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    const-string v1, "CLOSE"

    const v3, -0xa75501

    invoke-static {v15, v1, v4, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 190
    const/16 v3, 0x15

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 191
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda8;

    invoke-direct {v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda8;-><init>(Landroid/widget/FrameLayout;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 192
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v6, -0x1

    invoke-direct {v3, v5, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    move-object/from16 v1, v18

    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    const/16 v0, 0x8

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 196
    move-object/from16 v0, v25

    if-eqz v0, :cond_8

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda9;

    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda9;-><init>(Landroid/widget/FrameLayout;)V

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->setOnMapTapListener(Ljava/lang/Runnable;)V

    move-object/from16 v2, p0

    goto :goto_3

    .line 198
    :cond_8
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->touches:Ljava/util/Map;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;-><init>(Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$1;)V

    move-object/from16 v2, p0

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    :goto_3
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->installed:Ljava/util/Map;

    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    return-void
.end method

.method public static isMapOnly(Landroid/view/View;)Z
    .locals 2

    .line 40
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->installed:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$addRow$10(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 330
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$install$0(Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 116
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    .line 117
    const/16 p0, 0x8

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 118
    return-void
.end method

.method static synthetic lambda$install$1(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Landroid/widget/FrameLayout;Landroid/widget/TextView;Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 137
    sget-object p7, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->installed:Ljava/util/Map;

    invoke-static {p8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p7, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    const-string p7, "pixelnavigator_settings"

    const/4 v0, 0x0

    invoke-virtual {p1, p7, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 139
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, p2, p8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 140
    if-eqz p3, :cond_0

    invoke-virtual {p3, p8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->setMapOnly(Z)V

    .line 141
    :cond_0
    if-eqz p4, :cond_1

    invoke-virtual {p4, p8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->setMapOnly(Z)V

    .line 142
    :cond_1
    const/16 p1, 0x8

    invoke-virtual {p5, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 143
    if-eqz p8, :cond_2

    goto :goto_0

    :cond_2
    move v0, p1

    :goto_0
    invoke-virtual {p6, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 144
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 145
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 146
    return-void
.end method

.method static synthetic lambda$install$2(Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/TextView;)V
    .locals 0

    .line 149
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    .line 150
    const/16 p0, 0x8

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 151
    const/4 p0, 0x0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 152
    return-void
.end method

.method static synthetic lambda$install$3(Landroid/view/View;Landroid/widget/TextView;Landroid/widget/FrameLayout;)V
    .locals 0

    .line 157
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    .line 158
    const/16 p0, 0x8

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 159
    invoke-virtual {p2, p0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 160
    return-void
.end method

.method static synthetic lambda$install$4(Landroid/widget/FrameLayout;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V
    .locals 1

    .line 165
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 166
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showMapItems()V

    .line 167
    return-void
.end method

.method static synthetic lambda$install$5(Landroid/widget/FrameLayout;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V
    .locals 1

    .line 169
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 170
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showHudSettings()V

    .line 171
    return-void
.end method

.method static synthetic lambda$install$6(Landroid/widget/FrameLayout;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V
    .locals 1

    .line 173
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 174
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->switchMap()V

    .line 175
    return-void
.end method

.method static synthetic lambda$install$7(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 185
    const/16 p2, 0x8

    invoke-virtual {p0, p2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 186
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    .line 187
    return-void
.end method

.method static synthetic lambda$install$8(Landroid/widget/FrameLayout;Landroid/view/View;)V
    .locals 0

    .line 191
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$install$9(Landroid/widget/FrameLayout;)V
    .locals 1

    .line 197
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method private static optionalField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 4

    .line 297
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 298
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_1

    .line 300
    :try_start_0
    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 301
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 302
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 304
    :catch_0
    move-exception p0

    return-object v0

    .line 303
    :catch_1
    move-exception v2

    .line 304
    nop

    .line 298
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_0

    .line 306
    :cond_1
    return-object v0
.end method

.method private static profile(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 369
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 370
    :catch_0
    move-exception p0

    .line 371
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing game profile method: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static rule(Landroid/content/Context;)Landroid/view/View;
    .locals 1

    .line 349
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 350
    const p0, -0xdecfc2

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 351
    return-object v0
.end method

.method private static taggedControlAt(Landroid/view/View;IILandroid/graphics/Rect;[I)Z
    .locals 4

    .line 261
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 262
    :cond_0
    const-string v0, "map_direct_control"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->controlContains(Landroid/view/View;IILandroid/graphics/Rect;[I)Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    .line 263
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    .line 264
    check-cast p0, Landroid/view/ViewGroup;

    .line 265
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    sub-int/2addr v0, v2

    :goto_0
    if-ltz v0, :cond_3

    .line 266
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->taggedControlAt(Landroid/view/View;IILandroid/graphics/Rect;[I)Z

    move-result v3

    if-eqz v3, :cond_2

    return v2

    .line 265
    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 269
    :cond_3
    return v1
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    .line 340
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 341
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 342
    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 343
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 344
    if-eqz p4, :cond_0

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 345
    :cond_0
    return-object v0
.end method

.method public static touch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 11

    .line 203
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->isMapOnly(Landroid/view/View;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 204
    :cond_0
    const-string v0, "mapPage"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 205
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_1

    return v1

    .line 206
    :cond_1
    const-string v2, "content"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    .line 207
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 208
    const-string v3, "telemetrySource"

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->field(Landroid/view/View;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 209
    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->waitingForGame(Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 210
    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->touches:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;

    .line 211
    if-eqz p0, :cond_2

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;->candidate:Z

    .line 212
    :cond_2
    return v1

    .line 214
    :cond_3
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_4

    return v1

    .line 215
    :cond_4
    instance-of v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;

    if-eqz v3, :cond_5

    return v1

    .line 216
    :cond_5
    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->touches:Ljava/util/Map;

    invoke-interface {v3, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;

    .line 217
    if-nez v3, :cond_6

    return v1

    .line 218
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v5

    .line 219
    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->directControlAt(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 220
    iput-boolean v1, v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;->candidate:Z

    .line 221
    return v1

    .line 223
    :cond_7
    if-nez v5, :cond_8

    .line 224
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p0

    iput p0, v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;->x:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p0

    iput p0, v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;->y:F

    .line 225
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide p0

    iput-wide p0, v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;->at:J

    iput-boolean v4, v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;->candidate:Z

    goto/16 :goto_3

    .line 226
    :cond_8
    const/4 v6, 0x5

    if-eq v5, v6, :cond_e

    const/4 v6, 0x3

    if-ne v5, v6, :cond_9

    goto :goto_2

    .line 228
    :cond_9
    const/4 v7, 0x2

    if-ne v5, v7, :cond_b

    iget-boolean v7, v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;->candidate:Z

    if-eqz v7, :cond_b

    .line 229
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p0

    .line 230
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;->x:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    int-to-float p0, p0

    cmpl-float v0, v0, p0

    if-gtz v0, :cond_a

    .line 231
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v0, v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;->y:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p0, p1, p0

    if-lez p0, :cond_d

    :cond_a
    iput-boolean v1, v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;->candidate:Z

    goto :goto_1

    .line 232
    :cond_b
    if-ne v5, v4, :cond_d

    .line 233
    iget-boolean p0, v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;->candidate:Z

    if-eqz p0, :cond_c

    .line 234
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v7

    iget-wide v9, v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;->at:J

    sub-long/2addr v7, v9

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result p0

    int-to-long v9, p0

    cmp-long p0, v7, v9

    if-gez p0, :cond_c

    move p0, v4

    goto :goto_0

    :cond_c
    move p0, v1

    .line 235
    :goto_0
    iput-boolean v1, v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;->candidate:Z

    .line 236
    if-eqz p0, :cond_f

    .line 237
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p0

    .line 238
    invoke-virtual {p0, v6}, Landroid/view/MotionEvent;->setAction(I)V

    .line 239
    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 240
    invoke-virtual {p0}, Landroid/view/MotionEvent;->recycle()V

    .line 241
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 242
    return v4

    .line 232
    :cond_d
    :goto_1
    goto :goto_3

    .line 227
    :cond_e
    :goto_2
    iput-boolean v1, v3, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$Touch;->candidate:Z

    .line 245
    :cond_f
    :goto_3
    return v1
.end method

.method private static waitingForGame(Landroid/view/View;)Z
    .locals 5

    .line 281
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 283
    :cond_0
    :try_start_0
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "hasDetectedGame"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 284
    :catch_0
    move-exception p0

    return v0
.end method
