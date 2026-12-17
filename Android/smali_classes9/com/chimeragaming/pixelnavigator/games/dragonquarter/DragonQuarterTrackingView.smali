.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;
.super Landroid/view/View;
.source "DragonQuarterTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "games/breath_of_fire_dragon_quarter/"

.field private static final GAME:Ljava/lang/String; = "breath_of_fire_dragon_quarter"


# instance fields
.field private volatile actorOverheads:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private volatile actorRenderings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private volatile cameraYawIndex:I

.field private volatile detected:Z

.field private embedded:Z

.field private final imageCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private volatile lastConfirmedAt:J

.field private volatile liveMap:I

.field private volatile liveShared:Z

.field private volatile liveState:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;

.field private volatile maps:Lorg/json/JSONArray;

.field private final paint:Landroid/graphics/Paint;

.field private volatile playerElevation:F

.field private volatile playerX:F

.field private volatile playerY:F

.field private final probeCounts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final probes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private volatile renders:Lorg/json/JSONObject;

.field private volatile sceneActors:[Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;

.field private volatile session:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;

.field private volatile shownKey:Ljava/lang/String;

.field private volatile shownMap:Landroid/graphics/Bitmap;

.field private final signatureCounts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final signatures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private volatile status:Ljava/lang/String;

.field private volatile topdowns:Lorg/json/JSONObject;

.field private final unavailableImages:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 64
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 35
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    .line 36
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->signatures:Ljava/util/Map;

    .line 37
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->signatureCounts:Ljava/util/Map;

    .line 38
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->probes:Ljava/util/Map;

    .line 39
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->probeCounts:Ljava/util/Map;

    .line 44
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->actorRenderings:Ljava/util/Map;

    .line 45
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->actorOverheads:Ljava/util/Map;

    .line 46
    const/4 p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveMap:I

    .line 49
    const/high16 v1, 0x7fc00000    # Float.NaN

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->playerX:F

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->playerY:F

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->playerElevation:F

    .line 50
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->cameraYawIndex:I

    .line 51
    const/4 p1, 0x0

    new-array p1, p1, [Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->sceneActors:[Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;

    .line 54
    const-string p1, "Waiting for Dragon Quarter"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->status:Ljava/lang/String;

    .line 56
    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->shownKey:Ljava/lang/String;

    .line 57
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    invoke-static {p1}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->unavailableImages:Ljava/util/Set;

    .line 58
    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$1;

    const/16 v1, 0x8

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-direct {p1, p0, v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;IFZ)V

    invoke-static {p1}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->imageCache:Ljava/util/Map;

    .line 64
    const/4 p1, 0x7

    const/16 v0, 0x11

    const/4 v1, 0x2

    invoke-static {v1, p1, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->setBackgroundColor(I)V

    return-void
.end method

.method private asset(Ljava/lang/String;)[B
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 68
    const-string v0, "games/breath_of_fire_dragon_quarter/"

    :try_start_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 75
    goto :goto_0

    .line 68
    :catch_0
    move-exception v1

    .line 69
    const-string v1, "com.chimeragaming.pixelnavigator.assets.GameAssetPackRegistry"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 70
    const-class v2, Landroid/content/Context;

    const-class v3, Ljava/lang/String;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "find"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const-string v3, "INSTANCE"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "breath_of_fire_dragon_quarter"

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 71
    const-string v2, "com.chimeragaming.pixelnavigator.assets.GameAssetPack"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 72
    const-string v5, "com.chimeragaming.pixelnavigator.assets.GameAssetPackStore"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 73
    const-class v6, Landroid/content/Context;

    const-class v7, Ljava/lang/String;

    const-class v8, Ljava/lang/String;

    filled-new-array {v6, v2, v7, v8}, [Ljava/lang/Class;

    move-result-object v2

    const-string v6, "open"

    invoke-virtual {v5, v6, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 74
    invoke-virtual {v5, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v4, v1, p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/InputStream;

    .line 76
    :goto_0
    :try_start_1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 77
    const/16 v1, 0x2000

    :try_start_2
    new-array v1, v1, [B

    :goto_1
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 78
    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 77
    :cond_1
    return-object v1

    .line 76
    :catchall_0
    move-exception v1

    :try_start_4
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p1, :cond_2

    :try_start_6
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_3
    throw v0
.end method

.method private centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .locals 1

    .line 258
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p6, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p6, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p6, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 259
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p5, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p5

    const/high16 p6, 0x40000000    # 2.0f

    div-float/2addr p5, p6

    sub-float/2addr p3, p5

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 260
    return-void
.end method

.method private connectionUnavailable(Ljava/lang/String;)V
    .locals 4

    .line 220
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->lastConfirmedAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->lastConfirmedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    return-void

    .line 221
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->detected:Z

    const/4 v1, -0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveMap:I

    const/high16 v2, 0x7fc00000    # Float.NaN

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->playerX:F

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->playerY:F

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->playerElevation:F

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->cameraYawIndex:I

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->sceneActors:[Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveState:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->status:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->postInvalidate()V

    .line 222
    return-void
.end method

.method private drawActor(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;FFFZZ)V
    .locals 16

    .line 396
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v1, p2

    move/from16 v8, p3

    move/from16 v9, p4

    const/4 v2, 0x0

    if-eqz p6, :cond_0

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->actorRenderings:Ljava/util/Map;

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;->pointer:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    goto :goto_0

    .line 397
    :cond_0
    if-eqz p7, :cond_1

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->actorOverheads:Ljava/util/Map;

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;->pointer:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_1
    move-object v3, v2

    .line 398
    :goto_0
    const/16 v5, 0xe0

    const/16 v6, 0x64

    const/4 v11, 0x1

    const/4 v12, 0x7

    const/4 v13, 0x2

    const/16 v14, 0x11

    if-eqz v3, :cond_4

    .line 399
    if-eqz p6, :cond_2

    const/high16 v1, 0x42880000    # 68.0f

    goto :goto_1

    :cond_2
    const/high16 v1, 0x42340000    # 45.0f

    :goto_1
    mul-float v1, v1, p5

    .line 400
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    int-to-float v15, v15

    mul-float/2addr v15, v1

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    int-to-float v10, v10

    div-float/2addr v15, v10

    .line 401
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, -0x1

    invoke-virtual {v10, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 402
    const/high16 v4, 0x40000000    # 2.0f

    if-eqz p6, :cond_3

    new-instance v10, Landroid/graphics/RectF;

    div-float/2addr v15, v4

    sub-float v4, v8, v15

    sub-float v1, v9, v1

    add-float v11, v8, v15

    invoke-direct {v10, v4, v1, v11, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_2

    .line 403
    :cond_3
    new-instance v10, Landroid/graphics/RectF;

    div-float/2addr v15, v4

    sub-float v11, v8, v15

    div-float/2addr v1, v4

    sub-float v4, v9, v1

    add-float/2addr v15, v8

    add-float/2addr v1, v9

    invoke-direct {v10, v11, v4, v15, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 404
    :goto_2
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v2, v10, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 405
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-static {v13, v12, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40c00000    # 6.0f

    mul-float v1, v1, p5

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v9, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 406
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xf1

    invoke-static {v6, v5, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40800000    # 4.0f

    mul-float v1, v1, p5

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v9, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 407
    return-void

    .line 409
    :cond_4
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 410
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-static {v13, v12, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 411
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;->type:I

    const/high16 v3, 0x40e00000    # 7.0f

    if-eq v2, v11, :cond_6

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;->type:I

    if-ne v1, v14, :cond_5

    goto :goto_3

    .line 416
    :cond_5
    mul-float v1, p5, v3

    sub-float v2, v8, v1

    sub-float v3, v9, v1

    add-float v4, v8, v1

    add-float v5, v9, v1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 417
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xb8

    const/16 v3, 0x96

    const/16 v4, 0xc0

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 418
    const/high16 v1, 0x40800000    # 4.0f

    mul-float v1, v1, p5

    sub-float v2, v8, v1

    sub-float v3, v9, v1

    add-float v4, v8, v1

    add-float/2addr v1, v9

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    move/from16 p2, v2

    move/from16 p3, v3

    move/from16 p4, v4

    move/from16 p5, v1

    move-object/from16 p6, v5

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_4

    .line 412
    :cond_6
    :goto_3
    const/high16 v1, 0x41200000    # 10.0f

    mul-float v1, v1, p5

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v9, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 413
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xf1

    invoke-static {v6, v5, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 414
    mul-float v1, p5, v3

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v9, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 420
    :goto_4
    return-void
.end method

.method private drawBattle(Landroid/graphics/Canvas;FFLcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;)V
    .locals 32

    .line 238
    move-object/from16 v7, p0

    move-object/from16 v8, p4

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    const/4 v0, 0x2

    if-gt v9, v0, :cond_0

    move v10, v9

    goto :goto_1

    :cond_0
    const/4 v0, 0x6

    if-gt v9, v0, :cond_1

    const/4 v0, 0x3

    goto :goto_0

    :cond_1
    const/4 v0, 0x4

    :goto_0
    move v10, v0

    :goto_1
    add-int v0, v9, v10

    add-int/lit8 v0, v0, -0x1

    div-int/2addr v0, v10

    .line 239
    const/high16 v1, 0x449b0000    # 1240.0f

    div-float v1, p2, v1

    const/high16 v2, 0x44870000    # 1080.0f

    div-float v2, p3, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v11

    const/high16 v1, 0x42400000    # 48.0f

    mul-float/2addr v1, v11

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float v12, v11, v2

    .line 240
    const/high16 v13, 0x40000000    # 2.0f

    mul-float/2addr v1, v13

    sub-float v2, p2, v1

    add-int/lit8 v3, v10, -0x1

    int-to-float v3, v3

    mul-float/2addr v3, v12

    sub-float/2addr v2, v3

    int-to-float v3, v10

    div-float v14, v2, v3

    const/high16 v2, 0x43a50000    # 330.0f

    mul-float v15, v11, v2

    sub-float v1, p3, v1

    add-int/lit8 v2, v0, -0x1

    int-to-float v2, v2

    mul-float/2addr v2, v12

    sub-float/2addr v1, v2

    int-to-float v0, v0

    div-float/2addr v1, v0

    invoke-static {v15, v1}, Ljava/lang/Math;->min(FF)F

    move-result v16

    .line 241
    mul-float v0, v0, v16

    add-float/2addr v0, v2

    sub-float v0, p3, v0

    div-float v17, v0, v13

    .line 242
    const/4 v0, 0x0

    move v6, v0

    :goto_2
    if-ge v6, v9, :cond_3

    .line 243
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;

    div-int v0, v6, v10

    rem-int v1, v6, v10

    .line 244
    mul-int v2, v0, v10

    sub-int v2, v9, v2

    invoke-static {v10, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v3, v2

    mul-float/2addr v3, v14

    add-int/lit8 v2, v2, -0x1

    int-to-float v2, v2

    mul-float/2addr v2, v12

    add-float/2addr v3, v2

    .line 245
    sub-float v2, p2, v3

    div-float/2addr v2, v13

    int-to-float v1, v1

    add-float v3, v14, v12

    mul-float/2addr v1, v3

    add-float/2addr v2, v1

    int-to-float v0, v0

    add-float v1, v16, v12

    mul-float/2addr v0, v1

    add-float v0, v17, v0

    .line 246
    div-float v1, v14, v13

    add-float v18, v2, v1

    div-float v1, v16, v13

    add-float v19, v0, v1

    const/high16 v0, 0x42180000    # 38.0f

    mul-float v4, v11, v0

    const v0, 0x3e3851ec    # 0.18f

    mul-float v0, v0, v16

    invoke-static {v4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 247
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    move/from16 v20, v0

    .line 248
    :goto_3
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v1, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v1, v11

    sub-float v2, v14, v1

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2

    cmpl-float v0, v20, v1

    if-lez v0, :cond_2

    sub-float v0, v20, v11

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    move/from16 v20, v0

    goto :goto_3

    .line 249
    :cond_2
    iget-object v2, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->name:Ljava/lang/String;

    const/high16 v0, 0x42380000    # 46.0f

    mul-float/2addr v0, v11

    sub-float v21, v19, v0

    const/16 v22, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v18

    move/from16 v23, v4

    move/from16 v4, v21

    move-object v13, v5

    move/from16 v5, v20

    move/from16 v20, v6

    move/from16 v6, v22

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 250
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Level "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v0, 0x41000000    # 8.0f

    mul-float v22, v11, v0

    sub-float v4, v19, v22

    const/16 v0, 0xba

    const/16 v1, 0xc7

    const/16 v3, 0xaa

    invoke-static {v3, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v18

    move v5, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 251
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-float v4, v19, v23

    const/high16 v0, 0x41f00000    # 30.0f

    mul-float v5, v11, v0

    const/16 v6, 0x64

    const/16 v3, 0xe0

    const/16 v1, 0xf1

    invoke-static {v6, v3, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v23

    move-object/from16 v0, p0

    move v8, v1

    move-object/from16 v1, p1

    move/from16 v24, v9

    move v9, v3

    move/from16 v3, v18

    move/from16 v25, v10

    move v10, v6

    move/from16 v6, v23

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->centered(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 252
    const/high16 v0, 0x42000000    # 32.0f

    mul-float/2addr v0, v11

    sub-float v0, v14, v0

    invoke-static {v0, v15}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x42700000    # 60.0f

    mul-float/2addr v1, v11

    add-float v1, v19, v1

    .line 253
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0x2f

    const/16 v4, 0x3e

    const/16 v5, 0x20

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x40000000    # 2.0f

    div-float v3, v0, v2

    sub-float v4, v18, v3

    add-float v29, v18, v3

    add-float v3, v1, v22

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v26, p1

    move/from16 v27, v4

    move/from16 v28, v1

    move/from16 v30, v3

    move-object/from16 v31, v5

    invoke-virtual/range {v26 .. v31}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 254
    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-static {v10, v9, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget v5, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->hp:I

    int-to-float v5, v5

    mul-float/2addr v0, v5

    iget v5, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->maxHp:I

    int-to-float v5, v5

    div-float/2addr v0, v5

    add-float v29, v4, v0

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v31, v0

    invoke-virtual/range {v26 .. v31}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 242
    add-int/lit8 v6, v20, 0x1

    move-object/from16 v8, p4

    move v13, v2

    move/from16 v9, v24

    move/from16 v10, v25

    goto/16 :goto_2

    .line 256
    :cond_3
    return-void
.end method

.method private drawMap(Landroid/graphics/Canvas;FFF)V
    .locals 34

    .line 263
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p4

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->maps:Lorg/json/JSONArray;

    .line 264
    if-nez v0, :cond_0

    const/4 v11, 0x0

    goto :goto_0

    :cond_0
    iget v1, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveMap:I

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    move-object v11, v1

    .line 265
    :goto_0
    const/high16 v1, 0x41e00000    # 28.0f

    mul-float v12, v10, v1

    const/high16 v1, 0x41f00000    # 30.0f

    mul-float/2addr v1, v10

    sub-float v13, p3, v1

    .line 266
    if-nez v11, :cond_2

    if-nez v0, :cond_1

    const-string v0, "Loading room map"

    goto :goto_1

    :cond_1
    const-string v0, "Waiting for a playable room"

    :goto_1
    move-object v2, v0

    const/high16 v0, 0x420c0000    # 35.0f

    mul-float/2addr v0, v10

    add-float v4, v12, v0

    const/high16 v0, 0x41b80000    # 23.0f

    mul-float v5, v10, v0

    const/4 v6, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    return-void

    .line 267
    :cond_2
    const-string v0, "key"

    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 268
    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v14, 0x0

    if-eqz v1, :cond_3

    const/16 v1, 0x2d

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    invoke-virtual {v0, v14, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_3
    move-object v1, v0

    .line 269
    :goto_2
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->renders:Lorg/json/JSONObject;

    if-nez v2, :cond_4

    const/4 v2, 0x0

    goto :goto_3

    :cond_4
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->renders:Lorg/json/JSONObject;

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 270
    :goto_3
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->topdowns:Lorg/json/JSONObject;

    if-nez v3, :cond_5

    const/4 v15, 0x0

    goto :goto_4

    :cond_5
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->topdowns:Lorg/json/JSONObject;

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    move-object v15, v3

    .line 271
    :goto_4
    const-string v3, "usable"

    const/4 v6, 0x1

    if-eqz v2, :cond_6

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_6

    move/from16 v16, v6

    goto :goto_5

    :cond_6
    move/from16 v16, v14

    .line 272
    :goto_5
    if-eqz v15, :cond_7

    invoke-virtual {v15, v3, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_7

    move/from16 v17, v6

    goto :goto_6

    :cond_7
    move/from16 v17, v14

    .line 273
    :goto_6
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterMapStyle;->style(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 274
    const-string v4, "rendering"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_8

    if-eqz v16, :cond_8

    move/from16 v18, v6

    goto :goto_7

    :cond_8
    move/from16 v18, v14

    .line 275
    :goto_7
    const-string v7, "topdown"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_9

    if-eqz v17, :cond_9

    move/from16 v20, v6

    goto :goto_8

    :cond_9
    move/from16 v20, v14

    .line 276
    :goto_8
    if-eqz v18, :cond_b

    iget v6, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->cameraYawIndex:I

    if-ltz v6, :cond_b

    .line 277
    const-string v6, "views"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 278
    if-nez v6, :cond_a

    const/4 v6, 0x0

    goto :goto_9

    :cond_a
    iget v14, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->cameraYawIndex:I

    invoke-virtual {v6, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 279
    :goto_9
    if-eqz v6, :cond_b

    const/4 v14, 0x0

    invoke-virtual {v6, v3, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_b

    move-object v2, v6

    .line 281
    :cond_b
    const-string v3, "image"

    const-string v6, "rendering/"

    if-eqz v18, :cond_d

    iget-object v14, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->unavailableImages:Ljava/util/Set;

    move-object/from16 v22, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v23, v5

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v14, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 282
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->renders:Lorg/json/JSONObject;

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 283
    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->unavailableImages:Ljava/util/Set;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    move-object v5, v2

    if-eqz v4, :cond_c

    const/4 v14, 0x0

    goto :goto_a

    :cond_c
    move/from16 v14, v18

    goto :goto_a

    .line 281
    :cond_d
    move-object/from16 v22, v4

    move-object/from16 v23, v5

    .line 285
    :cond_e
    move-object v5, v2

    move/from16 v14, v18

    :goto_a
    const-string v2, "topdown/"

    if-eqz v20, :cond_f

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->unavailableImages:Ljava/util/Set;

    move-object/from16 v18, v15

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-interface {v4, v15}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10

    const/16 v25, 0x0

    goto :goto_b

    :cond_f
    move-object/from16 v18, v15

    .line 286
    :cond_10
    move/from16 v25, v20

    :goto_b
    if-eqz v14, :cond_11

    const-string v4, "mirrored"

    const/4 v15, 0x0

    invoke-virtual {v5, v4, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_11

    const/4 v15, 0x1

    goto :goto_c

    :cond_11
    const/4 v15, 0x0

    .line 287
    :goto_c
    if-eqz v14, :cond_12

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v5, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_e

    .line 288
    :cond_12
    new-instance v1, Ljava/lang/StringBuilder;

    if-eqz v25, :cond_13

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_d

    :cond_13
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "collision/"

    :goto_d
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 289
    :goto_e
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->shownKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_14

    .line 290
    iput-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->shownKey:Ljava/lang/String;

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->imageCache:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    iput-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->shownMap:Landroid/graphics/Bitmap;

    .line 291
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;

    .line 292
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->shownMap:Landroid/graphics/Bitmap;

    if-nez v3, :cond_14

    if-eqz v2, :cond_14

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v3, v8, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 303
    :cond_14
    iget-boolean v1, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveShared:Z

    if-eqz v1, :cond_15

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SHARED LAYOUT  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_15
    move-object v2, v0

    const/high16 v0, 0x41c80000    # 25.0f

    mul-float v6, v10, v0

    add-float v4, v12, v6

    const/16 v20, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v12

    move-object/from16 v24, v11

    move-object/from16 v11, v22

    move-object/from16 v26, v5

    move-object/from16 v9, v23

    move v5, v6

    const/16 v27, 0x1

    move/from16 v6, v20

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 304
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/high16 v11, 0x41880000    # 17.0f

    const/high16 v20, 0x42400000    # 48.0f

    const/16 v6, 0xc7

    const/16 v5, 0xba

    const/16 v4, 0xaa

    if-eqz v0, :cond_16

    if-nez v16, :cond_16

    .line 305
    mul-float v0, v10, v20

    add-float v16, v12, v0

    mul-float v21, v10, v11

    invoke-static {v4, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v22

    const-string v2, "3D view unavailable for this room"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v12

    move/from16 v4, v16

    move/from16 v5, v21

    move/from16 v6, v22

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 306
    :cond_16
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    if-nez v17, :cond_17

    .line 307
    mul-float v0, v10, v20

    add-float v4, v12, v0

    mul-float v5, v10, v11

    const/16 v7, 0xaa

    const/16 v9, 0xc7

    const/16 v11, 0xba

    invoke-static {v7, v11, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    const-string v2, "Top down view unavailable for this room"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_f

    .line 306
    :cond_17
    const/16 v7, 0xaa

    const/16 v9, 0xc7

    const/16 v11, 0xba

    .line 308
    :goto_f
    iget-object v6, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->shownMap:Landroid/graphics/Bitmap;

    .line 309
    nop

    .line 310
    if-eqz v6, :cond_22

    .line 311
    const/high16 v28, 0x40000000    # 2.0f

    mul-float v0, v12, v28

    sub-float v0, p2, v0

    sub-float/2addr v13, v12

    const/high16 v1, 0x42180000    # 38.0f

    mul-float/2addr v1, v10

    sub-float/2addr v13, v1

    .line 312
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v13, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v29

    .line 313
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v29

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v29

    .line 314
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    if-nez v14, :cond_19

    if-eqz v25, :cond_18

    goto :goto_10

    :cond_18
    const/4 v3, 0x0

    goto :goto_11

    :cond_19
    :goto_10
    move/from16 v3, v27

    :goto_11
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 315
    new-instance v5, Landroid/graphics/RectF;

    sub-float v2, p2, v0

    div-float v2, v2, v28

    const/high16 v3, 0x42040000    # 33.0f

    mul-float/2addr v3, v10

    add-float/2addr v3, v12

    sub-float v4, v13, v1

    div-float v4, v4, v28

    add-float/2addr v4, v3

    add-float v0, p2, v0

    div-float v0, v0, v28

    add-float/2addr v13, v1

    div-float v13, v13, v28

    add-float/2addr v3, v13

    invoke-direct {v5, v2, v4, v0, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 316
    if-eqz v15, :cond_1a

    .line 317
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    move-object/from16 v13, p1

    invoke-virtual {v13, v2, v3, v0, v1}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 318
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v13, v6, v1, v5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_12

    .line 319
    :cond_1a
    move-object/from16 v13, p1

    const/4 v1, 0x0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v13, v6, v1, v5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 320
    :goto_12
    const-string v0, "bounds"

    move-object/from16 v1, v24

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v30

    .line 321
    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->sceneActors:[Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;

    array-length v3, v4

    const/4 v2, 0x0

    :goto_13
    if-ge v2, v3, :cond_20

    aget-object v1, v4, v2

    .line 322
    iget v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;->x:F

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;->elevation:F

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;->y:F

    move-object/from16 v31, v18

    move/from16 v16, v0

    move/from16 v17, v7

    move/from16 v18, v14

    move/from16 v19, v25

    move-object/from16 v20, v26

    move-object/from16 v21, v31

    move-object/from16 v22, v30

    move-object/from16 v23, v5

    move/from16 v24, v29

    invoke-static/range {v15 .. v24}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->project(FFFZZLorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONArray;Landroid/graphics/RectF;F)[F

    move-result-object v0

    .line 323
    if-eqz v0, :cond_1f

    const/4 v7, 0x0

    aget v15, v0, v7

    aget v7, v0, v27

    invoke-virtual {v5, v15, v7}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v7

    if-nez v7, :cond_1b

    move v9, v2

    move/from16 v16, v3

    move-object v15, v4

    move-object/from16 p2, v5

    move-object/from16 v33, v6

    move/from16 v32, v12

    move-object/from16 v12, v26

    const/16 v11, 0xaa

    goto/16 :goto_15

    .line 324
    :cond_1b
    nop

    .line 325
    if-eqz v14, :cond_1e

    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->actorRenderings:Ljava/util/Map;

    iget v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;->pointer:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v7, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1e

    .line 326
    const-string v7, "actorLift"

    move/from16 v32, v12

    const-wide/16 v11, 0x0

    move-object/from16 v15, v26

    invoke-virtual {v15, v7, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    double-to-float v7, v11

    .line 327
    const/4 v11, 0x0

    cmpl-float v11, v7, v11

    if-lez v11, :cond_1d

    .line 328
    iget v11, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;->x:F

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;->elevation:F

    add-float v16, v12, v7

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;->y:F

    const/16 v18, 0x1

    const/16 v19, 0x0

    move-object v12, v15

    move v15, v11

    move/from16 v17, v7

    move-object/from16 v20, v12

    move-object/from16 v21, v31

    move-object/from16 v22, v30

    move-object/from16 v23, v5

    move/from16 v24, v29

    invoke-static/range {v15 .. v24}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->project(FFFZZLorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONArray;Landroid/graphics/RectF;F)[F

    move-result-object v7

    .line 330
    if-eqz v7, :cond_1c

    const/4 v11, 0x0

    aget v15, v7, v11

    aget v11, v7, v27

    invoke-virtual {v5, v15, v11}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v11

    if-eqz v11, :cond_1c

    .line 331
    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v15, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v15}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    mul-float v15, v10, v28

    invoke-virtual {v11, v15}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 332
    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v15, 0xe0

    const/16 v9, 0xf1

    move-object/from16 p2, v1

    const/16 v1, 0x64

    invoke-static {v1, v15, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v11, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 333
    const/4 v1, 0x0

    aget v9, v0, v1

    aget v11, v0, v27

    aget v15, v7, v1

    aget v16, v7, v27

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move-object/from16 v17, p2

    move-object/from16 v18, v1

    move v1, v9

    move v9, v2

    move v2, v11

    move v11, v3

    move v3, v15

    move-object v15, v4

    move/from16 v4, v16

    move-object/from16 p2, v5

    move-object/from16 v5, v18

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 334
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    move-object v0, v7

    goto :goto_14

    .line 330
    :cond_1c
    move-object/from16 v17, v1

    move v9, v2

    move v11, v3

    move-object v15, v4

    move-object/from16 p2, v5

    goto :goto_14

    .line 327
    :cond_1d
    move-object/from16 v17, v1

    move v9, v2

    move v11, v3

    move-object/from16 p2, v5

    move-object v12, v15

    move-object v15, v4

    goto :goto_14

    .line 325
    :cond_1e
    move-object/from16 v17, v1

    move v9, v2

    move v11, v3

    move-object v15, v4

    move-object/from16 p2, v5

    move/from16 v32, v12

    move-object/from16 v12, v26

    .line 338
    :goto_14
    const/4 v1, 0x0

    aget v3, v0, v1

    aget v4, v0, v27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move/from16 v5, p4

    move-object/from16 v33, v6

    move v6, v14

    move/from16 v16, v11

    const/16 v11, 0xaa

    move/from16 v7, v25

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->drawActor(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;FFFZZ)V

    goto :goto_15

    .line 323
    :cond_1f
    move v9, v2

    move/from16 v16, v3

    move-object v15, v4

    move-object/from16 p2, v5

    move-object/from16 v33, v6

    move/from16 v32, v12

    move-object/from16 v12, v26

    const/16 v11, 0xaa

    .line 321
    :goto_15
    add-int/lit8 v2, v9, 0x1

    move-object/from16 v5, p2

    move v7, v11

    move-object/from16 v26, v12

    move-object v4, v15

    move/from16 v3, v16

    move-object/from16 v18, v31

    move/from16 v12, v32

    move-object/from16 v6, v33

    const/16 v9, 0xc7

    const/16 v11, 0xba

    goto/16 :goto_13

    .line 340
    :cond_20
    move-object/from16 p2, v5

    move-object/from16 v33, v6

    move v11, v7

    move/from16 v32, v12

    move-object/from16 v31, v18

    move-object/from16 v12, v26

    iget v15, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->playerX:F

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->playerElevation:F

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->playerY:F

    move/from16 v16, v0

    move/from16 v17, v1

    move/from16 v18, v14

    move/from16 v19, v25

    move-object/from16 v20, v12

    move-object/from16 v21, v31

    move-object/from16 v22, v30

    move-object/from16 v23, p2

    move/from16 v24, v29

    invoke-static/range {v15 .. v24}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->project(FFFZZLorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONArray;Landroid/graphics/RectF;F)[F

    move-result-object v0

    .line 341
    if-eqz v0, :cond_21

    const/4 v1, 0x0

    aget v2, v0, v1

    aget v3, v0, v27

    move-object/from16 v4, p2

    invoke-virtual {v4, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_23

    .line 342
    aget v1, v0, v1

    aget v0, v0, v27

    invoke-direct {v8, v13, v1, v0, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->drawPlayer(Landroid/graphics/Canvas;FFF)V

    .line 343
    move/from16 v14, v27

    goto :goto_17

    .line 341
    :cond_21
    const/4 v1, 0x0

    goto :goto_16

    .line 310
    :cond_22
    move-object/from16 v13, p1

    move-object/from16 v33, v6

    move v11, v7

    move/from16 v32, v12

    const/4 v1, 0x0

    .line 346
    :cond_23
    :goto_16
    move v14, v1

    :goto_17
    if-eqz v33, :cond_24

    if-nez v14, :cond_24

    const/high16 v0, 0x41400000    # 12.0f

    mul-float/2addr v0, v10

    sub-float v4, p3, v0

    const/high16 v0, 0x41900000    # 18.0f

    mul-float v5, v10, v0

    const/16 v0, 0xc7

    const/16 v1, 0xba

    invoke-static {v11, v1, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    const-string v2, "Position unavailable"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v32

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 347
    :cond_24
    return-void
.end method

.method private drawPlayer(Landroid/graphics/Canvas;FFF)V
    .locals 8

    .line 423
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x7

    const/16 v2, 0x11

    const/4 v3, 0x2

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x41500000    # 13.0f

    mul-float/2addr v0, p4

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 424
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr v0, p4

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 425
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xb4

    const/16 v2, 0x3e

    const/16 v3, 0xff

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x40e00000    # 7.0f

    mul-float/2addr v0, p4

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 426
    const/high16 v0, 0x41800000    # 16.0f

    mul-float/2addr v0, p4

    add-float v4, p2, v0

    const/high16 p2, 0x41400000    # 12.0f

    mul-float/2addr p2, p4

    sub-float v5, p3, p2

    const/high16 p2, 0x41880000    # 17.0f

    mul-float v6, p4, p2

    const/4 v7, -0x1

    const-string v3, "RYU"

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 427
    return-void
.end method

.method private static hash([B)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 167
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 168
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    array-length v0, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 169
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static parseActors([BLorg/json/JSONArray;)[Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;
    .locals 19

    .line 149
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-eqz v0, :cond_6

    if-eqz v1, :cond_6

    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x4

    if-eq v3, v4, :cond_0

    goto/16 :goto_3

    .line 150
    :cond_0
    invoke-static/range {p0 .. p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 151
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 152
    move v5, v2

    :goto_0
    const/16 v6, 0x30

    if-ge v5, v6, :cond_5

    .line 153
    mul-int/lit16 v6, v5, 0x1d0

    add-int/lit8 v7, v6, 0x10

    .line 154
    add-int/lit16 v8, v6, 0x1d0

    array-length v9, v0

    if-le v8, v9, :cond_1

    goto/16 :goto_2

    .line 155
    :cond_1
    aget-byte v8, v0, v6

    const/4 v9, 0x2

    and-int/2addr v8, v9

    if-nez v8, :cond_2

    goto :goto_1

    .line 156
    :cond_2
    invoke-virtual {v3, v7}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v11

    add-int/lit8 v8, v7, 0x4

    invoke-virtual {v3, v8}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v12

    add-int/lit8 v7, v7, 0x8

    invoke-virtual {v3, v7}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v13

    .line 157
    add-int/lit16 v7, v6, 0xb0

    invoke-virtual {v3, v7}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v14

    .line 158
    const/high16 v7, 0x1000000

    if-lt v14, v7, :cond_4

    const/high16 v7, 0x2000000

    if-ge v14, v7, :cond_4

    invoke-static {v11}, Ljava/lang/Float;->isFinite(F)Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-static {v12}, Ljava/lang/Float;->isFinite(F)Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-static {v13}, Ljava/lang/Float;->isFinite(F)Z

    move-result v7

    if-eqz v7, :cond_4

    float-to-double v7, v11

    .line 159
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v15

    const-wide/high16 v17, 0x4014000000000000L    # 5.0

    sub-double v15, v15, v17

    cmpg-double v10, v7, v15

    if-ltz v10, :cond_4

    invoke-virtual {v1, v9}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v9

    add-double v9, v9, v17

    cmpl-double v7, v7, v9

    if-gtz v7, :cond_4

    float-to-double v7, v13

    .line 160
    const/4 v9, 0x1

    invoke-virtual {v1, v9}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v9

    sub-double v9, v9, v17

    cmpg-double v9, v7, v9

    if-ltz v9, :cond_4

    const/4 v9, 0x3

    invoke-virtual {v1, v9}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v9

    add-double v9, v9, v17

    cmpl-double v7, v7, v9

    if-lez v7, :cond_3

    goto :goto_1

    .line 161
    :cond_3
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;

    add-int/lit8 v6, v6, 0x2

    aget-byte v6, v0, v6

    and-int/lit16 v15, v6, 0xff

    move-object v10, v7

    invoke-direct/range {v10 .. v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;-><init>(FFFII)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 152
    :cond_4
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 163
    :cond_5
    :goto_2
    new-array v0, v2, [Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;

    return-object v0

    .line 149
    :cond_6
    :goto_3
    new-array v0, v2, [Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;

    return-object v0
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;)V
    .locals 13

    .line 173
    const-string v0, ":"

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;

    if-ne v1, p1, :cond_16

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->isShown()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_d

    .line 175
    :cond_0
    :try_start_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->readNative()Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;

    move-result-object v1

    .line 176
    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-nez v1, :cond_2

    .line 177
    const-string v0, "Different game"

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->status:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->detected:Z

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveState:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveMap:I

    new-array p1, v4, [Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->sceneActors:[Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->postInvalidate()V

    goto :goto_0

    .line 178
    :cond_1
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->status:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->connectionUnavailable(Ljava/lang/String;)V

    .line 179
    :goto_0
    return-void

    .line 181
    :cond_2
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->detected:Z

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->lastConfirmedAt:J

    const-string v5, "Breath of Fire: Dragon Quarter connected"

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->status:Ljava/lang/String;

    .line 182
    nop

    .line 183
    move v5, v4

    :goto_1
    const/4 v6, 0x2

    if-ge v5, v6, :cond_9

    .line 184
    if-nez v5, :cond_3

    const-wide/32 v7, 0x1ec4000

    goto :goto_2

    :cond_3
    const-wide/32 v7, 0x1eca000

    :goto_2
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->geometry:[[B

    aget-object v9, v9, v5

    .line 185
    if-nez v9, :cond_4

    goto/16 :goto_3

    .line 186
    :cond_4
    const/16 v10, 0x40

    invoke-static {v9, v10}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->hash([B)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 187
    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->probes:Ljava/util/Map;

    invoke-interface {v11, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    if-nez v11, :cond_5

    goto :goto_3

    .line 188
    :cond_5
    iget-object v12, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->probeCounts:Ljava/util/Map;

    invoke-interface {v12, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-ne v10, p1, :cond_6

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v5, v4

    goto :goto_4

    .line 189
    :cond_6
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->hash([B)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->signatures:Ljava/util/Map;

    invoke-interface {v8, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    .line 190
    if-eqz v8, :cond_8

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->signatureCounts:Ljava/util/Map;

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-le v5, p1, :cond_7

    move v5, p1

    goto :goto_4

    :cond_7
    move v5, v4

    goto :goto_4

    .line 183
    :cond_8
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    :cond_9
    move v0, v3

    move v5, v4

    .line 192
    :goto_4
    if-gez v0, :cond_a

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveMap:I

    if-ltz v7, :cond_a

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveMap:I

    iget-boolean v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveShared:Z

    .line 193
    :cond_a
    iput-boolean v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveShared:Z

    .line 194
    const/4 v5, 0x3

    if-ltz v0, :cond_e

    .line 195
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->maps:Lorg/json/JSONArray;

    invoke-virtual {v7, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_b

    :goto_5
    goto :goto_6

    :cond_b
    const-string v2, "bounds"

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    goto :goto_5

    .line 196
    :goto_6
    if-eqz v2, :cond_c

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/4 v8, 0x4

    if-ne v7, v8, :cond_c

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->x:F

    invoke-static {v7}, Ljava/lang/Float;->isFinite(F)Z

    move-result v7

    if-eqz v7, :cond_c

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->elevation:F

    invoke-static {v7}, Ljava/lang/Float;->isFinite(F)Z

    move-result v7

    if-eqz v7, :cond_c

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->z:F

    invoke-static {v7}, Ljava/lang/Float;->isFinite(F)Z

    move-result v7

    if-eqz v7, :cond_c

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->x:F

    float-to-double v7, v7

    .line 197
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v9

    const-wide/high16 v11, 0x4014000000000000L    # 5.0

    sub-double/2addr v9, v11

    cmpl-double v7, v7, v9

    if-ltz v7, :cond_c

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->x:F

    float-to-double v7, v7

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v9

    add-double/2addr v9, v11

    cmpg-double v6, v7, v9

    if-gtz v6, :cond_c

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->z:F

    float-to-double v6, v6

    .line 198
    invoke-virtual {v2, p1}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v8

    sub-double/2addr v8, v11

    cmpl-double p1, v6, v8

    if-ltz p1, :cond_c

    iget p1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->z:F

    float-to-double v6, p1

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v8

    add-double/2addr v8, v11

    cmpg-double p1, v6, v8

    if-gtz p1, :cond_c

    iget p1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->x:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->playerX:F

    iget p1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->z:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->playerY:F

    iget p1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->elevation:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->playerElevation:F

    goto :goto_7

    .line 199
    :cond_c
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveMap:I

    if-eq v0, p1, :cond_d

    const/high16 p1, 0x7fc00000    # Float.NaN

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->playerElevation:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->playerY:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->playerX:F

    .line 200
    :cond_d
    :goto_7
    iget-object p1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->actors:[B

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->parseActors([BLorg/json/JSONArray;)[Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->sceneActors:[Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;

    .line 202
    :cond_e
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveMap:I

    if-ne v0, p1, :cond_f

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->cameraYawIndex:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_8

    :cond_f
    move p1, v3

    .line 203
    :goto_8
    const-string v2, ""

    if-ltz v0, :cond_14

    :try_start_1
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->renders:Lorg/json/JSONObject;

    if-eqz v6, :cond_14

    .line 204
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->maps:Lorg/json/JSONArray;

    invoke-virtual {v6, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_10

    move-object v6, v2

    goto :goto_9

    :cond_10
    const-string v7, "key"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 205
    :goto_9
    const-string v7, "-"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_11

    const/16 v7, 0x2d

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    invoke-virtual {v6, v4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    :cond_11
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->renders:Lorg/json/JSONObject;

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 206
    if-eqz v4, :cond_13

    const-string v6, "views"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    if-eqz v4, :cond_13

    .line 207
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->forwardX:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->forwardX:F

    mul-float/2addr v3, v4

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->forwardZ:F

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->forwardZ:F

    mul-float/2addr v4, v6

    add-float/2addr v3, v4

    .line 208
    invoke-static {v3}, Ljava/lang/Float;->isFinite(F)Z

    move-result v4

    if-eqz v4, :cond_12

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->pitch:F

    invoke-static {v4}, Ljava/lang/Float;->isFinite(F)Z

    move-result v4

    if-eqz v4, :cond_12

    const/high16 v4, 0x3e800000    # 0.25f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_12

    const v4, 0x3f99999a    # 1.2f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_12

    .line 209
    iget p1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->forwardZ:F

    float-to-double v3, p1

    iget p1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->forwardX:F

    float-to-double v6, p1

    invoke-static {v3, v4, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v3

    const-wide v6, 0x4060e00000000000L    # 135.0

    add-double/2addr v3, v6

    const-wide v6, 0x4056800000000000L    # 90.0

    div-double/2addr v3, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int p1, v3

    and-int/2addr p1, v5

    move v3, p1

    goto :goto_a

    .line 211
    :cond_12
    move v3, p1

    :cond_13
    :goto_a
    goto :goto_b

    .line 213
    :cond_14
    move v3, p1

    :goto_b
    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->cameraYawIndex:I

    .line 214
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveMap:I

    if-eq v0, p1, :cond_15

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveMap:I

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->shownKey:Ljava/lang/String;

    .line 215
    :cond_15
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveState:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->postInvalidate()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 216
    goto :goto_c

    :catch_0
    move-exception p1

    const-string p1, "RetroArch memory unavailable"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->connectionUnavailable(Ljava/lang/String;)V

    .line 217
    :goto_c
    return-void

    .line 173
    :cond_16
    :goto_d
    return-void
.end method

.method private static project(FFFZZLorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONArray;Landroid/graphics/RectF;F)[F
    .locals 15

    .line 351
    move v0, p0

    move-object/from16 v1, p5

    move-object/from16 v2, p6

    move-object/from16 v3, p7

    move-object/from16 v4, p8

    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_c

    invoke-static/range {p2 .. p2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v5

    if-nez v5, :cond_0

    goto/16 :goto_5

    .line 353
    :cond_0
    const/4 v5, 0x2

    const-string v9, "width"

    const-string v10, "minY"

    const-string v11, "minX"

    const-string v12, "scale"

    const/high16 v14, 0x41800000    # 16.0f

    if-eqz p3, :cond_5

    .line 354
    invoke-static/range {p1 .. p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-nez v2, :cond_1

    return-object v6

    .line 355
    :cond_1
    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float v2, v2

    .line 356
    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v11

    double-to-float v3, v11

    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v10

    double-to-float v6, v10

    .line 357
    nop

    .line 358
    const-string v10, "viewForwardX"

    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_2

    const-string v11, "viewForwardZ"

    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 359
    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v7

    double-to-float v7, v7

    .line 360
    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v10

    double-to-float v8, v10

    .line 361
    neg-float v10, v8

    .line 362
    nop

    .line 363
    add-float v11, v10, v7

    mul-float/2addr v11, v0

    add-float v12, v7, v8

    mul-float v12, v12, p2

    add-float/2addr v11, v12

    const v12, -0x40cafb0d

    mul-float/2addr v11, v12

    .line 364
    sub-float/2addr v10, v7

    mul-float/2addr v10, v0

    sub-float/2addr v7, v8

    mul-float v7, v7, p2

    add-float/2addr v10, v7

    mul-float v0, v12, v10

    .line 365
    goto :goto_0

    :cond_2
    const-string v7, "viewYaw"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "left"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    neg-float v0, v0

    move/from16 v11, p2

    goto :goto_0

    :cond_3
    move v11, v0

    move/from16 v0, p2

    .line 366
    :goto_0
    const v7, 0x4019999a    # 2.4f

    add-float v8, v11, v0

    mul-float/2addr v8, v7

    sub-float/2addr v8, v3

    mul-float/2addr v8, v2

    add-float/2addr v8, v14

    .line 367
    const-string v3, "planeYScale"

    const-wide v13, 0x3ff599999999999aL    # 1.35

    invoke-virtual {v1, v3, v13, v14}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    double-to-float v3, v12

    .line 368
    const-string v10, "heightScale"

    const-wide/high16 v12, 0x4000000000000000L    # 2.0

    invoke-virtual {v1, v10, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    double-to-float v10, v12

    .line 369
    sub-float/2addr v11, v0

    mul-float/2addr v3, v11

    mul-float v10, v10, p1

    sub-float/2addr v3, v10

    sub-float/2addr v3, v6

    mul-float/2addr v3, v2

    const/high16 v0, 0x41800000    # 16.0f

    add-float/2addr v3, v0

    .line 370
    const-string v0, "mirrored"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 371
    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    sub-float v8, v0, v8

    .line 372
    :cond_4
    goto/16 :goto_2

    :cond_5
    if-eqz p4, :cond_7

    .line 373
    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v12

    double-to-float v1, v12

    .line 374
    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v11

    double-to-float v3, v11

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v10

    double-to-float v6, v10

    .line 375
    sub-float/2addr v0, v3

    mul-float/2addr v0, v1

    const/high16 v3, 0x41800000    # 16.0f

    add-float/2addr v0, v3

    .line 376
    sub-float v6, p2, v6

    mul-float/2addr v6, v1

    add-float/2addr v6, v3

    .line 377
    const-string v1, "rotated"

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 378
    nop

    .line 379
    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v1, v2

    sub-float/2addr v1, v6

    .line 380
    move v3, v0

    move v8, v1

    goto :goto_1

    .line 377
    :cond_6
    move v8, v0

    move v3, v6

    .line 382
    :goto_1
    goto :goto_2

    .line 383
    :cond_7
    if-eqz v3, :cond_b

    invoke-virtual/range {p7 .. p7}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_8

    goto :goto_4

    .line 384
    :cond_8
    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v8

    double-to-float v1, v8

    const/4 v2, 0x1

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v8

    double-to-float v2, v8

    .line 385
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v8

    double-to-float v8, v8

    sub-float/2addr v8, v1

    const/4 v9, 0x3

    invoke-virtual {v3, v9}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v9

    double-to-float v3, v9

    sub-float/2addr v3, v2

    .line 386
    const/4 v9, 0x0

    cmpg-float v10, v8, v9

    if-lez v10, :cond_a

    cmpg-float v9, v3, v9

    if-gtz v9, :cond_9

    goto :goto_3

    .line 387
    :cond_9
    const/high16 v6, 0x44e10000    # 1800.0f

    invoke-static {v8, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v6, v3

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v3, v6}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 388
    sub-float/2addr v0, v1

    mul-float/2addr v0, v3

    const/high16 v1, 0x41800000    # 16.0f

    add-float v8, v0, v1

    .line 389
    sub-float v0, p2, v2

    mul-float/2addr v0, v3

    add-float v3, v0, v1

    .line 391
    :goto_2
    iget v0, v4, Landroid/graphics/RectF;->left:F

    mul-float v8, v8, p9

    add-float/2addr v0, v8

    iget v1, v4, Landroid/graphics/RectF;->top:F

    mul-float v3, v3, p9

    add-float/2addr v1, v3

    new-array v2, v5, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    const/4 v0, 0x1

    aput v1, v2, v0

    return-object v2

    .line 386
    :cond_a
    :goto_3
    return-object v6

    .line 383
    :cond_b
    :goto_4
    return-object v6

    .line 351
    :cond_c
    :goto_5
    return-object v6
.end method

.method private text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .locals 1

    .line 225
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p6, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p6, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    sget-object p6, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 226
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 227
    return-void
.end method


# virtual methods
.method public hasDetectedGame()Z
    .locals 1

    .line 429
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 7

    .line 431
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->status:Ljava/lang/String;

    const/4 v0, 0x0

    new-array v4, v0, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    const-string v2, ""

    const-string v3, ""

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v6
.end method

.method synthetic lambda$drawMap$2$com-chimeragaming-pixelnavigator-games-dragonquarter-DragonQuarterTrackingView(Ljava/lang/String;)V
    .locals 3

    .line 293
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "maps/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->asset(Ljava/lang/String;)[B

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 294
    if-eqz v0, :cond_1

    .line 295
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->imageCache:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->shownKey:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->shownMap:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->postInvalidate()V

    .line 300
    :cond_0
    goto :goto_0

    .line 294
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Unable to decode map image"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 297
    :catch_0
    move-exception v0

    .line 298
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->unavailableImages:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 299
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->shownKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->shownKey:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->postInvalidate()V

    .line 301
    :cond_2
    :goto_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-dragonquarter-DragonQuarterTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;)V
    .locals 0

    .line 124
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-dragonquarter-DragonQuarterTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;)V
    .locals 10

    .line 85
    const-string v0, ":"

    const-string v1, "address"

    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    new-instance v3, Ljava/lang/String;

    const-string v4, "maps/catalog.json"

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->asset(Ljava/lang/String;)[B

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 86
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 87
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 88
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "signature"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 89
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->signatures:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->signatureCounts:Ljava/util/Map;

    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    .line 91
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->signatureCounts:Ljava/util/Map;

    const/4 v9, 0x1

    if-nez v7, :cond_0

    move v7, v9

    goto :goto_1

    :cond_0
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    add-int/2addr v7, v9

    :goto_1
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v8, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "probeSignature"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 93
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->probes:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->probeCounts:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    .line 95
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->probeCounts:Ljava/util/Map;

    if-nez v6, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/2addr v9, v6

    :goto_2
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v7, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 97
    :cond_2
    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->maps:Lorg/json/JSONArray;

    const-string v0, "Waiting for Dragon Quarter"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->status:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    .line 98
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    const-string v2, "maps/rendering/catalog.json"

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->asset(Ljava/lang/String;)[B

    move-result-object v2

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->renders:Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    .line 99
    :catch_0
    move-exception v0

    :try_start_2
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->renders:Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    :goto_3
    nop

    .line 100
    :try_start_3
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    const-string v2, "maps/topdown/catalog.json"

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->asset(Ljava/lang/String;)[B

    move-result-object v2

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->topdowns:Lorg/json/JSONObject;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_4

    .line 101
    :catch_1
    move-exception v0

    :try_start_4
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->topdowns:Lorg/json/JSONObject;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    :goto_4
    nop

    .line 103
    :try_start_5
    new-instance v0, Lorg/json/JSONArray;

    new-instance v1, Ljava/lang/String;

    const-string v2, "maps/actors/catalog.json"

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->asset(Ljava/lang/String;)[B

    move-result-object v2

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 104
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 105
    move v4, v3

    :goto_5
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_4

    .line 106
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 107
    const-string v6, "pointer"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    long-to-int v6, v6

    .line 108
    const-string v7, "threeDimensional"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 109
    const-string v8, "topdown"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 110
    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->asset(Ljava/lang/String;)[B

    move-result-object v7

    .line 111
    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->asset(Ljava/lang/String;)[B

    move-result-object v5

    .line 112
    array-length v8, v7

    invoke-static {v7, v3, v8}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 113
    array-length v8, v5

    invoke-static {v5, v3, v8}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 114
    if-eqz v7, :cond_3

    if-eqz v5, :cond_3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v1, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 116
    :cond_4
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->actorRenderings:Ljava/util/Map;

    .line 117
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->actorOverheads:Ljava/util/Map;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_6

    .line 118
    :catch_2
    move-exception v0

    :try_start_6
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->actorRenderings:Ljava/util/Map;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->actorOverheads:Ljava/util/Map;

    :goto_6
    nop

    .line 119
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->postInvalidate()V

    .line 120
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 121
    const-string v1, "ACHIEVEMENT_RAM"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 122
    const-string v2, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    const v2, 0xd83b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;->client:Ljava/lang/Object;

    .line 123
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;->client:Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;-><init>(Ljava/lang/Object;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;

    .line 124
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x4

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    .line 125
    goto :goto_7

    :catch_3
    move-exception p1

    const-string p1, "Map package unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->status:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->postInvalidate()V

    .line 126
    :goto_7
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 82
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$1;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;

    .line 83
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 127
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 1

    .line 434
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->shownKey:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 130
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$Session;->close()V

    .line 131
    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 132
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 230
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x449b0000    # 1240.0f

    div-float v2, v0, v2

    const/high16 v3, 0x44610000    # 900.0f

    div-float v3, v1, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 231
    const/4 v3, 0x7

    const/16 v4, 0x11

    const/4 v5, 0x2

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 232
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->liveState:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;

    .line 233
    if-eqz v3, :cond_0

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->mode:I

    if-ne v4, v5, :cond_0

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-direct {p0, p1, v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->drawBattle(Landroid/graphics/Canvas;FFLcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;)V

    goto :goto_0

    .line 234
    :cond_0
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->drawMap(Landroid/graphics/Canvas;FFF)V

    .line 235
    :goto_0
    return-void
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 433
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->embedded:Z

    return-void
.end method
