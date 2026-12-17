.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;
.super Ljava/lang/Object;
.source "Bof2GbaStaticAtlas.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "games/breath_of_fire_ii_gba/"

.field private static final CACHE_LIMIT:I = 0x80

.field private static final CARNIVAL_TENT:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;

.field private static final TINT_CACHE_LIMIT:I = 0x40


# instance fields
.field private volatile areas:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;",
            ">;>;"
        }
    .end annotation
.end field

.field private volatile bounds:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;",
            ">;"
        }
    .end annotation
.end field

.field private final cache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private volatile catalogLoading:Z

.field private volatile catalogReady:Z

.field private volatile catalogRetryAt:J

.field private volatile closed:Z

.field private final colorPaint:Landroid/graphics/Paint;

.field private final context:Landroid/content/Context;

.field private final grayPaint:Landroid/graphics/Paint;

.field private final loader:Ljava/util/concurrent/ExecutorService;

.field private final loading:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile overviews:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;",
            ">;"
        }
    .end annotation
.end field

.field private final owner:Landroid/view/View;

.field private final previousTintCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final tintLoading:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private tintPaletteHash:I

.field private final tintedCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 36
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;

    const/16 v2, 0x10

    const/16 v3, 0xc0

    const/16 v4, 0x10e

    invoke-direct {v1, v4, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;-><init>(III)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;

    const/16 v3, 0x12b

    invoke-direct {v1, v3, v2, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;-><init>(III)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;

    const/16 v2, -0x10

    const/16 v3, -0xf0

    const/16 v4, 0x10d

    invoke-direct {v1, v4, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;-><init>(III)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->CARNIVAL_TENT:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .locals 4

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->loader:Ljava/util/concurrent/ExecutorService;

    .line 43
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$1;

    const/16 v1, 0x28

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->cache:Ljava/util/Map;

    .line 48
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->loading:Ljava/util/Set;

    .line 49
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$2;

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintedCache:Ljava/util/Map;

    .line 54
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$3;

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$3;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->previousTintCache:Ljava/util/Map;

    .line 59
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintLoading:Ljava/util/Set;

    .line 60
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintPaletteHash:I

    .line 61
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->colorPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->grayPaint:Landroid/graphics/Paint;

    .line 62
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->areas:Ljava/util/Map;

    .line 63
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->overviews:Ljava/util/Map;

    .line 64
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->bounds:Ljava/util/Map;

    .line 69
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->context:Landroid/content/Context;

    .line 70
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->owner:Landroid/view/View;

    .line 71
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->colorPaint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 72
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->grayPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 73
    new-instance p1, Landroid/graphics/ColorMatrix;

    invoke-direct {p1}, Landroid/graphics/ColorMatrix;-><init>()V

    .line 74
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 75
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->grayPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v0, p1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 76
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->requestCatalog()V

    .line 77
    return-void
.end method

.method private drawArea(Landroid/graphics/Canvas;IFFFFFZ[B)Z
    .locals 17

    .line 179
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p9

    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->catalogReady:Z

    const/4 v4, 0x0

    if-nez v3, :cond_0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->requestCatalog()V

    return v4

    .line 180
    :cond_0
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->areas:Ljava/util/Map;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 181
    if-eqz v3, :cond_11

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto/16 :goto_9

    .line 182
    :cond_1
    div-float v5, p6, p5

    sub-float v5, p3, v5

    .line 183
    div-float v6, p7, p5

    sub-float v6, p4, v6

    .line 184
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->owner:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v7

    int-to-float v7, v7

    div-float v7, v7, p5

    add-float/2addr v7, v5

    .line 185
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->owner:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v8

    int-to-float v8, v8

    div-float v8, v8, p5

    add-float/2addr v8, v6

    .line 186
    if-eqz p8, :cond_2

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->grayPaint:Landroid/graphics/Paint;

    goto :goto_0

    :cond_2
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->colorPaint:Landroid/graphics/Paint;

    .line 187
    :goto_0
    invoke-static/range {p9 .. p9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->paletteHash([B)I

    move-result v10

    .line 188
    const/high16 v11, -0x80000000

    if-eq v10, v11, :cond_4

    .line 189
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->cache:Ljava/util/Map;

    monitor-enter v11

    .line 190
    :try_start_0
    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintPaletteHash:I

    if-eq v12, v10, :cond_3

    .line 191
    iput v10, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintPaletteHash:I

    .line 192
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->previousTintCache:Ljava/util/Map;

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintedCache:Ljava/util/Map;

    invoke-interface {v12, v13}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 193
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintedCache:Ljava/util/Map;

    invoke-interface {v12}, Ljava/util/Map;->clear()V

    .line 194
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintLoading:Ljava/util/Set;

    invoke-interface {v12}, Ljava/util/Set;->clear()V

    .line 196
    :cond_3
    monitor-exit v11

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 198
    :cond_4
    :goto_1
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->overviews:Ljava/util/Map;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;

    .line 199
    if-eqz v11, :cond_a

    .line 200
    nop

    .line 201
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    move v15, v4

    :goto_2
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_6

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v4, v16

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;

    .line 202
    iget v13, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->x:I

    int-to-float v13, v13

    cmpg-float v13, v13, v7

    if-gez v13, :cond_5

    iget v13, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->y:I

    int-to-float v13, v13

    cmpg-float v13, v13, v8

    if-gez v13, :cond_5

    iget v13, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->x:I

    iget v12, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->width:I

    add-int/2addr v13, v12

    int-to-float v12, v13

    cmpl-float v12, v12, v5

    if-lez v12, :cond_5

    iget v12, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->y:I

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->height:I

    add-int/2addr v12, v4

    int-to-float v4, v12

    cmpl-float v4, v4, v6

    if-lez v4, :cond_5

    add-int/lit8 v15, v15, 0x1

    const/16 v4, 0x18

    if-le v15, v4, :cond_5

    .line 204
    goto :goto_3

    .line 205
    :cond_5
    const/4 v4, 0x0

    goto :goto_2

    .line 206
    :cond_6
    :goto_3
    const v4, 0x3eb33333    # 0.35f

    cmpg-float v4, p5, v4

    if-ltz v4, :cond_8

    const/16 v4, 0x18

    if-le v15, v4, :cond_7

    goto :goto_4

    :cond_7
    const/4 v4, 0x1

    goto :goto_5

    .line 207
    :cond_8
    :goto_4
    const/4 v3, 0x1

    invoke-direct {v1, v11, v3, v2, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tileImage(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;Z[BI)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 208
    if-nez v2, :cond_9

    const/4 v0, 0x0

    return v0

    .line 209
    :cond_9
    iget v3, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->x:I

    int-to-float v3, v3

    sub-float v3, v3, p3

    mul-float v3, v3, p5

    add-float v3, p6, v3

    .line 210
    iget v4, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->y:I

    int-to-float v4, v4

    sub-float v4, v4, p4

    mul-float v4, v4, p5

    add-float v4, p7, v4

    .line 211
    new-instance v5, Landroid/graphics/RectF;

    iget v6, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->width:I

    int-to-float v6, v6

    mul-float v6, v6, p5

    add-float/2addr v6, v3

    iget v7, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->height:I

    int-to-float v7, v7

    mul-float v7, v7, p5

    add-float/2addr v7, v4

    invoke-direct {v5, v3, v4, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v5, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 213
    const/4 v4, 0x1

    return v4

    .line 199
    :cond_a
    const/4 v4, 0x1

    .line 216
    :goto_5
    nop

    .line 217
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v11, 0x0

    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_10

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;

    .line 218
    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->x:I

    int-to-float v13, v13

    cmpg-float v13, v13, v7

    if-gez v13, :cond_b

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->y:I

    int-to-float v13, v13

    cmpg-float v13, v13, v8

    if-gez v13, :cond_b

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->x:I

    iget v14, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->width:I

    add-int/2addr v13, v14

    int-to-float v13, v13

    cmpl-float v13, v13, v5

    if-lez v13, :cond_b

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->y:I

    iget v14, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->height:I

    add-int/2addr v13, v14

    int-to-float v13, v13

    cmpl-float v13, v13, v6

    if-lez v13, :cond_b

    move v13, v4

    goto :goto_7

    :cond_b
    const/4 v13, 0x0

    .line 221
    :goto_7
    iget v14, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->x:I

    int-to-float v14, v14

    const/high16 v15, 0x43800000    # 256.0f

    add-float v16, v7, v15

    cmpl-float v14, v14, v16

    if-gez v14, :cond_f

    iget v14, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->y:I

    int-to-float v14, v14

    add-float v16, v8, v15

    cmpl-float v14, v14, v16

    if-gez v14, :cond_f

    iget v14, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->x:I

    iget v4, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->width:I

    add-int/2addr v14, v4

    int-to-float v4, v14

    sub-float v14, v5, v15

    cmpg-float v4, v4, v14

    if-lez v4, :cond_f

    iget v4, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->y:I

    iget v14, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->height:I

    add-int/2addr v4, v14

    int-to-float v4, v4

    sub-float v14, v6, v15

    cmpg-float v4, v4, v14

    if-gtz v4, :cond_c

    .line 222
    const/4 v12, 0x0

    goto :goto_8

    .line 223
    :cond_c
    invoke-direct {v1, v12, v13, v2, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tileImage(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;Z[BI)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 224
    if-nez v4, :cond_d

    const/4 v12, 0x0

    goto :goto_8

    .line 225
    :cond_d
    if-nez v13, :cond_e

    const/4 v12, 0x0

    goto :goto_8

    .line 226
    :cond_e
    nop

    .line 227
    iget v11, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->x:I

    int-to-float v11, v11

    sub-float v11, v11, p3

    mul-float v11, v11, p5

    add-float v11, p6, v11

    .line 228
    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->y:I

    int-to-float v13, v13

    sub-float v13, v13, p4

    mul-float v13, v13, p5

    add-float v13, p7, v13

    .line 229
    new-instance v14, Landroid/graphics/RectF;

    iget v15, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->width:I

    int-to-float v15, v15

    mul-float v15, v15, p5

    add-float/2addr v15, v11

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->height:I

    int-to-float v12, v12

    mul-float v12, v12, p5

    add-float/2addr v12, v13

    invoke-direct {v14, v11, v13, v15, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v12, 0x0

    invoke-virtual {v0, v4, v12, v14, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 231
    const/4 v4, 0x1

    const/4 v11, 0x1

    goto/16 :goto_6

    .line 221
    :cond_f
    const/4 v12, 0x0

    .line 217
    :goto_8
    const/4 v4, 0x1

    goto/16 :goto_6

    .line 232
    :cond_10
    return v11

    .line 181
    :cond_11
    :goto_9
    const/4 v0, 0x0

    return v0
.end method

.method private effectiveBounds(I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;
    .locals 13

    .line 340
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->linkedAreas(I)[Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;

    move-result-object v0

    .line 341
    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->bounds:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;

    return-object p1

    .line 342
    :cond_0
    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->linkedArea([Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;

    move-result-object v1

    .line 343
    nop

    .line 344
    nop

    .line 345
    array-length v2, v0

    const/high16 v3, -0x80000000

    const v4, 0x7fffffff

    const/4 v5, 0x0

    move v9, v3

    move v10, v9

    move v7, v4

    move v8, v7

    :goto_0
    if-ge v5, v2, :cond_2

    aget-object v3, v0, v5

    .line 346
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->bounds:Ljava/util/Map;

    iget v11, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;->id:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v6, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;

    .line 347
    if-nez v6, :cond_1

    goto :goto_1

    .line 348
    :cond_1
    iget v11, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;->dx:I

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;->dx:I

    sub-int/2addr v11, v12

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;->dy:I

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;->dy:I

    sub-int/2addr v3, v12

    .line 349
    iget v12, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->left:I

    add-int/2addr v12, v11

    invoke-static {v7, v12}, Ljava/lang/Math;->min(II)I

    move-result v7

    iget v12, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->top:I

    add-int/2addr v12, v3

    invoke-static {v8, v12}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 350
    iget v12, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->right:I

    add-int/2addr v12, v11

    invoke-static {v9, v12}, Ljava/lang/Math;->max(II)I

    move-result v9

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->bottom:I

    add-int/2addr v6, v3

    invoke-static {v10, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    move v10, v3

    .line 345
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 352
    :cond_2
    if-ne v7, v4, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->bounds:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;

    goto :goto_2

    :cond_3
    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;

    const/4 v11, 0x1

    move-object v6, p1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;-><init>(IIIIZ)V

    :goto_2
    return-object p1
.end method

.method private static linkedArea([Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;
    .locals 4

    .line 336
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;->id:I

    if-ne v3, p1, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 337
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Room absent from linked group"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static linkedAreas(I)[Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;
    .locals 4

    .line 332
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->CARNIVAL_TENT:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;->id:I

    if-ne v3, p0, :cond_0

    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->CARNIVAL_TENT:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;

    return-object p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 333
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static paletteHash([B)I
    .locals 4

    .line 324
    if-eqz p0, :cond_2

    array-length v0, p0

    const/16 v1, 0x100

    if-ge v0, v1, :cond_0

    goto :goto_1

    .line 325
    :cond_0
    nop

    .line 326
    const/4 v0, 0x1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    mul-int/lit8 v0, v0, 0x1f

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 327
    :cond_1
    return v0

    .line 324
    :cond_2
    :goto_1
    const/high16 p0, -0x80000000

    return p0
.end method

.method private static parseTile(Lorg/json/JSONObject;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 143
    const-string v0, "path"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 144
    const-string v1, "games/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "games/breath_of_fire_ii_gba/"

    if-nez v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    move-object v5, v0

    .line 145
    const-string v0, "paletteIndexPath"

    const-string v2, ""

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 146
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v10, v0

    goto :goto_0

    .line 147
    :cond_1
    move-object v10, v0

    :goto_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;

    const-string v1, "worldX"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string v1, "worldY"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 148
    const-string v1, "widthPx"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    const-string v1, "heightPx"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    move-object v4, v0

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;-><init>(Ljava/lang/String;IIIILjava/lang/String;)V

    .line 147
    return-object v0
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 137
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 138
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 139
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private request(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;)V
    .locals 0

    .line 259
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->path:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->requestPath(Ljava/lang/String;)V

    .line 260
    return-void
.end method

.method private requestCatalog()V
    .locals 4

    .line 80
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->closed:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->catalogReady:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->catalogLoading:Z

    if-nez v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->catalogRetryAt:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    goto :goto_0

    .line 81
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->catalogLoading:Z

    .line 82
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->loader:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 133
    return-void

    .line 80
    :cond_1
    :goto_0
    return-void
.end method

.method private requestPath(Ljava/lang/String;)V
    .locals 2

    .line 263
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->cache:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->loading:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->cache:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->closed:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 264
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->loading:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 265
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->loader:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 279
    return-void

    .line 263
    :cond_1
    :goto_0
    :try_start_1
    monitor-exit v0

    return-void

    .line 264
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private requestTint(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;[BI)V
    .locals 8

    .line 283
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->cache:Ljava/util/Map;

    monitor-enter v0

    .line 284
    :try_start_0
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->closed:Z

    if-nez v1, :cond_1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintPaletteHash:I

    if-ne v1, p5, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintLoading:Ljava/util/Set;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->path:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintedCache:Ljava/util/Map;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->path:Ljava/lang/String;

    .line 285
    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 286
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintLoading:Ljava/util/Set;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->path:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 287
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 288
    const/16 v0, 0x100

    invoke-static {p4, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v5

    .line 289
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->loader:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$$ExternalSyntheticLambda0;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p2

    move-object v4, p3

    move v6, p5

    move-object v7, p1

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;[BILcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;)V

    invoke-interface {p4, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 321
    return-void

    .line 285
    :cond_1
    :goto_0
    :try_start_1
    monitor-exit v0

    return-void

    .line 287
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private tileImage(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;Z[BI)Landroid/graphics/Bitmap;
    .locals 8

    .line 237
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->cache:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->cache:Ljava/util/Map;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->path:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 238
    if-nez v1, :cond_0

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->request(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;)V

    const/4 p1, 0x0

    return-object p1

    .line 239
    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->indexPath:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    const/high16 v0, -0x80000000

    if-eq p4, v0, :cond_5

    .line 241
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->cache:Ljava/util/Map;

    monitor-enter v0

    :try_start_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->cache:Ljava/util/Map;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->indexPath:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/graphics/Bitmap;

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 242
    if-nez v5, :cond_1

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->indexPath:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->requestPath(Ljava/lang/String;)V

    goto :goto_1

    .line 243
    :cond_1
    if-eqz p2, :cond_5

    .line 246
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->cache:Ljava/util/Map;

    monitor-enter p2

    .line 247
    :try_start_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintedCache:Ljava/util/Map;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->path:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 248
    if-eqz v0, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    .line 249
    :goto_0
    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->previousTintCache:Ljava/util/Map;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->path:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 250
    :cond_3
    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 251
    if-nez v2, :cond_4

    move-object v2, p0

    move-object v3, p1

    move-object v4, v1

    move-object v6, p3

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->requestTint(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;[BI)V

    .line 252
    :cond_4
    if-eqz v0, :cond_5

    move-object v1, v0

    goto :goto_1

    .line 250
    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1

    .line 241
    :catchall_1
    move-exception p1

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p1

    .line 255
    :cond_5
    :goto_1
    return-object v1

    .line 237
    :catchall_2
    move-exception p1

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p1
.end method


# virtual methods
.method areaCenterX(I)F
    .locals 1

    .line 385
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->effectiveBounds(I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;

    move-result-object p1

    .line 386
    if-nez p1, :cond_0

    const/high16 p1, 0x7fc00000    # Float.NaN

    goto :goto_0

    :cond_0
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->left:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->right:I

    add-int/2addr v0, p1

    int-to-float p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p1, v0

    :goto_0
    return p1
.end method

.method areaCenterY(I)F
    .locals 1

    .line 389
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->effectiveBounds(I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;

    move-result-object p1

    .line 390
    if-nez p1, :cond_0

    const/high16 p1, 0x7fc00000    # Float.NaN

    goto :goto_0

    :cond_0
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->top:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->bottom:I

    add-int/2addr v0, p1

    int-to-float p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p1, v0

    :goto_0
    return p1
.end method

.method areaFits(IFII)Z
    .locals 2

    .line 393
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->effectiveBounds(I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;

    move-result-object p1

    .line 394
    if-eqz p1, :cond_0

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->right:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->left:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float/2addr v0, p2

    int-to-float p3, p3

    const v1, 0x3f7ae148    # 0.98f

    mul-float/2addr p3, v1

    cmpg-float p3, v0, p3

    if-gtz p3, :cond_0

    iget p3, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->bottom:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->top:I

    sub-int/2addr p3, p1

    int-to-float p1, p3

    mul-float/2addr p1, p2

    int-to-float p2, p4

    mul-float/2addr p2, v1

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method clipCompactArea(Landroid/graphics/Canvas;IFFFFF)V
    .locals 3

    .line 366
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->linkedAreas(I)[Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    .line 367
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->bounds:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;

    .line 368
    if-eqz v0, :cond_2

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->precise:Z

    if-eqz v1, :cond_2

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->isCompactArea(I)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    .line 369
    :cond_1
    iget p2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->left:I

    int-to-float p2, p2

    sub-float/2addr p2, p3

    mul-float/2addr p2, p5

    add-float/2addr p2, p6

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->top:I

    int-to-float v1, v1

    sub-float/2addr v1, p4

    mul-float/2addr v1, p5

    add-float/2addr v1, p7

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->right:I

    int-to-float v2, v2

    sub-float/2addr v2, p3

    mul-float/2addr v2, p5

    add-float/2addr p6, v2

    iget p3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->bottom:I

    int-to-float p3, p3

    sub-float/2addr p3, p4

    mul-float/2addr p3, p5

    add-float/2addr p7, p3

    invoke-virtual {p1, p2, v1, p6, p7}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 373
    return-void

    .line 368
    :cond_2
    :goto_0
    return-void
.end method

.method close()V
    .locals 2

    .line 397
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->closed:Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->loader:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->cache:Ljava/util/Map;

    monitor-enter v0

    .line 398
    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->cache:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->loading:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintedCache:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->previousTintCache:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 399
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintLoading:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method contains(IFFF)Z
    .locals 1

    .line 359
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->effectiveBounds(I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;

    move-result-object p1

    .line 360
    if-eqz p1, :cond_0

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->left:I

    int-to-float v0, v0

    sub-float/2addr v0, p4

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_0

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->right:I

    int-to-float v0, v0

    add-float/2addr v0, p4

    cmpg-float p2, p2, v0

    if-gtz p2, :cond_0

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->top:I

    int-to-float p2, p2

    sub-float/2addr p2, p4

    cmpl-float p2, p3, p2

    if-ltz p2, :cond_0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->bottom:I

    int-to-float p1, p1

    add-float/2addr p1, p4

    cmpg-float p1, p3, p1

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method draw(Landroid/graphics/Canvas;IFFFFFZ[B)Z
    .locals 17

    .line 153
    move-object/from16 v10, p1

    invoke-static/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->linkedAreas(I)[Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;

    move-result-object v11

    .line 154
    if-eqz v11, :cond_4

    .line 155
    move/from16 v0, p2

    invoke-static {v11, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->linkedArea([Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;

    move-result-object v12

    .line 156
    nop

    .line 157
    array-length v13, v11

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_0
    if-ge v15, v13, :cond_3

    aget-object v0, v11, v15

    .line 158
    move-object/from16 v9, p0

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->bounds:Ljava/util/Map;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;

    .line 159
    if-nez v1, :cond_0

    goto :goto_3

    .line 160
    :cond_0
    iget v2, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;->dx:I

    int-to-float v2, v2

    add-float v2, p3, v2

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;->dx:I

    int-to-float v3, v3

    sub-float v3, v2, v3

    .line 161
    iget v2, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;->dy:I

    int-to-float v2, v2

    add-float v2, p4, v2

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;->dy:I

    int-to-float v4, v4

    sub-float v4, v2, v4

    .line 162
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v8

    .line 163
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->left:I

    int-to-float v2, v2

    sub-float/2addr v2, v3

    mul-float v2, v2, p5

    add-float v2, p6, v2

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->top:I

    int-to-float v5, v5

    sub-float/2addr v5, v4

    mul-float v5, v5, p5

    add-float v5, p7, v5

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->right:I

    int-to-float v6, v6

    sub-float/2addr v6, v3

    mul-float v6, v6, p5

    add-float v6, p6, v6

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->bottom:I

    int-to-float v1, v1

    sub-float/2addr v1, v4

    mul-float v1, v1, p5

    add-float v1, p7, v1

    invoke-virtual {v10, v2, v5, v6, v1}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 167
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$LinkedArea;->id:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move v14, v8

    move/from16 v8, p8

    move-object/from16 v9, p9

    invoke-direct/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->drawArea(Landroid/graphics/Canvas;IFFFFFZ[B)Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz v16, :cond_1

    goto :goto_1

    :cond_1
    const/16 v16, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v0, 0x1

    move/from16 v16, v0

    .line 169
    :goto_2
    invoke-virtual {v10, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 157
    :goto_3
    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    .line 171
    :cond_3
    return v16

    .line 173
    :cond_4
    move/from16 v0, p2

    invoke-direct/range {p0 .. p9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->drawArea(Landroid/graphics/Canvas;IFFFFFZ[B)Z

    move-result v0

    return v0
.end method

.method fitZoom(IIIF)F
    .locals 3

    .line 378
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->effectiveBounds(I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;

    move-result-object p1

    .line 379
    const v0, 0x3ca3d70a    # 0.02f

    if-eqz p1, :cond_1

    const/4 v1, 0x0

    cmpg-float v1, p4, v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 380
    :cond_0
    int-to-float p2, p2

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->right:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->left:I

    sub-int/2addr v1, v2

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p2, v1

    int-to-float p3, p3

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->bottom:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->top:I

    sub-int/2addr v1, p1

    .line 381
    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p3, p1

    .line 380
    invoke-static {p2, p3}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const p2, 0x3f733333    # 0.95f

    mul-float/2addr p1, p2

    .line 382
    const/high16 p2, 0x41400000    # 12.0f

    div-float/2addr p1, p4

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1

    .line 379
    :cond_1
    :goto_0
    return v0
.end method

.method hasArea(I)Z
    .locals 1

    .line 330
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->catalogReady:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->areas:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method isCompactArea(I)Z
    .locals 2

    .line 355
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->effectiveBounds(I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;

    move-result-object p1

    .line 356
    if-eqz p1, :cond_0

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->right:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->left:I

    sub-int/2addr v0, v1

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->bottom:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->top:I

    sub-int/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 v0, 0x300

    if-gt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method synthetic lambda$requestCatalog$0$com-chimeragaming-pixelnavigator-games-breathoffireiigba-Bof2GbaStaticAtlas()V
    .locals 27

    .line 83
    move-object/from16 v1, p0

    :try_start_0
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v3, "games/breath_of_fire_ii_gba/maps/catalog.json"

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 84
    :try_start_1
    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->readAll(Ljava/io/InputStream;)[B

    move-result-object v0

    .line 85
    new-instance v4, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v0, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 86
    const-string v0, "areas"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 87
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 88
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 89
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 90
    const/4 v7, 0x0

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_7

    .line 91
    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 92
    const-string v9, "mapTiles"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 93
    if-eqz v9, :cond_6

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-nez v10, :cond_0

    move-object/from16 v19, v0

    move-object/from16 v26, v3

    goto/16 :goto_3

    .line 94
    :cond_0
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 95
    const/4 v11, 0x0

    :goto_1
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-ge v11, v12, :cond_1

    .line 96
    :try_start_2
    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->parseTile(Lorg/json/JSONObject;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;

    move-result-object v12

    invoke-interface {v10, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 95
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 83
    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object/from16 v26, v3

    goto/16 :goto_5

    .line 97
    :cond_1
    :try_start_3
    const-string v9, "id"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    .line 98
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v12

    invoke-interface {v4, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    const-string v11, "overview"

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 100
    if-eqz v11, :cond_2

    :try_start_4
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->parseTile(Lorg/json/JSONObject;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;

    move-result-object v11

    invoke-interface {v5, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 101
    :cond_2
    nop

    .line 102
    nop

    .line 103
    :try_start_5
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const/high16 v11, -0x80000000

    const v12, 0x7fffffff

    move v14, v12

    move v15, v14

    move v12, v11

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v13
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-eqz v13, :cond_3

    :try_start_6
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;

    .line 104
    iget v2, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->x:I

    invoke-static {v14, v2}, Ljava/lang/Math;->min(II)I

    move-result v14

    iget v2, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->y:I

    invoke-static {v15, v2}, Ljava/lang/Math;->min(II)I

    move-result v15

    .line 105
    iget v2, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->x:I

    move-object/from16 v19, v0

    iget v0, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->width:I

    add-int/2addr v2, v0

    invoke-static {v11, v2}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 106
    iget v0, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->y:I

    iget v2, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->height:I

    add-int/2addr v0, v2

    invoke-static {v12, v0}, Ljava/lang/Math;->max(II)I

    move-result v12
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 107
    move-object/from16 v0, v19

    goto :goto_2

    .line 108
    :cond_3
    move-object/from16 v19, v0

    :try_start_7
    const-string v0, "contentBounds"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 109
    if-eqz v0, :cond_4

    .line 110
    const-string v2, "worldX"

    invoke-virtual {v0, v2, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    .line 111
    const-string v8, "worldY"

    invoke-virtual {v0, v8, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 112
    const-string v10, "widthPx"

    sub-int v13, v11, v14

    invoke-virtual {v0, v10, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    add-int/2addr v10, v2

    .line 113
    const-string v13, "heightPx"
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    move-object/from16 v26, v3

    sub-int v3, v12, v15

    :try_start_8
    invoke-virtual {v0, v13, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    add-int/2addr v0, v8

    .line 114
    if-lt v2, v14, :cond_5

    if-lt v8, v15, :cond_5

    if-gt v10, v11, :cond_5

    if-gt v0, v12, :cond_5

    if-le v10, v2, :cond_5

    if-le v0, v8, :cond_5

    .line 116
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;

    const/16 v25, 0x1

    move-object/from16 v20, v9

    move/from16 v21, v2

    move/from16 v22, v8

    move/from16 v23, v10

    move/from16 v24, v0

    invoke-direct/range {v20 .. v25}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;-><init>(IIIIZ)V

    invoke-interface {v6, v3, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    goto :goto_3

    .line 109
    :cond_4
    move-object/from16 v26, v3

    .line 120
    :cond_5
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;

    const/16 v18, 0x0

    move-object v13, v2

    move/from16 v16, v11

    move/from16 v17, v12

    invoke-direct/range {v13 .. v18}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;-><init>(IIIIZ)V

    invoke-interface {v6, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 93
    :cond_6
    move-object/from16 v19, v0

    move-object/from16 v26, v3

    .line 90
    :goto_3
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, v19

    move-object/from16 v3, v26

    goto/16 :goto_0

    .line 122
    :cond_7
    move-object/from16 v26, v3

    invoke-static {v4}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->areas:Ljava/util/Map;

    .line 123
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->overviews:Ljava/util/Map;

    .line 124
    invoke-static {v6}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->bounds:Ljava/util/Map;

    .line 125
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->catalogReady:Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 126
    if-eqz v26, :cond_9

    :try_start_9
    invoke-virtual/range {v26 .. v26}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_7

    .line 83
    :catchall_1
    move-exception v0

    goto :goto_4

    :catchall_2
    move-exception v0

    move-object/from16 v26, v3

    :goto_4
    move-object v2, v0

    :goto_5
    if-eqz v26, :cond_8

    :try_start_a
    invoke-virtual/range {v26 .. v26}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception v0

    move-object v3, v0

    :try_start_b
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_6
    throw v2
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 129
    :catchall_4
    move-exception v0

    goto :goto_8

    .line 126
    :catch_0
    move-exception v0

    .line 127
    :try_start_c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0xbb8

    add-long/2addr v2, v4

    iput-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->catalogRetryAt:J
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 129
    :cond_9
    :goto_7
    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->catalogLoading:Z

    .line 130
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->owner:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->postInvalidateOnAnimation()V

    .line 131
    nop

    .line 132
    return-void

    .line 129
    :goto_8
    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->catalogLoading:Z

    .line 130
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->owner:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->postInvalidateOnAnimation()V

    .line 131
    throw v0
.end method

.method synthetic lambda$requestPath$1$com-chimeragaming-pixelnavigator-games-breathoffireiigba-Bof2GbaStaticAtlas(Ljava/lang/String;)V
    .locals 4

    .line 266
    nop

    .line 267
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 268
    :try_start_1
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 269
    const/4 v3, 0x0

    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 270
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v3, v2, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 271
    invoke-static {v1, v0, v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 272
    if-eqz v1, :cond_1

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .line 267
    :catchall_0
    move-exception v2

    if-eqz v1, :cond_0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 272
    :catch_0
    move-exception v1

    .line 273
    :cond_1
    :goto_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->cache:Ljava/util/Map;

    monitor-enter v1

    .line 274
    :try_start_5
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->loading:Ljava/util/Set;

    invoke-interface {v2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 275
    if-eqz v0, :cond_2

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->closed:Z

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->cache:Ljava/util/Map;

    invoke-interface {v2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    :cond_2
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 277
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->closed:Z

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->owner:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->postInvalidateOnAnimation()V

    .line 278
    :cond_3
    return-void

    .line 276
    :catchall_2
    move-exception p1

    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw p1
.end method

.method synthetic lambda$requestTint$2$com-chimeragaming-pixelnavigator-games-breathoffireiigba-Bof2GbaStaticAtlas(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;[BILcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;)V
    .locals 16

    .line 290
    move-object/from16 v1, p0

    move-object/from16 v2, p5

    .line 292
    const/4 v3, 0x0

    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    .line 293
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    if-ne v4, v0, :cond_3

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    if-ne v4, v12, :cond_3

    .line 294
    mul-int v13, v0, v12

    new-array v14, v13, [I

    new-array v15, v13, [I

    .line 295
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    move-object/from16 v4, p1

    move-object v5, v14

    move v7, v0

    move v10, v0

    move v11, v12

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 296
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    move-object/from16 v4, p2

    move-object v5, v15

    move v7, v0

    move v10, v0

    move v11, v12

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 297
    const/16 v4, 0x80

    new-array v5, v4, [I

    .line 298
    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, v4, :cond_0

    .line 299
    mul-int/lit8 v8, v7, 0x2

    aget-byte v9, p3, v8

    and-int/lit16 v9, v9, 0xff

    add-int/lit8 v8, v8, 0x1

    aget-byte v8, p3, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/lit8 v8, v8, 0x8

    or-int/2addr v8, v9

    .line 300
    and-int/lit8 v9, v8, 0x1f

    mul-int/lit16 v9, v9, 0xff

    div-int/lit8 v9, v9, 0x1f

    shl-int/lit8 v9, v9, 0x10

    const/high16 v10, -0x1000000

    or-int/2addr v9, v10

    shr-int/lit8 v10, v8, 0x5

    and-int/lit8 v10, v10, 0x1f

    mul-int/lit16 v10, v10, 0xff

    div-int/lit8 v10, v10, 0x1f

    shl-int/lit8 v10, v10, 0x8

    or-int/2addr v9, v10

    shr-int/lit8 v8, v8, 0xa

    and-int/lit8 v8, v8, 0x1f

    mul-int/lit16 v8, v8, 0xff

    div-int/lit8 v8, v8, 0x1f

    or-int/2addr v8, v9

    aput v8, v5, v7

    .line 298
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 303
    :cond_0
    nop

    :goto_1
    if-ge v6, v13, :cond_2

    .line 304
    aget v7, v15, v6

    and-int/lit16 v7, v7, 0xff

    .line 305
    if-lez v7, :cond_1

    if-ge v7, v4, :cond_1

    aget v7, v5, v7

    aput v7, v14, v6

    .line 303
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 307
    :cond_2
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v14, v0, v12, v4}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 309
    :catch_0
    move-exception v0

    :cond_3
    :goto_2
    nop

    .line 310
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->cache:Ljava/util/Map;

    monitor-enter v4

    .line 311
    :try_start_1
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintPaletteHash:I

    move/from16 v5, p4

    if-ne v0, v5, :cond_4

    .line 312
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintLoading:Ljava/util/Set;

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->path:Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 313
    if-eqz v3, :cond_4

    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->closed:Z

    if-nez v0, :cond_4

    .line 314
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->tintedCache:Ljava/util/Map;

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->path:Ljava/lang/String;

    invoke-interface {v0, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->previousTintCache:Ljava/util/Map;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->path:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 318
    :cond_4
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 319
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->closed:Z

    if-nez v0, :cond_5

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->owner:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->postInvalidateOnAnimation()V

    .line 320
    :cond_5
    return-void

    .line 318
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method minimumZoom(IIIF)F
    .locals 1

    .line 375
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->fitZoom(IIIF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    return p1
.end method
