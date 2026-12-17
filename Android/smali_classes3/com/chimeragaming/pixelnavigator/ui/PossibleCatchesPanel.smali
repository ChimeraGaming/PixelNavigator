.class public final Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;
.super Ljava/lang/Object;
.source "PossibleCatchesPanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$OnPokemonSelected;,
        Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;
    }
.end annotation


# static fields
.field private static final speciesIds:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private baseHeight:F

.field private baseWidth:F

.field private final bounds:Landroid/graphics/RectF;

.field private collapsed:Z

.field private final density:F

.field private downX:F

.field private downY:F

.field private moved:Z

.field private onPokemonSelected:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$OnPokemonSelected;

.field private pinchAnchorX:F

.field private pinchAnchorY:F

.field private pinchIdA:I

.field private pinchIdB:I

.field private pinchSize:F

.field private pinchSpan:F

.field private preferences:Landroid/content/SharedPreferences;

.field private resizing:Z

.field private final scaledDensity:F

.field private screenHeight:F

.field private screenWidth:F

.field private selectedSprite:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;

.field private size:F

.field private final spriteHits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;",
            ">;"
        }
    .end annotation
.end field

.field private startLeft:F

.field private startSize:F

.field private startTop:F

.field private tracking:Z

.field private x:F

.field private y:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->speciesIds:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(FF)V
    .locals 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->spriteHits:Ljava/util/List;

    .line 23
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    .line 25
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->x:F

    const v1, 0x3e3851ec    # 0.18f

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->y:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->size:F

    .line 33
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->density:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->scaledDensity:F

    .line 34
    return-void
.end method

.method public static attach(Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;Landroid/view/View;)V
    .locals 1

    .line 36
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bind(Landroid/content/Context;)V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 37
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$$ExternalSyntheticLambda0;

    invoke-direct {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$$ExternalSyntheticLambda0;-><init>(Ljava/lang/ref/WeakReference;)V

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->setOnPokemonSelected(Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$OnPokemonSelected;)V

    .line 38
    return-void
.end method

.method private static clamp(FFF)F
    .locals 0

    .line 52
    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private dp(F)F
    .locals 1

    .line 50
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private static drawCaughtBall(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V
    .locals 10

    .line 123
    new-instance v1, Landroid/graphics/RectF;

    sub-float v6, p2, p4

    sub-float v0, p3, p4

    add-float v7, p2, p4

    add-float v2, p3, p4

    invoke-direct {v1, v6, v0, v7, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 124
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 125
    const/4 v8, -0x1

    invoke-virtual {p1, v8}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0, p2, p3, p4, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 126
    const v0, -0x14b2bd

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x43340000    # 180.0f

    const/4 v4, 0x1

    const/high16 v2, 0x43340000    # 180.0f

    move-object v0, p0

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 127
    const v0, -0xe8dcd4

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v4, p3, v1

    add-float v9, p3, v1

    move-object v2, p0

    move v3, v6

    move v5, v7

    move v6, v9

    move-object v7, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 128
    const v2, 0x3eae147b    # 0.34f

    mul-float/2addr v2, p4

    invoke-virtual {p0, p2, p3, v2, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 129
    invoke-virtual {p1, v8}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3e3851ec    # 0.18f

    mul-float/2addr v2, p4

    invoke-virtual {p0, p2, p3, v2, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 130
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 131
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {p0, p2, p3, p4, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 132
    sget-object p0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 133
    return-void
.end method

.method static synthetic lambda$attach$0(Ljava/lang/ref/WeakReference;I)V
    .locals 0

    .line 37
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/EncounterDexNavigation;->open(Landroid/view/View;I)Z

    :cond_0
    return-void
.end method

.method private place(FF)V
    .locals 6

    .line 58
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->screenWidth:F

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v2

    sub-float/2addr v0, v2

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 59
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->screenHeight:F

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 60
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v4

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v5

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-static {p1, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->clamp(FFF)F

    move-result p1

    .line 61
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v4

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v5

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-static {p2, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->clamp(FFF)F

    move-result p2

    .line 62
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v4, p1, p2}, Landroid/graphics/RectF;->offsetTo(FF)V

    .line 63
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v4

    cmpl-float v4, v0, v4

    if-lez v4, :cond_0

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v4

    sub-float/2addr p1, v4

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v4

    sub-float/2addr v0, v4

    div-float/2addr p1, v0

    goto :goto_0

    :cond_0
    move p1, v2

    :goto_0
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->x:F

    .line 64
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result p1

    cmpl-float p1, v3, p1

    if-lez p1, :cond_1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result p1

    sub-float/2addr p2, p1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result p1

    sub-float/2addr v3, p1

    div-float v2, p2, v3

    :cond_1
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->y:F

    .line 65
    return-void
.end method

.method public static pokemon(Ljava/lang/Object;I)V
    .locals 1

    .line 39
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->speciesIds:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private save()V
    .locals 3

    .line 54
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->preferences:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "x"

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->x:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "y"

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->y:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->size:F

    .line 55
    const-string v2, "size"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "collapsed"

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->collapsed:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 56
    :cond_0
    return-void
.end method

.method private sp(F)F
    .locals 1

    .line 51
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->scaledDensity:F

    mul-float/2addr p1, v0

    return p1
.end method


# virtual methods
.method public bind(Landroid/content/Context;)V
    .locals 4

    .line 42
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "encounter_panel"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->preferences:Landroid/content/SharedPreferences;

    .line 43
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->preferences:Landroid/content/SharedPreferences;

    const-string v0, "x"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->x:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->preferences:Landroid/content/SharedPreferences;

    const-string v0, "y"

    const v3, 0x3e3851ec    # 0.18f

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->y:F

    .line 44
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->preferences:Landroid/content/SharedPreferences;

    const-string v0, "size"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    const v0, 0x3f266666    # 0.65f

    const/high16 v2, 0x40100000    # 2.25f

    invoke-static {p1, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->clamp(FFF)F

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->size:F

    .line 45
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->preferences:Landroid/content/SharedPreferences;

    const-string v0, "collapsed"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->collapsed:Z

    .line 46
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;Ljava/util/List;)V
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Landroid/graphics/Paint;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;",
            ">;)V"
        }
    .end annotation

    .line 67
    move-object/from16 v0, p0

    move-object/from16 v9, p1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->spriteHits:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 68
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    return-void

    .line 69
    :cond_0
    new-instance v10, Landroid/graphics/Paint;

    move-object/from16 v1, p2

    invoke-direct {v10, v1}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 70
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v11, 0x41500000    # 13.0f

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->sp(F)F

    move-result v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 71
    const-string v12, "Possible Catches"

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v13, 0x41d00000    # 26.0f

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v2

    add-float/2addr v1, v2

    .line 72
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/high16 v14, 0x41080000    # 8.5f

    const/high16 v15, 0x41280000    # 10.5f

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;

    .line 73
    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->sp(F)F

    move-result v4

    invoke-virtual {v10, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    .line 74
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v10, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->sp(F)F

    move-result v5

    invoke-virtual {v10, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 75
    const/high16 v5, 0x42380000    # 46.0f

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v5

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->getDetails()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-float/2addr v5, v3

    invoke-static {v1, v5}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 76
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 77
    goto :goto_0

    .line 78
    :cond_1
    const/high16 v2, 0x43160000    # 150.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v2

    const/high16 v8, 0x41800000    # 16.0f

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v3

    add-float/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseWidth:F

    .line 79
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->collapsed:Z

    const/high16 v7, 0x41e00000    # 28.0f

    if-eqz v1, :cond_2

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v1

    goto :goto_1

    :cond_2
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x1d

    add-int/lit8 v1, v1, 0x27

    int-to-float v1, v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v1

    :goto_1
    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseHeight:F

    .line 80
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->screenWidth:F

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->screenHeight:F

    .line 81
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->size:F

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->screenWidth:F

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v3

    sub-float/2addr v2, v3

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseWidth:F

    div-float/2addr v2, v3

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->screenHeight:F

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseHeight:F

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 82
    const v2, 0x3dcccccd    # 0.1f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 83
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseWidth:F

    mul-float/2addr v1, v5

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseHeight:F

    mul-float/2addr v2, v5

    .line 84
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v16

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->x:F

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->screenWidth:F

    sub-float/2addr v8, v1

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v17

    sub-float v8, v8, v17

    const/4 v14, 0x0

    invoke-static {v14, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    mul-float/2addr v7, v8

    add-float v7, v16, v7

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v8

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->y:F

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->screenHeight:F

    sub-float/2addr v15, v2

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v18

    sub-float v15, v15, v18

    invoke-static {v14, v15}, Ljava/lang/Math;->max(FF)F

    move-result v15

    mul-float/2addr v4, v15

    add-float/2addr v8, v4

    invoke-virtual {v3, v7, v8, v14, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 85
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v1

    iput v4, v3, Landroid/graphics/RectF;->right:F

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, v2

    iput v3, v1, Landroid/graphics/RectF;->bottom:F

    .line 86
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v9, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v9, v5, v5}, Landroid/graphics/Canvas;->scale(FF)V

    .line 87
    const v1, -0x19f6e8e0

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseWidth:F

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseHeight:F

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v8

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v14

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    const/high16 v15, 0x40800000    # 4.0f

    move/from16 v16, v5

    move v5, v7

    move v7, v6

    move v6, v8

    move v15, v7

    const/high16 v8, 0x41e00000    # 28.0f

    move v7, v14

    const/high16 v14, 0x41800000    # 16.0f

    move-object v8, v10

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 88
    const/4 v7, -0x1

    invoke-virtual {v10, v7}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->sp(F)F

    move-result v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 89
    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v1

    const/high16 v2, 0x41980000    # 19.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v2

    invoke-virtual {v9, v12, v1, v2, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 90
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v8, 0x40000000    # 2.0f

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 91
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseWidth:F

    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v2

    sub-float v11, v1, v2

    const/high16 v12, 0x41600000    # 14.0f

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v14

    .line 92
    const/high16 v6, 0x40a00000    # 5.0f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v1

    sub-float v2, v11, v1

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v1

    add-float v4, v11, v1

    move-object/from16 v1, p1

    move v3, v14

    move v5, v14

    move v12, v6

    move-object v6, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 93
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->collapsed:Z

    if-eqz v1, :cond_3

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v1

    sub-float v3, v14, v1

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v1

    add-float v5, v14, v1

    move-object/from16 v1, p1

    move v2, v11

    move v4, v11

    move-object v6, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 94
    :cond_3
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 95
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->collapsed:Z

    if-nez v1, :cond_7

    .line 96
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v1, 0x41100000    # 9.0f

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->sp(F)F

    move-result v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    const v1, -0x3d3430

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 97
    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v3

    const/high16 v4, 0x41f80000    # 31.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v4

    move-object/from16 v5, p3

    invoke-virtual {v9, v5, v3, v4, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 98
    const/high16 v3, 0x42080000    # 34.0f

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v3

    .line 99
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;

    .line 100
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->getSprite()Landroid/graphics/Bitmap;

    move-result-object v6

    .line 101
    if-eqz v6, :cond_4

    const/4 v12, 0x0

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    new-instance v12, Landroid/graphics/RectF;

    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v14

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v19

    add-float v8, v3, v19

    const/high16 v15, 0x42000000    # 32.0f

    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v15

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v20

    add-float v13, v3, v20

    invoke-direct {v12, v14, v8, v15, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v8, 0x0

    invoke-virtual {v9, v6, v8, v12, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 102
    :cond_4
    sget-object v6, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->speciesIds:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    .line 103
    if-eqz v6, :cond_5

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-lez v8, :cond_5

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->spriteHits:Ljava/util/List;

    new-instance v12, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;

    new-instance v13, Landroid/graphics/RectF;

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->left:F

    const/high16 v15, 0x40800000    # 4.0f

    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v18

    mul-float v18, v18, v16

    add-float v14, v14, v18

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->top:F

    mul-float v20, v3, v16

    add-float v11, v11, v20

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v21

    mul-float v21, v21, v16

    sub-float v2, v2, v21

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->top:F

    const/high16 v1, 0x41e00000    # 28.0f

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v22

    add-float v22, v3, v22

    mul-float v22, v22, v16

    add-float v15, v15, v22

    invoke-direct {v13, v14, v11, v2, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {v12, v13, v2}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;-><init>(Landroid/graphics/RectF;I)V

    invoke-interface {v8, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_5
    const/high16 v1, 0x41e00000    # 28.0f

    .line 104
    :goto_3
    invoke-virtual {v10, v7}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v2, 0x41280000    # 10.5f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->sp(F)F

    move-result v6

    invoke-virtual {v10, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 105
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->getName()Ljava/lang/String;

    move-result-object v6

    const/high16 v8, 0x42180000    # 38.0f

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v11

    const/high16 v12, 0x41400000    # 12.0f

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v13

    add-float/2addr v13, v3

    invoke-virtual {v9, v6, v11, v13, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 106
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v10, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v6, 0x41080000    # 8.5f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->sp(F)F

    move-result v11

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    const v11, -0x3d3430

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 107
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->getDetails()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v8

    const/high16 v14, 0x41b80000    # 23.0f

    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v14

    add-float/2addr v14, v3

    invoke-virtual {v9, v13, v8, v14, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 108
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;->getCaught()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 109
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseWidth:F

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v8

    sub-float/2addr v5, v8

    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v12

    add-float/2addr v12, v3

    const/high16 v8, 0x40e00000    # 7.0f

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v8

    invoke-static {v9, v10, v5, v12, v8}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->drawCaughtBall(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    const/high16 v8, 0x41600000    # 14.0f

    goto :goto_4

    .line 111
    :cond_6
    const v5, -0x554943

    invoke-virtual {v10, v5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v8

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 112
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseWidth:F

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v8

    sub-float/2addr v5, v8

    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v12

    add-float/2addr v12, v3

    const/high16 v13, 0x40400000    # 3.0f

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v14

    invoke-virtual {v9, v5, v12, v14, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 114
    :goto_4
    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v5, 0x41e80000    # 29.0f

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v5

    add-float/2addr v3, v5

    .line 115
    move v1, v11

    const/high16 v8, 0x40000000    # 2.0f

    const/high16 v13, 0x41d00000    # 26.0f

    const/high16 v15, 0x41000000    # 8.0f

    goto/16 :goto_2

    .line 117
    :cond_7
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v1, -0x7d6b61

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 118
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseWidth:F

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v3

    sub-float v3, v1, v3

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseHeight:F

    const/high16 v4, 0x40400000    # 3.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v5

    sub-float v5, v1, v5

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseWidth:F

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v6

    sub-float v4, v1, v6

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseHeight:F

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v2

    sub-float v6, v1, v2

    move-object/from16 v1, p1

    move v2, v3

    move v3, v5

    move v5, v6

    move-object v6, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 119
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseWidth:F

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v3

    sub-float v3, v1, v3

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseHeight:F

    const/high16 v4, 0x40400000    # 3.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v5

    sub-float v5, v1, v5

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseWidth:F

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v4

    sub-float v4, v1, v4

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseHeight:F

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v2

    sub-float v6, v1, v2

    move-object/from16 v1, p1

    move v2, v3

    move v3, v5

    move v5, v6

    move-object v6, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 120
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 121
    return-void
.end method

.method public getBounds()Landroid/graphics/RectF;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    return-object v0
.end method

.method public hide()V
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->tracking:Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->spriteHits:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->selectedSprite:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;

    return-void
.end method

.method public isCollapsed()Z
    .locals 1

    .line 48
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->collapsed:Z

    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 13

    .line 135
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 136
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    const/high16 v4, 0x40000000    # 2.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    packed-switch v2, :pswitch_data_0

    .line 189
    :pswitch_0
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->tracking:Z

    return p1

    .line 175
    :pswitch_1
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->tracking:Z

    if-nez v0, :cond_0

    return v7

    .line 176
    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pinchSpan:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_2

    .line 177
    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pinchSpan:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    if-nez v0, :cond_1

    move v7, v8

    .line 178
    :cond_1
    invoke-virtual {p1, v7}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->downX:F

    invoke-virtual {p1, v7}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->downY:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->left:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->startLeft:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->startTop:F

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->size:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->startSize:F

    .line 179
    :cond_2
    return v8

    .line 145
    :pswitch_2
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->tracking:Z

    if-nez v0, :cond_3

    return v7

    .line 146
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_4

    .line 147
    invoke-virtual {p1, v7}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pinchIdA:I

    invoke-virtual {p1, v8}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pinchIdB:I

    .line 148
    invoke-virtual {p1, v7}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v8}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    sub-float/2addr v0, v1

    float-to-double v0, v0

    invoke-virtual {p1, v7}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    invoke-virtual {p1, v8}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    sub-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pinchSpan:F

    .line 149
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->size:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pinchSize:F

    .line 150
    invoke-virtual {p1, v7}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v8}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    add-float/2addr v0, v1

    div-float/2addr v0, v4

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pinchAnchorX:F

    .line 151
    invoke-virtual {p1, v7}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p1, v8}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    add-float/2addr v0, p1

    div-float/2addr v0, v4

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    div-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pinchAnchorY:F

    .line 152
    iput-boolean v8, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->moved:Z

    iput-boolean v7, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->resizing:Z

    .line 153
    :cond_4
    return v8

    .line 188
    :pswitch_3
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->tracking:Z

    if-nez p1, :cond_5

    return v7

    :cond_5
    iput-boolean v7, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->tracking:Z

    iput-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->selectedSprite:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->save()V

    return v8

    .line 155
    :pswitch_4
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->tracking:Z

    if-nez v2, :cond_6

    return v7

    .line 156
    :cond_6
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pinchSpan:F

    cmpl-float v2, v2, v5

    const/high16 v5, 0x40100000    # 2.25f

    const v6, 0x3f266666    # 0.65f

    if-lez v2, :cond_8

    .line 157
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pinchIdA:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pinchIdB:I

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    .line 158
    if-ltz v0, :cond_7

    if-ltz v1, :cond_7

    .line 159
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v7

    sub-float/2addr v2, v7

    float-to-double v9, v2

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v7

    sub-float/2addr v2, v7

    float-to-double v11, v2

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v9

    double-to-float v2, v9

    .line 160
    iget v7, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pinchSize:F

    mul-float/2addr v7, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pinchSpan:F

    div-float/2addr v7, v2

    invoke-static {v7, v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->clamp(FFF)F

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->size:F

    .line 161
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->size:F

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->screenWidth:F

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v6

    sub-float/2addr v5, v6

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseWidth:F

    div-float/2addr v5, v6

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->screenHeight:F

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result v3

    sub-float/2addr v6, v3

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseHeight:F

    div-float/2addr v6, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 162
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseWidth:F

    mul-float/2addr v6, v2

    add-float/2addr v5, v6

    iput v5, v3, Landroid/graphics/RectF;->right:F

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseHeight:F

    mul-float/2addr v6, v2

    add-float/2addr v5, v6

    iput v5, v3, Landroid/graphics/RectF;->bottom:F

    .line 163
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    add-float/2addr v2, v3

    div-float/2addr v2, v4

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pinchAnchorX:F

    mul-float/2addr v3, v5

    sub-float/2addr v2, v3

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    add-float/2addr v0, p1

    div-float/2addr v0, v4

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pinchAnchorY:F

    mul-float/2addr p1, v1

    sub-float/2addr v0, p1

    invoke-direct {p0, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->place(FF)V

    .line 164
    :cond_7
    return v8

    .line 166
    :cond_8
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->downX:F

    sub-float p1, v0, p1

    float-to-double v2, p1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->downY:F

    sub-float p1, v1, p1

    float-to-double v9, p1

    invoke-static {v2, v3, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    const/high16 p1, 0x40c00000    # 6.0f

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result p1

    float-to-double v9, p1

    cmpl-double p1, v2, v9

    if-lez p1, :cond_9

    iput-boolean v8, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->moved:Z

    .line 167
    :cond_9
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->moved:Z

    if-eqz p1, :cond_c

    .line 168
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->resizing:Z

    if-eqz p1, :cond_b

    .line 169
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->downX:F

    sub-float/2addr v0, p1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseWidth:F

    div-float/2addr v0, p1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->downY:F

    sub-float/2addr v1, p1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseHeight:F

    div-float/2addr v1, p1

    .line 170
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->startSize:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_a

    goto :goto_0

    :cond_a
    move v0, v1

    :goto_0
    add-float/2addr p1, v0

    invoke-static {p1, v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->clamp(FFF)F

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->size:F

    .line 171
    goto :goto_1

    .line 172
    :cond_b
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->startLeft:F

    add-float/2addr p1, v0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->downX:F

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->startTop:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->downY:F

    sub-float/2addr v0, v1

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->place(FF)V

    .line 173
    :cond_c
    :goto_1
    return v8

    .line 181
    :pswitch_5
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->tracking:Z

    if-nez p1, :cond_d

    return v7

    .line 182
    :cond_d
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->moved:Z

    if-nez p1, :cond_e

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->resizing:Z

    if-nez p1, :cond_e

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->selectedSprite:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;

    if-eqz p1, :cond_e

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->selectedSprite:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->selectedSprite:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;

    goto :goto_2

    :cond_e
    move-object p1, v6

    .line 183
    :goto_2
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->moved:Z

    if-nez v0, :cond_f

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->resizing:Z

    if-nez v0, :cond_f

    if-nez p1, :cond_f

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->collapsed:Z

    xor-int/2addr v0, v8

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->collapsed:Z

    .line 184
    :cond_f
    iput-boolean v7, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->tracking:Z

    iput-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->selectedSprite:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->save()V

    .line 185
    if-eqz p1, :cond_10

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->onPokemonSelected:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$OnPokemonSelected;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->onPokemonSelected:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$OnPokemonSelected;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;->species:I

    invoke-interface {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$OnPokemonSelected;->open(I)V

    .line 186
    :cond_10
    return v8

    .line 138
    :pswitch_6
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-nez p1, :cond_11

    return v7

    .line 139
    :cond_11
    iput-boolean v8, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->tracking:Z

    iput-boolean v7, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->moved:Z

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->downX:F

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->downY:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->left:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->startLeft:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->startTop:F

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->size:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->startSize:F

    .line 140
    iput-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->selectedSprite:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->spriteHits:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v4, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-eqz v4, :cond_12

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->selectedSprite:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;

    .line 141
    :cond_13
    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pinchSpan:F

    .line 142
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->collapsed:Z

    if-eqz p1, :cond_14

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result p1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float/2addr p1, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->baseWidth:F

    div-float/2addr p1, v2

    goto :goto_3

    :cond_14
    const/high16 p1, 0x41900000    # 18.0f

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->dp(F)F

    move-result p1

    .line 143
    :goto_3
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, p1

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_15

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->bounds:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v0, p1

    cmpl-float p1, v1, v0

    if-ltz p1, :cond_15

    move v7, v8

    :cond_15
    iput-boolean v7, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->resizing:Z

    return v8

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public setOnPokemonSelected(Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$OnPokemonSelected;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->onPokemonSelected:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$OnPokemonSelected;

    return-void
.end method
