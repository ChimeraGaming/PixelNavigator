.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;
.super Ljava/lang/Object;
.source "TreJohtoMapAtlas.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemTarget;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;
    }
.end annotation


# static fields
.field private static final ACTOR_WRITER:Ljava/util/concurrent/ScheduledExecutorService;

.field private static final BORDER_X:I = 0x20

.field private static final BORDER_Y:I = 0x18

.field private static final GAME_ID:Ljava/lang/String; = "pokemon_team_rocket_edition_dragonsden"

.field private static final HIDDEN_ITEM_FLAG_START:I = 0x3e8

.field private static final IDENTITY_LOCK:Ljava/lang/Object;

.field private static final READ_UNAVAILABLE:Ljava/lang/String; = "unavailable"

.field private static final SAVE2_POINTER:J = 0x3005250L

.field private static final WINDOW_HEIGHT:I = 0x60

.field private static final WINDOW_WIDTH:I = 0xa0

.field private static volatile activeMemoryScope:Ljava/lang/String;

.field private static checkedIdentityClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private static checkedIdentityMap:I

.field private static checkedRomClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private static instance:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

.field private static nextIdentityCheck:J

.field private static nextRomCheck:J

.field private static verifiedRomAnchor:Ljava/lang/String;


# instance fields
.field private final actorMemoryFolder:Ljava/io/File;

.field private cachedMapBytes:J

.field private final context:Landroid/content/Context;

.field private hiddenItemIcon:Landroid/graphics/Bitmap;

.field private final hiddenItems:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;",
            ">;>;"
        }
    .end annotation
.end field

.field private itemBallSprite:Landroid/graphics/Bitmap;

.field private final itemBalls:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;",
            ">;>;"
        }
    .end annotation
.end field

.field private final lastActorSaveTimes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final loadedActorMaps:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mapCache:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final memoryScope:Ljava/lang/String;

.field private final nativeActorArt:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final objectEvents:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;",
            ">;>;"
        }
    .end annotation
.end field

.field private final pack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

.field private final pendingActorLock:Ljava/lang/Object;

.field private final pendingActorWrites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;",
            ">;>;"
        }
    .end annotation
.end field

.field private final savedActorFrames:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final savedActorMaps:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final scheduledActorWrites:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private spareWindowBitmap:Landroid/graphics/Bitmap;

.field private final topology:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

.field private final visitedActors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;",
            ">;>;"
        }
    .end annotation
.end field

.field private window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 54
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->IDENTITY_LOCK:Ljava/lang/Object;

    .line 55
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$$ExternalSyntheticLambda1;-><init>()V

    .line 56
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->ACTOR_WRITER:Ljava/util/concurrent/ScheduledExecutorService;

    .line 62
    const/4 v0, -0x1

    sput v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->checkedIdentityMap:I

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 196
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->hiddenItems:Ljava/util/Map;

    .line 197
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->objectEvents:Ljava/util/Map;

    .line 198
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->visitedActors:Ljava/util/Map;

    .line 199
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->savedActorFrames:Ljava/util/Map;

    .line 200
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->lastActorSaveTimes:Ljava/util/Map;

    .line 201
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->loadedActorMaps:Ljava/util/Set;

    .line 202
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->pendingActorLock:Ljava/lang/Object;

    .line 203
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->pendingActorWrites:Ljava/util/Map;

    .line 204
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->scheduledActorWrites:Ljava/util/Set;

    .line 205
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->savedActorMaps:Ljava/util/Set;

    .line 206
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->nativeActorArt:Ljava/util/Map;

    .line 207
    new-instance v0, Ljava/util/LinkedHashMap;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x20

    invoke-direct {v0, v3, v1, v2}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->mapCache:Ljava/util/LinkedHashMap;

    .line 219
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->context:Landroid/content/Context;

    .line 220
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->pack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 221
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->memoryScope:Ljava/lang/String;

    .line 222
    if-nez p3, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 223
    :cond_0
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->context:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "tre_johto_actor_memory/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->actorMemoryFolder:Ljava/io/File;

    .line 224
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->readTopology()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->topology:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

    .line 225
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->readItemBalls()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->itemBalls:Ljava/util/Map;

    .line 226
    return-void
.end method

.method private actorMemoryFile(I)Ljava/io/File;
    .locals 3

    .line 665
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->actorMemoryFolder:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ".actors"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static appendNeighborItemTargets(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;II)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;",
            "Ljava/util/List<",
            "*>;",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;",
            "II)",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 374
    if-eqz p0, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 375
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->access$000(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    move-result-object v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->neighborItemTargets(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;II)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 374
    :cond_1
    :goto_0
    return-object p1
.end method

.method private static drawActor(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;IIFFF)V
    .locals 4

    .line 765
    int-to-float p3, p3

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p3, v0

    const/high16 v0, 0x41800000    # 16.0f

    mul-float/2addr p3, v0

    .line 766
    int-to-float p4, p4

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr p4, v1

    mul-float/2addr p4, v0

    .line 767
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sub-float/2addr p3, v0

    .line 768
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float v0, p4, v0

    .line 769
    new-instance v1, Landroid/graphics/RectF;

    mul-float v2, p3, p7

    add-float/2addr v2, p5

    mul-float/2addr v0, p7

    add-float/2addr v0, p6

    .line 770
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr p3, v3

    mul-float/2addr p3, p7

    add-float/2addr p5, p3

    mul-float/2addr p4, p7

    add-float/2addr p6, p4

    invoke-direct {v1, v2, v0, p5, p6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 772
    const/4 p3, 0x0

    invoke-virtual {p0, p2, p3, v1, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 773
    return-void
.end method

.method private drawExposedStrip(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;IIIIII)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 862
    move-object v6, p1

    move-object v7, p3

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v8

    .line 863
    mul-int/lit8 v0, p6, 0x10

    mul-int/lit8 v1, p7, 0x10

    mul-int/lit8 v2, p8, 0x10

    mul-int/lit8 v3, p9, 0x10

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 866
    const/16 v0, 0x8

    const/16 v1, 0x14

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 867
    move-object v9, p0

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->topology:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->component(II)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_0
    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    .line 868
    iget v0, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    if-ne v0, v1, :cond_1

    iget v0, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 869
    :cond_1
    iget v0, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    add-int v1, p4, p8

    if-ge v0, v1, :cond_0

    iget v0, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    add-int v1, p5, p9

    if-ge v0, v1, :cond_0

    iget v0, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget v1, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->width:I

    add-int/2addr v0, v1

    add-int v1, p4, p6

    if-le v0, v1, :cond_0

    iget v0, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget v1, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->height:I

    add-int/2addr v0, v1

    add-int v1, p5, p7

    if-gt v0, v1, :cond_2

    .line 871
    goto :goto_0

    .line 872
    :cond_2
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p4

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->drawMap(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Z

    .line 873
    goto :goto_0

    .line 874
    :cond_3
    invoke-direct/range {p0 .. p5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->drawMap(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Z

    .line 875
    invoke-virtual {p1, v8}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 876
    return-void
.end method

.method private drawItemBalls(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;IIFFF)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 415
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    if-eqz v5, :cond_12

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->bitmap:Landroid/graphics/Bitmap;

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->access$100(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;)Landroid/graphics/Bitmap;

    move-result-object v6

    if-eq v5, v6, :cond_0

    goto/16 :goto_4

    .line 416
    :cond_0
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->itemBallSprite:Landroid/graphics/Bitmap;

    if-nez v5, :cond_1

    const-string v5, "objects/sprites/59.png"

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->mapBitmapForPath(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->itemBallSprite:Landroid/graphics/Bitmap;

    .line 417
    :cond_1
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    .line 418
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 419
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->topology:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

    invoke-virtual {v6, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placement(II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    move-result-object v6

    .line 420
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->showPickupItems()Z

    move-result v7

    const/high16 v9, 0x40000000    # 2.0f

    const/high16 v11, 0x41800000    # 16.0f

    if-eqz v7, :cond_6

    .line 421
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->topology:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

    invoke-virtual {v7, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->component(II)Ljava/util/Collection;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    .line 422
    iget v13, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    if-ne v13, v3, :cond_2

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    if-ne v13, v4, :cond_2

    goto :goto_0

    .line 423
    :cond_2
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->itemBalls:Ljava/util/Map;

    iget v14, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    iget v15, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    invoke-static {v14, v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v13, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 424
    if-eqz v13, :cond_5

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->itemBallSprite:Landroid/graphics/Bitmap;

    if-eqz v14, :cond_5

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_5

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;

    .line 425
    iget v15, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->flag:I

    invoke-virtual {v2, v15}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;->isSet(I)Z

    move-result v15

    if-eqz v15, :cond_3

    goto :goto_1

    .line 426
    :cond_3
    iget v15, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget v8, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->x:I

    add-int/2addr v15, v8

    iget v8, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget v10, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->y:I

    add-int/2addr v8, v10

    invoke-direct {v0, v12, v6, v15, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->visibleFrom(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Z

    move-result v8

    if-nez v8, :cond_4

    goto :goto_1

    .line 427
    :cond_4
    iget v8, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->left:I

    sub-int/2addr v8, v10

    iget v10, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->x:I

    add-int/2addr v8, v10

    int-to-float v8, v8

    mul-float/2addr v8, v11

    const/high16 v10, 0x41000000    # 8.0f

    add-float/2addr v8, v10

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->itemBallSprite:Landroid/graphics/Bitmap;

    .line 428
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    int-to-float v10, v10

    div-float/2addr v10, v9

    sub-float/2addr v8, v10

    .line 429
    iget v10, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v15, v15, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->top:I

    sub-int/2addr v10, v15

    iget v14, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->y:I

    add-int/2addr v10, v14

    const/4 v14, 0x1

    add-int/2addr v10, v14

    int-to-float v10, v10

    mul-float/2addr v10, v11

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->itemBallSprite:Landroid/graphics/Bitmap;

    .line 430
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    int-to-float v14, v14

    sub-float/2addr v10, v14

    .line 431
    new-instance v14, Landroid/graphics/RectF;

    mul-float v15, v8, p8

    add-float v15, p6, v15

    mul-float v17, v10, p8

    add-float v9, p7, v17

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->itemBallSprite:Landroid/graphics/Bitmap;

    .line 432
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v8, v11

    mul-float v8, v8, p8

    add-float v8, p6, v8

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->itemBallSprite:Landroid/graphics/Bitmap;

    .line 433
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v10, v11

    mul-float v10, v10, p8

    add-float v10, p7, v10

    invoke-direct {v14, v15, v9, v8, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 434
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->itemBallSprite:Landroid/graphics/Bitmap;

    const/4 v9, 0x0

    invoke-virtual {v1, v8, v9, v14, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 435
    const/high16 v9, 0x40000000    # 2.0f

    const/high16 v11, 0x41800000    # 16.0f

    goto/16 :goto_1

    .line 436
    :cond_5
    const/high16 v9, 0x40000000    # 2.0f

    const/high16 v11, 0x41800000    # 16.0f

    goto/16 :goto_0

    .line 438
    :cond_6
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->showHiddenItems()Z

    move-result v7

    if-nez v7, :cond_7

    return-void

    .line 439
    :cond_7
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->hiddenItemIcon:Landroid/graphics/Bitmap;

    if-nez v7, :cond_8

    .line 440
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->context:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->context:Landroid/content/Context;

    .line 441
    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    .line 440
    const-string v9, "hidden_item_icon"

    const-string v10, "drawable"

    invoke-virtual {v7, v9, v10, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    .line 442
    if-eqz v7, :cond_8

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-static {v8, v7}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v7

    iput-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->hiddenItemIcon:Landroid/graphics/Bitmap;

    .line 444
    :cond_8
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->hiddenItemIcon:Landroid/graphics/Bitmap;

    if-nez v7, :cond_9

    return-void

    .line 445
    :cond_9
    const/high16 v7, 0x41e00000    # 28.0f

    mul-float v7, v7, p8

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->context:Landroid/content/Context;

    .line 446
    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    const/high16 v9, 0x41c00000    # 24.0f

    mul-float/2addr v8, v9

    .line 445
    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 447
    const/4 v8, 0x1

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 448
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->topology:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

    invoke-virtual {v8, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->component(II)Ljava/util/Collection;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_11

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    .line 449
    iget v10, v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    if-ne v10, v3, :cond_a

    iget v10, v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    if-ne v10, v4, :cond_a

    goto :goto_2

    .line 450
    :cond_a
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->hiddenItems:Ljava/util/Map;

    iget v11, v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    iget v12, v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    .line 451
    if-nez v10, :cond_b

    goto :goto_2

    .line 452
    :cond_b
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_10

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;

    .line 453
    iget v12, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->flag:I

    invoke-virtual {v2, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;->isSet(I)Z

    move-result v12

    if-eqz v12, :cond_c

    goto :goto_3

    .line 454
    :cond_c
    iget v12, v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->left:I

    sub-int/2addr v12, v13

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->x:I

    add-int/2addr v12, v13

    .line 455
    iget v13, v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v14, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->top:I

    sub-int/2addr v13, v14

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->y:I

    add-int/2addr v13, v14

    .line 456
    if-ltz v12, :cond_f

    const/16 v14, 0xa0

    if-ge v12, v14, :cond_f

    if-ltz v13, :cond_f

    const/16 v14, 0x60

    if-lt v13, v14, :cond_d

    goto :goto_3

    .line 457
    :cond_d
    iget v14, v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget v15, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->x:I

    add-int/2addr v14, v15

    iget v15, v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->y:I

    add-int/2addr v15, v11

    invoke-direct {v0, v9, v6, v14, v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->visibleFrom(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Z

    move-result v11

    if-nez v11, :cond_e

    goto :goto_3

    .line 458
    :cond_e
    int-to-float v11, v12

    const/high16 v12, 0x3f000000    # 0.5f

    add-float/2addr v11, v12

    const/high16 v14, 0x41800000    # 16.0f

    mul-float/2addr v11, v14

    mul-float v11, v11, p8

    add-float v11, p6, v11

    .line 459
    int-to-float v13, v13

    add-float/2addr v13, v12

    mul-float/2addr v13, v14

    mul-float v13, v13, p8

    add-float v12, p7, v13

    .line 460
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->hiddenItemIcon:Landroid/graphics/Bitmap;

    new-instance v15, Landroid/graphics/RectF;

    const/high16 v16, 0x40000000    # 2.0f

    div-float v17, v7, v16

    sub-float v14, v11, v17

    sub-float v0, v12, v17

    add-float v11, v11, v17

    add-float v12, v12, v17

    invoke-direct {v15, v14, v0, v11, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v0, 0x0

    invoke-virtual {v1, v13, v0, v15, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 463
    move-object/from16 v0, p0

    goto :goto_3

    .line 456
    :cond_f
    const/4 v0, 0x0

    const/high16 v16, 0x40000000    # 2.0f

    move-object/from16 v0, p0

    goto :goto_3

    .line 464
    :cond_10
    const/4 v0, 0x0

    const/high16 v16, 0x40000000    # 2.0f

    move-object/from16 v0, p0

    goto/16 :goto_2

    .line 465
    :cond_11
    return-void

    .line 415
    :cond_12
    :goto_4
    return-void
.end method

.method private drawMap(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 880
    iget v0, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    add-int/lit16 v1, p4, 0xa0

    const/4 v2, 0x0

    if-ge v0, v1, :cond_2

    iget v0, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    add-int/lit8 v1, p5, 0x60

    if-ge v0, v1, :cond_2

    iget v0, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget v1, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->width:I

    add-int/2addr v0, v1

    if-le v0, p4, :cond_2

    iget v0, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget v1, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->height:I

    add-int/2addr v0, v1

    if-gt v0, p5, :cond_0

    goto :goto_0

    .line 882
    :cond_0
    iget v0, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    iget v1, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->mapBitmap(II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 883
    if-nez v0, :cond_1

    return v2

    .line 884
    :cond_1
    iget v1, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    sub-int/2addr v1, p4

    int-to-float p4, v1

    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr p4, v1

    iget p3, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    sub-int/2addr p3, p5

    int-to-float p3, p3

    mul-float/2addr p3, v1

    invoke-virtual {p1, v0, p4, p3, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 885
    const/4 p1, 0x1

    return p1

    .line 881
    :cond_2
    :goto_0
    return v2
.end method

.method public static drawMissingActiveActors(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;FFF)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;",
            "Landroid/graphics/Canvas;",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
            "FFF)V"
        }
    .end annotation

    .line 514
    if-eqz p0, :cond_1

    if-eqz p4, :cond_1

    if-eqz p3, :cond_1

    const/4 v0, 0x0

    cmpg-float v0, p7, v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 515
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->access$000(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    move-result-object v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    move v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->drawMissingActiveActorsAtLastPosition(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;FFF)V

    .line 517
    return-void

    .line 514
    :cond_1
    :goto_0
    return-void
.end method

.method private drawMissingActiveActorsAtLastPosition(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;FFF)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;",
            "Landroid/graphics/Canvas;",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
            "FFF)V"
        }
    .end annotation

    .line 522
    move-object v0, p0

    move-object/from16 v1, p3

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->bitmap:Landroid/graphics/Bitmap;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->access$100(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;)Landroid/graphics/Bitmap;

    move-result-object v3

    if-eq v2, v3, :cond_0

    goto/16 :goto_3

    .line 523
    :cond_0
    invoke-virtual/range {p5 .. p5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v2

    invoke-virtual/range {p5 .. p5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v3

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result v2

    .line 524
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->activeKey:I

    if-eq v3, v2, :cond_1

    return-void

    .line 525
    :cond_1
    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->loadRememberedActors(I)V

    .line 526
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->visitedActors:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 527
    if-eqz v2, :cond_9

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    goto/16 :goto_2

    .line 528
    :cond_2
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 529
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 530
    if-eqz v5, :cond_3

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v6

    if-nez v6, :cond_3

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 531
    :cond_3
    goto :goto_0

    .line 532
    :cond_4
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    .line 533
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 534
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 535
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemory;->drawLastObserved(ILjava/util/Set;)Z

    move-result v6

    if-nez v6, :cond_6

    goto :goto_1

    .line 536
    :cond_6
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;

    .line 537
    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_5

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v6

    if-nez v6, :cond_5

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->flag:I

    if-lez v6, :cond_7

    if-eqz v1, :cond_5

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->flag:I

    .line 538
    invoke-virtual {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;->isSet(I)Z

    move-result v6

    if-eqz v6, :cond_7

    goto :goto_1

    .line 539
    :cond_7
    iget-object v8, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->bitmap:Landroid/graphics/Bitmap;

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->x:I

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->y:I

    move-object/from16 v6, p2

    move-object v7, v4

    move/from16 v11, p6

    move/from16 v12, p7

    move/from16 v13, p8

    invoke-static/range {v6 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->drawActor(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;IIFFF)V

    .line 541
    goto :goto_1

    .line 542
    :cond_8
    return-void

    .line 527
    :cond_9
    :goto_2
    return-void

    .line 522
    :cond_a
    :goto_3
    return-void
.end method

.method public static drawNeighborItemBalls(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;IIFFF)V
    .locals 10

    .line 361
    if-eqz p0, :cond_1

    if-eqz p2, :cond_1

    const/4 v0, 0x0

    cmpg-float v0, p7, v0

    if-gtz v0, :cond_0

    goto :goto_1

    .line 363
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->access$000(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    move-result-object v1

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    invoke-direct/range {v1 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->drawItemBalls(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;IIFFF)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 367
    goto :goto_0

    .line 365
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 368
    :goto_0
    return-void

    .line 361
    :cond_1
    :goto_1
    return-void
.end method

.method private drawVisitedActors(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;FFF)V
    .locals 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;",
            "Landroid/graphics/Canvas;",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
            "FFF)V"
        }
    .end annotation

    .line 549
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    if-eqz v2, :cond_2d

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->bitmap:Landroid/graphics/Bitmap;

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->access$100(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;)Landroid/graphics/Bitmap;

    move-result-object v3

    if-eq v2, v3, :cond_0

    goto/16 :goto_11

    .line 550
    :cond_0
    invoke-virtual/range {p5 .. p5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v10

    .line 551
    invoke-virtual/range {p5 .. p5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v11

    .line 552
    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result v2

    .line 553
    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->loadRememberedActors(I)V

    .line 554
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->objectEvents:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    .line 555
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->topology:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

    invoke-virtual {v4, v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placement(II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    move-result-object v12

    .line 556
    nop

    .line 557
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 558
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->visitedActors:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    .line 559
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 560
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v13, 0x0

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    const/16 v15, 0x3b

    const/16 v16, 0x1

    if-eqz v14, :cond_10

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 561
    if-nez v14, :cond_1

    move-object/from16 p5, v3

    move-object/from16 v26, v5

    move-object/from16 v24, v8

    move/from16 v27, v10

    move/from16 v28, v11

    move-object/from16 v25, v12

    goto/16 :goto_5

    .line 562
    :cond_1
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v17

    if-eqz v17, :cond_2

    .line 563
    nop

    .line 564
    move/from16 v13, v16

    goto :goto_0

    .line 566
    :cond_2
    if-eqz v3, :cond_f

    if-nez v12, :cond_3

    move-object/from16 p5, v3

    move-object/from16 v26, v5

    move-object/from16 v24, v8

    move/from16 v27, v10

    move/from16 v28, v11

    move-object/from16 v25, v12

    goto/16 :goto_5

    .line 567
    :cond_3
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;

    .line 570
    if-eqz v9, :cond_d

    move-object/from16 p5, v3

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->graphicsId:I

    if-eq v3, v15, :cond_e

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->flag:I

    if-lez v3, :cond_4

    if-eqz v1, :cond_4

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->flag:I

    .line 571
    invoke-virtual {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;->isSet(I)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object/from16 v26, v5

    move-object/from16 v24, v8

    move/from16 v27, v10

    move/from16 v28, v11

    move-object/from16 v25, v12

    goto/16 :goto_5

    .line 572
    :cond_4
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v16

    .line 573
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v3

    .line 574
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v15

    .line 575
    if-eqz v16, :cond_c

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v17

    if-nez v17, :cond_c

    move-object/from16 v24, v8

    const/4 v8, -0x2

    if-lt v3, v8, :cond_b

    if-lt v15, v8, :cond_b

    iget v8, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->width:I

    add-int/lit8 v8, v8, 0x2

    if-gt v3, v8, :cond_b

    iget v8, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->height:I

    add-int/lit8 v8, v8, 0x2

    if-le v15, v8, :cond_5

    .line 576
    move-object/from16 v26, v5

    move/from16 v27, v10

    move/from16 v28, v11

    move-object/from16 v25, v12

    goto/16 :goto_5

    .line 577
    :cond_5
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getGraphicsId()I

    move-result v8

    .line 578
    if-ltz v8, :cond_6

    move-object/from16 v25, v12

    const v12, 0xffff

    if-le v8, v12, :cond_7

    goto :goto_1

    :cond_6
    move-object/from16 v25, v12

    :goto_1
    iget v8, v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->graphicsId:I

    :cond_7
    move/from16 v20, v8

    .line 579
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveFrameKey()I

    move-result v8

    .line 580
    if-nez v5, :cond_8

    const/4 v12, 0x0

    goto :goto_2

    :cond_8
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v5, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;

    .line 582
    :goto_2
    if-eqz v12, :cond_9

    move-object/from16 v26, v5

    iget v5, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->x:I

    if-ne v5, v3, :cond_a

    iget v5, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->y:I

    if-ne v5, v15, :cond_a

    iget v5, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->frameKey:I

    if-ne v5, v8, :cond_a

    move/from16 v27, v10

    move/from16 v28, v11

    iget-wide v10, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->stableSince:J

    move-wide/from16 v22, v10

    goto :goto_3

    :cond_9
    move-object/from16 v26, v5

    :cond_a
    move/from16 v27, v10

    move/from16 v28, v11

    move-wide/from16 v22, v6

    .line 583
    :goto_3
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->flag:I

    move v11, v15

    move-object v15, v10

    move/from16 v17, v3

    move/from16 v18, v11

    move/from16 v19, v9

    move/from16 v21, v8

    invoke-direct/range {v15 .. v23}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;-><init>(Landroid/graphics/Bitmap;IIIIIJ)V

    invoke-interface {v4, v5, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 585
    goto :goto_5

    .line 575
    :cond_b
    move-object/from16 v26, v5

    goto :goto_4

    :cond_c
    move-object/from16 v26, v5

    move-object/from16 v24, v8

    :goto_4
    move/from16 v27, v10

    move/from16 v28, v11

    move-object/from16 v25, v12

    goto :goto_5

    .line 570
    :cond_d
    move-object/from16 p5, v3

    :cond_e
    move-object/from16 v26, v5

    move-object/from16 v24, v8

    move/from16 v27, v10

    move/from16 v28, v11

    move-object/from16 v25, v12

    goto :goto_5

    .line 566
    :cond_f
    move-object/from16 p5, v3

    move-object/from16 v26, v5

    move-object/from16 v24, v8

    move/from16 v27, v10

    move/from16 v28, v11

    move-object/from16 v25, v12

    .line 560
    :goto_5
    move-object/from16 v3, p5

    move-object/from16 v8, v24

    move-object/from16 v12, v25

    move-object/from16 v5, v26

    move/from16 v10, v27

    move/from16 v11, v28

    goto/16 :goto_0

    .line 588
    :cond_10
    move/from16 v27, v10

    move/from16 v28, v11

    move-object/from16 v25, v12

    if-eqz v13, :cond_1a

    .line 589
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->visitedActors:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$$ExternalSyntheticLambda3;

    invoke-direct {v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v3, v5, v8}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    .line 591
    nop

    .line 592
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->savedActorFrames:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$$ExternalSyntheticLambda4;

    invoke-direct {v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {v5, v8, v9}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    .line 594
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->lastActorSaveTimes:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_11

    .line 595
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->lastActorSaveTimes:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    goto :goto_6

    :cond_11
    const-wide/16 v8, 0x0

    .line 596
    :goto_6
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const/4 v11, 0x0

    :goto_7
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_16

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    .line 597
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    invoke-interface {v3, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;

    .line 598
    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;

    .line 599
    if-eqz v13, :cond_13

    iget v15, v13, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->x:I

    move-object/from16 v17, v10

    iget v10, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->x:I

    if-ne v15, v10, :cond_14

    iget v10, v13, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->y:I

    iget v15, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->y:I

    if-ne v10, v15, :cond_14

    iget v10, v13, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->flag:I

    iget v15, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->flag:I

    if-ne v10, v15, :cond_14

    iget v10, v13, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->graphicsId:I

    iget v13, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->graphicsId:I

    if-eq v10, v13, :cond_12

    goto :goto_8

    .line 602
    :cond_12
    iget v10, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->frameKey:I

    if-ltz v10, :cond_15

    iget-wide v0, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->stableSince:J

    sub-long v0, v6, v0

    const-wide/16 v18, 0x15e

    cmp-long v0, v0, v18

    if-ltz v0, :cond_15

    sub-long v0, v6, v8

    const-wide/16 v18, 0x1388

    cmp-long v0, v0, v18

    if-ltz v0, :cond_15

    iget v0, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->frameKey:I

    .line 605
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 606
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 605
    invoke-virtual {v0, v1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 606
    move/from16 v11, v16

    goto :goto_9

    .line 599
    :cond_13
    move-object/from16 v17, v10

    .line 601
    :cond_14
    :goto_8
    move/from16 v11, v16

    .line 607
    :cond_15
    :goto_9
    const/16 v15, 0x3b

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v10, v17

    goto :goto_7

    .line 608
    :cond_16
    invoke-interface {v3, v4}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 609
    if-eqz v11, :cond_19

    .line 610
    move-object/from16 v0, p0

    invoke-direct {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->scheduleActorSave(ILjava/util/Map;)V

    .line 611
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_18

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 612
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->frameKey:I

    if-ltz v4, :cond_17

    .line 613
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->frameKey:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v5, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 612
    :cond_17
    goto :goto_a

    .line 614
    :cond_18
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->lastActorSaveTimes:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b

    .line 609
    :cond_19
    move-object/from16 v0, p0

    .line 618
    :cond_1a
    :goto_b
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 619
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 620
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Canvas;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v10

    .line 621
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->topology:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

    move/from16 v11, v27

    move/from16 v12, v28

    invoke-virtual {v2, v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->component(II)Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_1b
    :goto_c
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    .line 622
    iget v2, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    if-ne v2, v11, :cond_1c

    iget v2, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    if-eq v2, v12, :cond_1b

    :cond_1c
    iget v2, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->left:I

    add-int/lit16 v3, v3, 0xa0

    if-ge v2, v3, :cond_2b

    iget v2, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->top:I

    add-int/lit8 v3, v3, 0x60

    if-ge v2, v3, :cond_2b

    iget v2, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget v3, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->width:I

    add-int/2addr v2, v3

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->left:I

    if-le v2, v3, :cond_2b

    iget v2, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget v3, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->height:I

    add-int/2addr v2, v3

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->top:I

    if-gt v2, v3, :cond_1d

    .line 626
    goto :goto_c

    .line 627
    :cond_1d
    iget v2, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    iget v3, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result v2

    .line 628
    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->loadRememberedActors(I)V

    .line 629
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->objectEvents:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    .line 630
    if-nez v3, :cond_1e

    goto :goto_c

    .line 631
    :cond_1e
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->visitedActors:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Ljava/util/Map;

    .line 632
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :cond_1f
    :goto_d
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 633
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;

    .line 634
    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->graphicsId:I

    const/16 v9, 0x3b

    if-eq v4, v9, :cond_29

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->flag:I

    if-lez v4, :cond_20

    move-object/from16 v8, p3

    if-eqz v8, :cond_1f

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->flag:I

    .line 635
    invoke-virtual {v8, v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;->isSet(I)Z

    move-result v4

    if-eqz v4, :cond_21

    goto :goto_d

    .line 634
    :cond_20
    move-object/from16 v8, p3

    .line 636
    :cond_21
    if-nez v15, :cond_22

    const/4 v2, 0x0

    goto :goto_e

    :cond_22
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v15, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;

    .line 639
    :goto_e
    if-eqz v2, :cond_23

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_23

    .line 640
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->x:I

    .line 641
    iget v5, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->y:I

    goto :goto_f

    .line 646
    :cond_23
    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->x:I

    .line 647
    iget v5, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->y:I

    .line 649
    :goto_f
    iget v6, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->left:I

    sub-int/2addr v6, v7

    add-int/2addr v6, v4

    int-to-float v6, v6

    const/high16 v7, 0x3f000000    # 0.5f

    add-float/2addr v6, v7

    const/high16 v7, 0x41800000    # 16.0f

    mul-float/2addr v6, v7

    mul-float v6, v6, p8

    add-float v6, p6, v6

    .line 650
    iget v9, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->top:I

    sub-int/2addr v9, v7

    add-int/2addr v9, v5

    int-to-float v7, v9

    const/high16 v9, 0x3f800000    # 1.0f

    add-float/2addr v7, v9

    const/high16 v9, 0x41800000    # 16.0f

    mul-float/2addr v7, v9

    mul-float v7, v7, p8

    add-float v7, p7, v7

    .line 651
    const/high16 v9, 0x43000000    # 128.0f

    mul-float v9, v9, p8

    .line 652
    iget v8, v10, Landroid/graphics/Rect;->left:I

    int-to-float v8, v8

    sub-float/2addr v8, v9

    cmpg-float v8, v6, v8

    if-ltz v8, :cond_28

    iget v8, v10, Landroid/graphics/Rect;->right:I

    int-to-float v8, v8

    add-float/2addr v8, v9

    cmpl-float v6, v6, v8

    if-gtz v6, :cond_28

    iget v6, v10, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    sub-float/2addr v6, v9

    cmpg-float v6, v7, v6

    if-ltz v6, :cond_28

    iget v6, v10, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v6

    add-float/2addr v6, v9

    cmpl-float v6, v7, v6

    if-lez v6, :cond_24

    .line 653
    goto/16 :goto_d

    .line 654
    :cond_24
    iget v6, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    add-int/2addr v6, v4

    iget v7, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    add-int/2addr v7, v5

    move-object/from16 v9, v25

    invoke-direct {v0, v14, v9, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->visibleFrom(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Z

    move-result v6

    if-nez v6, :cond_25

    move-object/from16 v25, v9

    goto/16 :goto_d

    .line 655
    :cond_25
    if-eqz v2, :cond_26

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v6

    if-nez v6, :cond_26

    .line 656
    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->bitmap:Landroid/graphics/Bitmap;

    goto :goto_10

    :cond_26
    iget v2, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->graphicsId:I

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->nativeActorBitmap(I)Landroid/graphics/Bitmap;

    move-result-object v2

    :goto_10
    move-object v6, v2

    .line 657
    if-nez v6, :cond_27

    move-object/from16 v25, v9

    goto/16 :goto_d

    .line 658
    :cond_27
    iget v2, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->left:I

    sub-int/2addr v2, v3

    add-int v7, v2, v4

    iget v2, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->top:I

    sub-int/2addr v2, v3

    add-int v8, v2, v5

    move-object/from16 v2, p2

    move-object v3, v1

    move-object v4, v6

    move v5, v7

    move v6, v8

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v17, v9

    const/16 v18, 0x3b

    move/from16 v9, p8

    invoke-static/range {v2 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->drawActor(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;IIFFF)V

    .line 660
    move-object/from16 v25, v17

    goto/16 :goto_d

    .line 652
    :cond_28
    move-object/from16 v17, v25

    const/16 v18, 0x3b

    goto/16 :goto_d

    .line 634
    :cond_29
    move/from16 v18, v9

    move-object/from16 v17, v25

    goto/16 :goto_d

    .line 661
    :cond_2a
    move-object/from16 v17, v25

    const/16 v18, 0x3b

    goto/16 :goto_c

    .line 622
    :cond_2b
    move-object/from16 v17, v25

    const/16 v18, 0x3b

    goto/16 :goto_c

    .line 662
    :cond_2c
    return-void

    .line 549
    :cond_2d
    :goto_11
    return-void
.end method

.method public static declared-synchronized frame(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;IIII)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;
    .locals 4

    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    monitor-enter v0

    .line 301
    :try_start_0
    const-string v1, "pokemon_team_rocket_edition_dragonsden"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez p2, :cond_0

    monitor-exit v0

    return-object v1

    .line 303
    :cond_0
    :try_start_1
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->activeMemoryScope:Ljava/lang/String;

    .line 304
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->instance:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    if-eqz v2, :cond_1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->instance:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->pack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    if-ne v2, p1, :cond_1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->instance:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->memoryScope:Ljava/lang/String;

    .line 305
    invoke-static {v2, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 306
    :cond_1
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->instance:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    .line 307
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    invoke-direct {v3, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;-><init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;)V

    .line 308
    if-eqz v2, :cond_2

    iget-object p0, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->pack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    if-ne p0, p1, :cond_2

    .line 309
    iget-object p0, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iput-object p0, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    .line 310
    iget-object p0, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->spareWindowBitmap:Landroid/graphics/Bitmap;

    iput-object p0, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->spareWindowBitmap:Landroid/graphics/Bitmap;

    .line 311
    iget-object p0, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->mapCache:Ljava/util/LinkedHashMap;

    iget-object p1, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->mapCache:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->putAll(Ljava/util/Map;)V

    .line 312
    iget-wide p0, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->cachedMapBytes:J

    iput-wide p0, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->cachedMapBytes:J

    .line 314
    :cond_2
    sput-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->instance:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    .line 316
    :cond_3
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->instance:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    invoke-direct {p0, p3, p4, p5, p6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->getFrame(IIII)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;

    move-result-object p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object p0

    .line 319
    :catch_0
    move-exception p0

    .line 321
    :try_start_2
    sput-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->instance:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 322
    monitor-exit v0

    return-object v1

    .line 317
    :catch_1
    move-exception p0

    goto :goto_0

    :catch_2
    move-exception p0

    goto :goto_0

    :catch_3
    move-exception p0

    .line 318
    :goto_0
    monitor-exit v0

    return-object v1

    .line 300
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private getFrame(IIII)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 327
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->topology:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

    invoke-virtual {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placement(II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    move-result-object v0

    .line 328
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 331
    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->topology:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

    invoke-virtual {v2, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->component(II)Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_1

    return-object v1

    .line 332
    :cond_1
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    add-int/2addr v2, p3

    .line 333
    iget p3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    add-int/2addr p3, p4

    .line 334
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    if-eqz p4, :cond_6

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget p4, p4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->component:I

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->component:I

    if-eq p4, v3, :cond_2

    goto :goto_0

    .line 339
    :cond_2
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget p4, p4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->left:I

    const/16 v3, 0xa0

    const/16 v4, 0x20

    invoke-static {p4, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoAtlasWindowPosition;->follow(IIII)I

    move-result p4

    .line 341
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->top:I

    const/16 v3, 0x60

    const/16 v4, 0x18

    invoke-static {v2, p3, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoAtlasWindowPosition;->follow(IIII)I

    move-result p3

    .line 343
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->activeKey:I

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result v3

    if-ne v2, v3, :cond_4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->left:I

    if-ne p4, v2, :cond_3

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->top:I

    if-eq p3, v2, :cond_4

    .line 345
    :cond_3
    invoke-direct {p0, v0, p4, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->renderShifted(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    goto :goto_1

    .line 346
    :cond_4
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->left:I

    if-ne p4, v2, :cond_5

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->top:I

    if-ne p3, v2, :cond_5

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->activeKey:I

    .line 347
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result p1

    if-eq v2, p1, :cond_7

    .line 349
    :cond_5
    invoke-direct {p0, v0, p4, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->render(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    goto :goto_1

    .line 335
    :cond_6
    :goto_0
    add-int/lit8 v2, v2, -0x50

    .line 336
    add-int/lit8 p3, p3, -0x30

    .line 337
    invoke-direct {p0, v0, v2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->render(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    .line 338
    nop

    .line 352
    :cond_7
    :goto_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    if-nez p1, :cond_8

    return-object v1

    .line 353
    :cond_8
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->bitmap:Landroid/graphics/Bitmap;

    iget p3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget p4, p4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->left:I

    sub-int/2addr p3, p4

    iget p4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->top:I

    sub-int/2addr p4, v0

    invoke-direct {p1, p0, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;Landroid/graphics/Bitmap;II)V

    return-object p1
.end method

.method private static inside(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Z
    .locals 2

    .line 776
    if-eqz p0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->width:I

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    if-lt p2, p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->height:I

    add-int/2addr p1, p0

    if-ge p2, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private itemSetting(Ljava/lang/String;)Z
    .locals 7

    .line 477
    const/4 v0, 0x1

    :try_start_0
    const-string v1, "com.chimeragaming.pixelnavigator.PixelNavigatorSettings"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 478
    const-string v2, "INSTANCE"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 479
    const-string v3, "boolean"

    const-class v4, Landroid/content/Context;

    const-class v5, Ljava/lang/String;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5, v6}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->context:Landroid/content/Context;

    .line 480
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    filled-new-array {v3, p1, v4}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    .line 479
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    .line 481
    :catch_0
    move-exception p1

    .line 482
    return v0
.end method

.method static synthetic lambda$drawVisitedActors$1(Ljava/lang/Integer;)Ljava/util/Map;
    .locals 0

    .line 590
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$drawVisitedActors$2(Ljava/lang/Integer;)Ljava/util/Map;
    .locals 0

    .line 593
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$readItemBalls$4(Ljava/lang/Integer;)Ljava/util/Map;
    .locals 0

    .line 928
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 57
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "TRE actor memory"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 58
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 59
    return-object v0
.end method

.method private loadRememberedActors(I)V
    .locals 21

    .line 670
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->loadedActorMaps:Ljava/util/Set;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->actorMemoryFolder:Ljava/io/File;

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 671
    :cond_0
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->objectEvents:Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 672
    if-eqz v0, :cond_b

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_4

    .line 673
    :cond_1
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->topology:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

    ushr-int/lit8 v3, p1, 0x10

    const v4, 0xffff

    and-int v4, p1, v4

    invoke-virtual {v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placement(II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    move-result-object v2

    .line 674
    if-nez v2, :cond_2

    return-void

    .line 675
    :cond_2
    :try_start_0
    new-instance v3, Landroid/util/AtomicFile;

    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->actorMemoryFile(I)Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    invoke-virtual {v3}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 676
    :try_start_1
    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore;->read(Ljava/io/InputStream;)Ljava/util/List;

    move-result-object v4

    .line 677
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 678
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;

    .line 679
    iget v7, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->localId:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;

    .line 680
    if-eqz v7, :cond_3

    iget v8, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->graphicsId:I

    const/16 v9, 0x3b

    if-eq v8, v9, :cond_3

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->flag:I

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->flag:I

    if-ne v7, v8, :cond_3

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->x:I

    const/4 v8, -0x2

    if-lt v7, v8, :cond_3

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->y:I

    if-lt v7, v8, :cond_3

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->x:I

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->width:I

    add-int/lit8 v8, v8, 0x2

    if-gt v7, v8, :cond_3

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->y:I

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->height:I

    add-int/lit8 v8, v8, 0x2

    if-le v7, v8, :cond_4

    .line 682
    goto :goto_0

    .line 683
    :cond_4
    new-instance v7, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v7}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 684
    const/4 v8, 0x1

    iput-boolean v8, v7, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 685
    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->png:[B

    iget-object v10, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->png:[B

    array-length v10, v10

    const/4 v11, 0x0

    invoke-static {v9, v11, v10, v7}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 686
    iget v9, v7, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lt v9, v8, :cond_3

    iget v9, v7, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lt v9, v8, :cond_3

    iget v8, v7, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const/16 v9, 0x80

    if-gt v8, v9, :cond_3

    iget v7, v7, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-le v7, v9, :cond_5

    .line 687
    goto :goto_0

    .line 688
    :cond_5
    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->png:[B

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->png:[B

    array-length v8, v8

    invoke-static {v7, v11, v8}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v13

    .line 689
    if-eqz v13, :cond_6

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->localId:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;

    iget v14, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->x:I

    iget v15, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->y:I

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->flag:I

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;->graphicsId:I

    .line 691
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v19

    const/16 v18, -0x1

    move-object v12, v8

    move/from16 v16, v9

    move/from16 v17, v6

    invoke-direct/range {v12 .. v20}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;-><init>(Landroid/graphics/Bitmap;IIIIIJ)V

    .line 689
    invoke-interface {v5, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 692
    :cond_6
    goto/16 :goto_0

    .line 693
    :cond_7
    invoke-interface {v5}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->visitedActors:Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 694
    :cond_8
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->pendingActorLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->savedActorMaps:Ljava/util/Set;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 695
    if-eqz v3, :cond_a

    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_2

    .line 694
    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 675
    :catchall_1
    move-exception v0

    move-object v2, v0

    if-eqz v3, :cond_9

    :try_start_6
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object v3, v0

    :try_start_7
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_1
    throw v2
    :try_end_7
    .catch Ljava/io/FileNotFoundException; {:try_start_7 .. :try_end_7} :catch_3
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_7 .. :try_end_7} :catch_0

    .line 699
    :catch_0
    move-exception v0

    goto :goto_3

    .line 697
    :catch_1
    move-exception v0

    goto :goto_2

    :catch_2
    move-exception v0

    goto :goto_2

    .line 695
    :catch_3
    move-exception v0

    .line 701
    :cond_a
    :goto_2
    nop

    .line 702
    :goto_3
    return-void

    .line 672
    :cond_b
    :goto_4
    return-void

    .line 670
    :cond_c
    :goto_5
    return-void
.end method

.method private mapBitmap(II)Landroid/graphics/Bitmap;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 889
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result v0

    .line 890
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->mapCache:Ljava/util/LinkedHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 891
    if-eqz v1, :cond_0

    return-object v1

    .line 892
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "maps/map_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ".png"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 894
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->mapBitmapForPath(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 895
    if-eqz p1, :cond_1

    .line 896
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->mapCache:Ljava/util/LinkedHashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 897
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->cachedMapBytes:J

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result p2

    int-to-long v2, p2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->cachedMapBytes:J

    .line 898
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->mapCache:Ljava/util/LinkedHashMap;

    invoke-virtual {p2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 899
    :goto_0
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->cachedMapBytes:J

    const-wide/32 v2, 0x2000000

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->mapCache:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    .line 900
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 901
    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->cachedMapBytes:J

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result v0

    int-to-long v3, v0

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->cachedMapBytes:J

    .line 902
    invoke-interface {p2}, Ljava/util/Iterator;->remove()V

    .line 903
    goto :goto_0

    .line 905
    :cond_1
    return-object p1
.end method

.method private mapBitmapForPath(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 910
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 911
    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 912
    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 911
    :cond_1
    return-object v0

    .line 910
    :catchall_0
    move-exception v0

    if-eqz p1, :cond_2

    :try_start_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v0
.end method

.method public static mergeRememberedActiveLocalIds(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/util/Set;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 500
    const-string v0, "pokemon_team_rocket_edition_dragonsden"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->instance:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->instance:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    if-nez p0, :cond_0

    goto :goto_1

    .line 502
    :cond_0
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result p0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result p0

    .line 503
    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->instance:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->activeKey:I

    if-eq p1, p0, :cond_1

    return-object p2

    .line 504
    :cond_1
    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->instance:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    invoke-direct {p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->loadRememberedActors(I)V

    .line 505
    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->instance:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->visitedActors:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    .line 506
    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    .line 507
    :cond_2
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemory;->hiddenStartIds(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 506
    :cond_3
    :goto_0
    return-object p2

    .line 501
    :cond_4
    :goto_1
    return-object p2
.end method

.method private nativeActorBitmap(I)Landroid/graphics/Bitmap;
    .locals 2

    .line 750
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->nativeActorArt:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->nativeActorArt:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    .line 751
    :cond_0
    nop

    .line 752
    if-ltz p1, :cond_1

    const/16 v0, 0x21d

    if-gt p1, v0, :cond_1

    .line 754
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "objects/sprites/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->mapBitmapForPath(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 757
    goto :goto_0

    .line 755
    :catch_0
    move-exception v0

    .line 759
    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->nativeActorArt:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 760
    return-object v0
.end method

.method private neighborItemTargets(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;II)Ljava/util/List;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;",
            "Ljava/util/List<",
            "*>;",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;",
            "II)",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 381
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    if-eqz v5, :cond_f

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->bitmap:Landroid/graphics/Bitmap;

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->access$100(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;)Landroid/graphics/Bitmap;

    move-result-object v6

    if-eq v5, v6, :cond_0

    goto/16 :goto_3

    .line 382
    :cond_0
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->topology:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

    invoke-virtual {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placement(II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    move-result-object v5

    .line 383
    if-nez v5, :cond_1

    return-object v1

    .line 384
    :cond_1
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 385
    if-eqz v1, :cond_2

    invoke-interface {v6, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 386
    :cond_2
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->topology:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

    invoke-virtual {v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->component(II)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    .line 387
    iget v8, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    if-ne v8, v3, :cond_3

    iget v8, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    if-ne v8, v4, :cond_3

    goto :goto_0

    .line 388
    :cond_3
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->itemBalls:Ljava/util/Map;

    iget v9, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    iget v10, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    .line 389
    const/16 v9, 0x60

    const/16 v10, 0xa0

    if-eqz v8, :cond_8

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_4
    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;

    .line 390
    iget v12, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->itemId:I

    if-lez v12, :cond_4

    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->name:Ljava/lang/String;

    if-eqz v12, :cond_4

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->flag:I

    invoke-virtual {v2, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;->isSet(I)Z

    move-result v12

    if-eqz v12, :cond_5

    goto :goto_1

    .line 391
    :cond_5
    iget v12, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->left:I

    sub-int/2addr v12, v13

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->x:I

    add-int/2addr v12, v13

    .line 392
    iget v13, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v14, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->top:I

    sub-int/2addr v13, v14

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->y:I

    add-int/2addr v13, v14

    .line 393
    if-ltz v12, :cond_4

    if-ge v12, v10, :cond_4

    if-ltz v13, :cond_4

    if-lt v13, v9, :cond_6

    goto :goto_1

    .line 394
    :cond_6
    iget v12, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->x:I

    add-int/2addr v12, v13

    iget v13, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->y:I

    add-int/2addr v13, v14

    invoke-direct {v0, v7, v5, v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->visibleFrom(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Z

    move-result v12

    if-nez v12, :cond_7

    goto :goto_1

    .line 395
    :cond_7
    new-instance v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemTarget;

    iget v13, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget v14, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    sub-int/2addr v13, v14

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->x:I

    add-int/2addr v14, v13

    iget v13, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget v15, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    sub-int/2addr v13, v15

    iget v15, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->y:I

    add-int/2addr v15, v13

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->itemId:I

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->name:Ljava/lang/String;

    const-string v18, "pickup"

    move/from16 v16, v13

    move-object v13, v12

    move-object/from16 v17, v11

    invoke-direct/range {v13 .. v18}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemTarget;-><init>(IIILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 397
    goto :goto_1

    .line 398
    :cond_8
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->hiddenItems:Ljava/util/Map;

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    iget v12, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v8, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    .line 399
    if-eqz v8, :cond_d

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_9
    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;

    .line 400
    iget v12, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->flag:I

    invoke-virtual {v2, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;->isSet(I)Z

    move-result v12

    if-eqz v12, :cond_a

    goto :goto_2

    .line 401
    :cond_a
    iget v12, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->left:I

    sub-int/2addr v12, v13

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->x:I

    add-int/2addr v12, v13

    .line 402
    iget v13, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v14, v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->top:I

    sub-int/2addr v13, v14

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->y:I

    add-int/2addr v13, v14

    .line 403
    if-ltz v12, :cond_9

    if-ge v12, v10, :cond_9

    if-ltz v13, :cond_9

    if-lt v13, v9, :cond_b

    goto :goto_2

    .line 404
    :cond_b
    iget v12, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->x:I

    add-int/2addr v12, v13

    iget v13, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->y:I

    add-int/2addr v13, v14

    invoke-direct {v0, v7, v5, v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->visibleFrom(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Z

    move-result v12

    if-nez v12, :cond_c

    goto :goto_2

    .line 405
    :cond_c
    new-instance v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemTarget;

    iget v13, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    iget v14, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    sub-int/2addr v13, v14

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->x:I

    add-int/2addr v14, v13

    iget v13, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    iget v15, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    sub-int/2addr v13, v15

    iget v15, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->y:I

    add-int/2addr v15, v13

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->itemId:I

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->name:Ljava/lang/String;

    const-string v18, "hidden"

    move/from16 v16, v13

    move-object v13, v12

    move-object/from16 v17, v11

    invoke-direct/range {v13 .. v18}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemTarget;-><init>(IIILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 407
    goto :goto_2

    .line 408
    :cond_d
    goto/16 :goto_0

    .line 409
    :cond_e
    return-object v6

    .line 381
    :cond_f
    :goto_3
    return-object v1
.end method

.method private open(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 5

    .line 1022
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->pack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "games/pokemon_team_rocket_edition_dragonsden/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, p1, v3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method private static parseMap(Ljava/lang/String;)[I
    .locals 3

    .line 1027
    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 1028
    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    .line 1029
    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v0, v1

    .line 1030
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    filled-new-array {v2, p0}, [I

    move-result-object p0

    .line 1029
    return-object p0

    .line 1028
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid map key"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private readItemBalls()Ljava/util/Map;
    .locals 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;",
            ">;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 916
    move-object/from16 v0, p0

    const-string v1, "battle_dex/map_objects.json"

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->readJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 917
    const-string v2, "battle_dex/map_items.json"

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->readJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 918
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 919
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, "name"

    const-string v7, "itemId"

    const-string v8, "kind"

    const-string v10, "y"

    const-string v11, "x"

    if-eqz v5, :cond_6

    .line 920
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 921
    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->parseMap(Ljava/lang/String;)[I

    move-result-object v14

    .line 922
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v15

    .line 923
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 924
    const/4 v12, 0x0

    :goto_1
    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v12, v13, :cond_4

    .line 925
    invoke-virtual {v15, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 926
    move-object/from16 v18, v1

    const-string v1, "flag"

    move-object/from16 v25, v4

    invoke-virtual {v13, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 927
    move-object/from16 v26, v15

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->objectEvents:Ljava/util/Map;

    const/16 v17, 0x0

    aget v0, v14, v17

    move-object/from16 v27, v3

    const/16 v16, 0x1

    aget v3, v14, v16

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v15, v0, v3}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 929
    const-string v3, "localId"

    invoke-virtual {v13, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v15, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;

    .line 930
    invoke-virtual {v13, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v20

    invoke-virtual {v13, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v21

    .line 931
    move-object/from16 v28, v14

    const-string v14, "graphicsId"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v22

    .line 932
    move/from16 v29, v12

    const-string v12, "movementType"

    invoke-virtual {v13, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v23

    move-object/from16 v19, v15

    move/from16 v24, v4

    invoke-direct/range {v19 .. v24}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;-><init>(IIIII)V

    .line 929
    invoke-interface {v0, v3, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 933
    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/16 v3, 0x3b

    if-ne v0, v3, :cond_3

    if-lez v4, :cond_3

    .line 934
    invoke-virtual {v13, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 935
    invoke-virtual {v13, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 936
    nop

    .line 937
    nop

    .line 938
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    .line 939
    if-eqz v12, :cond_2

    const/4 v14, 0x0

    :goto_2
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v14, v15, :cond_2

    .line 940
    invoke-virtual {v12, v14}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    .line 941
    const-string v13, "pickup"

    move-object/from16 v30, v5

    invoke-virtual {v15, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v5, -0x1

    invoke-virtual {v15, v11, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    if-ne v13, v0, :cond_1

    .line 942
    invoke-virtual {v15, v10, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    if-ne v13, v3, :cond_0

    invoke-virtual {v15, v1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    if-ne v13, v4, :cond_0

    .line 943
    invoke-virtual {v15, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    .line 944
    const/4 v5, 0x0

    invoke-virtual {v15, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 945
    move/from16 v23, v1

    move-object/from16 v24, v5

    goto :goto_4

    .line 942
    :cond_0
    const/4 v5, 0x0

    goto :goto_3

    .line 941
    :cond_1
    const/4 v5, 0x0

    .line 939
    :goto_3
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v5, v30

    goto :goto_2

    :cond_2
    move-object/from16 v30, v5

    const/4 v5, 0x0

    .line 948
    move-object/from16 v24, v5

    const/16 v23, 0x0

    :goto_4
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;

    move-object/from16 v19, v1

    move/from16 v20, v0

    move/from16 v21, v3

    move/from16 v22, v4

    invoke-direct/range {v19 .. v24}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;-><init>(IIIILjava/lang/String;)V

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 933
    :cond_3
    move-object/from16 v30, v5

    .line 924
    :goto_5
    add-int/lit8 v12, v29, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v4, v25

    move-object/from16 v15, v26

    move-object/from16 v3, v27

    move-object/from16 v14, v28

    move-object/from16 v5, v30

    goto/16 :goto_1

    .line 951
    :cond_4
    move-object/from16 v18, v1

    move-object/from16 v27, v3

    move-object/from16 v25, v4

    move-object/from16 v28, v14

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    const/4 v0, 0x0

    aget v0, v28, v0

    const/4 v1, 0x1

    aget v1, v28, v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v1, v27

    invoke-interface {v1, v0, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_5
    move-object/from16 v1, v27

    .line 952
    :goto_6
    move-object/from16 v0, p0

    move-object v3, v1

    move-object/from16 v1, v18

    move-object/from16 v4, v25

    goto/16 :goto_0

    .line 953
    :cond_6
    move-object v1, v3

    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c

    .line 954
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 955
    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->parseMap(Ljava/lang/String;)[I

    move-result-object v4

    .line 956
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 957
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 958
    const/4 v9, 0x0

    :goto_8
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v9, v12, :cond_a

    .line 959
    invoke-virtual {v3, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 960
    const-string v13, "hidden"

    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_7

    const/4 v14, -0x1

    goto :goto_9

    .line 961
    :cond_7
    const-string v13, "hiddenId"

    const/4 v14, -0x1

    invoke-virtual {v12, v13, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    .line 962
    const/4 v15, 0x0

    invoke-virtual {v12, v7, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v22

    .line 963
    const-string v15, ""

    invoke-virtual {v12, v6, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    .line 964
    if-ltz v13, :cond_9

    const/16 v15, 0xff

    if-gt v13, v15, :cond_9

    if-lez v22, :cond_9

    invoke-virtual/range {v23 .. v23}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_8

    goto :goto_9

    .line 965
    :cond_8
    new-instance v15, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;

    invoke-virtual {v12, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v19

    invoke-virtual {v12, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v20

    add-int/lit16 v12, v13, 0x3e8

    move-object/from16 v18, v15

    move/from16 v21, v12

    invoke-direct/range {v18 .. v23}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;-><init>(IIIILjava/lang/String;)V

    invoke-interface {v5, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 958
    :cond_9
    :goto_9
    add-int/lit8 v9, v9, 0x1

    goto :goto_8

    .line 968
    :cond_a
    const/4 v14, -0x1

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b

    move-object/from16 v3, p0

    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->hiddenItems:Ljava/util/Map;

    const/4 v12, 0x0

    aget v13, v4, v12

    const/4 v15, 0x1

    aget v4, v4, v15

    invoke-static {v13, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v9, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_b
    move-object/from16 v3, p0

    const/4 v12, 0x0

    const/4 v15, 0x1

    .line 969
    :goto_a
    goto/16 :goto_7

    .line 970
    :cond_c
    move-object/from16 v3, p0

    return-object v1
.end method

.method private readJson(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 1011
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 1012
    if-eqz v0, :cond_2

    .line 1013
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1014
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 1016
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1017
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1018
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 1017
    :cond_1
    return-object v1

    .line 1011
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 1012
    :cond_2
    :try_start_1
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Missing TRE atlas "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1011
    :goto_1
    if-eqz v0, :cond_3

    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p1
.end method

.method private static readRomAnchor(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Ljava/lang/String;
    .locals 6

    .line 262
    const-string v0, "unavailable"

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 264
    :cond_0
    const-wide/32 v1, 0x8000000

    const/16 v3, 0x100

    :try_start_0
    invoke-virtual {p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    .line 265
    const-wide/32 v4, 0x8561520

    invoke-virtual {p0, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    .line 266
    const-wide/32 v4, 0x8c834f0

    invoke-virtual {p0, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object p0

    .line 267
    if-eqz v1, :cond_2

    array-length v4, v1

    if-ne v4, v3, :cond_2

    if-eqz v2, :cond_2

    array-length v4, v2

    if-ne v4, v3, :cond_2

    if-eqz p0, :cond_2

    array-length v4, p0

    if-eq v4, v3, :cond_1

    goto :goto_0

    .line 270
    :cond_1
    invoke-static {v1, v2, p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore;->verifiedTreRomAnchor([B[B[B)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 269
    :cond_2
    :goto_0
    return-object v0

    .line 272
    :catch_0
    move-exception p0

    .line 273
    return-object v0
.end method

.method private static readSaveIdentity(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Ljava/lang/String;
    .locals 13

    .line 278
    const-string v0, "unavailable"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return-object v1

    .line 280
    :cond_0
    const-wide/32 v2, 0x3005250

    const/4 v4, 0x4

    :try_start_0
    invoke-virtual {p0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v5

    .line 281
    if-eqz v5, :cond_6

    array-length v6, v5

    if-eq v6, v4, :cond_1

    goto :goto_2

    .line 282
    :cond_1
    const/4 v6, 0x0

    aget-byte v6, v5, v6

    int-to-long v6, v6

    const-wide/16 v8, 0xff

    and-long/2addr v6, v8

    const/4 v10, 0x1

    aget-byte v10, v5, v10

    int-to-long v10, v10

    and-long/2addr v10, v8

    const/16 v12, 0x8

    shl-long/2addr v10, v12

    or-long/2addr v6, v10

    const/4 v10, 0x2

    aget-byte v10, v5, v10

    int-to-long v10, v10

    and-long/2addr v10, v8

    const/16 v12, 0x10

    shl-long/2addr v10, v12

    or-long/2addr v6, v10

    const/4 v10, 0x3

    aget-byte v10, v5, v10

    int-to-long v10, v10

    and-long/2addr v8, v10

    const/16 v10, 0x18

    shl-long/2addr v8, v10

    or-long/2addr v6, v8

    .line 284
    const-wide/32 v8, 0x2000000

    cmp-long v8, v6, v8

    if-ltz v8, :cond_5

    const-wide/16 v8, 0x10

    add-long/2addr v8, v6

    const-wide/32 v10, 0x2040000

    cmp-long v8, v8, v10

    if-lez v8, :cond_2

    goto :goto_1

    .line 285
    :cond_2
    invoke-virtual {p0, v6, v7, v12}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    .line 286
    invoke-virtual {p0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object p0

    .line 287
    if-eqz v1, :cond_4

    array-length v2, v1

    if-ne v2, v12, :cond_4

    if-eqz p0, :cond_4

    array-length v2, p0

    if-ne v2, v4, :cond_4

    .line 289
    invoke-static {v5, p0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    .line 291
    :cond_3
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore;->saveIdentity([B)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 290
    :cond_4
    :goto_0
    return-object v0

    .line 284
    :cond_5
    :goto_1
    return-object v1

    .line 281
    :cond_6
    :goto_2
    return-object v0

    .line 292
    :catch_0
    move-exception p0

    .line 293
    return-object v0
.end method

.method private readTopology()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 974
    move-object/from16 v0, p0

    const-string v1, "battle_dex/map_dimensions.json"

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->readJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 975
    const-string v2, "battle_dex/map_connections.json"

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->readJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 976
    const-string v3, "battle_dex/map_warps.json"

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->readJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 977
    new-instance v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

    invoke-direct {v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;-><init>()V

    .line 978
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-eqz v5, :cond_0

    .line 979
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 980
    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->parseMap(Ljava/lang/String;)[I

    move-result-object v6

    .line 981
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 982
    aget v7, v6, v13

    aget v6, v6, v12

    invoke-virtual {v5, v13}, Lorg/json/JSONArray;->getInt(I)I

    move-result v8

    invoke-virtual {v5, v12}, Lorg/json/JSONArray;->getInt(I)I

    move-result v5

    invoke-virtual {v11, v7, v6, v8, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->addMap(IIII)V

    .line 983
    goto :goto_0

    .line 984
    :cond_0
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v14, "map"

    const-string v15, "group"

    if-eqz v4, :cond_2

    .line 985
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 986
    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->parseMap(Ljava/lang/String;)[I

    move-result-object v16

    .line 987
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 988
    move v9, v13

    :goto_2
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v9, v4, :cond_1

    .line 989
    invoke-virtual {v10, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 990
    aget v5, v16, v13

    aget v6, v16, v12

    const-string v7, "direction"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 991
    const-string v8, "offset"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v17

    .line 992
    invoke-virtual {v4, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v18

    .line 990
    move-object v4, v11

    move/from16 v19, v9

    move/from16 v9, v17

    move-object/from16 v17, v10

    move/from16 v10, v18

    invoke-virtual/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->addConnection(IILjava/lang/String;III)V

    .line 988
    add-int/lit8 v9, v19, 0x1

    move-object/from16 v10, v17

    goto :goto_2

    .line 994
    :cond_1
    goto :goto_1

    .line 995
    :cond_2
    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 996
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 997
    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->parseMap(Ljava/lang/String;)[I

    move-result-object v4

    .line 998
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 999
    move v5, v13

    :goto_4
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_4

    .line 1000
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 1001
    const-string v7, "dynamic"

    invoke-virtual {v6, v7, v13}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_3

    .line 1002
    aget v7, v4, v13

    aget v8, v4, v12

    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v11, v7, v8, v9, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->addWarp(IIII)V

    .line 999
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 1005
    :cond_4
    goto :goto_3

    .line 1006
    :cond_5
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->build()V

    .line 1007
    return-object v11
.end method

.method public static refreshSaveIdentity(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;II)V
    .locals 9

    .line 230
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result p1

    .line 231
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 232
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->IDENTITY_LOCK:Ljava/lang/Object;

    monitor-enter p2

    .line 233
    :try_start_0
    sget v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->checkedIdentityMap:I

    if-ne p1, v2, :cond_0

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->checkedIdentityClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    if-ne p0, v2, :cond_0

    sget-wide v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->nextIdentityCheck:J

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    .line 234
    monitor-exit p2

    return-void

    .line 235
    :cond_0
    sput p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->checkedIdentityMap:I

    .line 236
    sput-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->checkedIdentityClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 237
    const-wide/16 v2, 0x3e8

    add-long v4, v0, v2

    sput-wide v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->nextIdentityCheck:J

    .line 238
    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->checkedRomClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v4, 0xfa

    const/4 v6, 0x0

    if-ne p0, p1, :cond_1

    sget-wide v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->nextRomCheck:J

    cmp-long p1, v0, v7

    if-ltz p1, :cond_4

    .line 239
    :cond_1
    sput-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->checkedRomClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 240
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->readRomAnchor(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Ljava/lang/String;

    move-result-object p1

    .line 241
    const-string v7, "unavailable"

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 242
    sput-object v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->verifiedRomAnchor:Ljava/lang/String;

    .line 243
    add-long v2, v0, v4

    sput-wide v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->nextRomCheck:J

    goto :goto_1

    .line 245
    :cond_2
    sput-object p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->verifiedRomAnchor:Ljava/lang/String;

    .line 246
    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const-wide/16 v2, 0x1388

    :goto_0
    add-long/2addr v2, v0

    sput-wide v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->nextRomCheck:J

    .line 249
    :cond_4
    :goto_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->readSaveIdentity(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Ljava/lang/String;

    move-result-object p0

    .line 250
    const-string p1, "unavailable"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 251
    sput-object v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->activeMemoryScope:Ljava/lang/String;

    .line 252
    add-long/2addr v0, v4

    sput-wide v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->nextIdentityCheck:J

    .line 253
    monitor-exit p2

    return-void

    .line 255
    :cond_5
    const-string p1, "pokemon_team_rocket_edition_dragonsden"

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->verifiedRomAnchor:Ljava/lang/String;

    invoke-static {p1, v2, v6, p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore;->scopeKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->activeMemoryScope:Ljava/lang/String;

    .line 257
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->activeMemoryScope:Ljava/lang/String;

    if-nez p0, :cond_6

    add-long/2addr v0, v4

    sput-wide v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->nextIdentityCheck:J

    .line 258
    :cond_6
    monitor-exit p2

    .line 259
    return-void

    .line 258
    :catchall_0
    move-exception p0

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static rememberAndDrawVisitedActors(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;FFF)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;",
            "Landroid/graphics/Canvas;",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
            "FFF)V"
        }
    .end annotation

    .line 492
    if-eqz p0, :cond_1

    if-eqz p4, :cond_1

    if-eqz p3, :cond_1

    const/4 v0, 0x0

    cmpg-float v0, p7, v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 493
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;->access$000(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;

    move-result-object v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    move v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->drawVisitedActors(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$Frame;Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;FFF)V

    .line 495
    return-void

    .line 492
    :cond_1
    :goto_0
    return-void
.end method

.method private render(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 797
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->renderBuffer()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 798
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 799
    const/16 v2, 0x8

    const/16 v3, 0x14

    const/4 v4, 0x0

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 800
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8}, Landroid/graphics/Paint;-><init>()V

    .line 801
    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 802
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->topology:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    iget v4, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    .line 803
    invoke-virtual {v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->component(II)Ljava/util/Collection;

    move-result-object v2

    .line 804
    nop

    .line 805
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    .line 806
    iget v2, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    if-ne v2, v3, :cond_0

    iget v2, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    if-ne v2, v3, :cond_0

    goto :goto_0

    .line 807
    :cond_0
    move-object v2, p0

    move-object v3, v0

    move-object v4, v8

    move v6, p2

    move v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->drawMap(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Z

    .line 808
    goto :goto_0

    .line 811
    :cond_1
    move-object v2, p0

    move-object v3, v0

    move-object v4, v8

    move-object v5, p1

    move v6, p2

    move v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->drawMap(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Z

    move-result v0

    .line 812
    const/4 v2, 0x0

    if-nez v0, :cond_2

    return-object v2

    .line 813
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->bitmap:Landroid/graphics/Bitmap;

    :goto_1
    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->spareWindowBitmap:Landroid/graphics/Bitmap;

    .line 814
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->component:I

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    .line 815
    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result v3

    move-object v0, v6

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;-><init>(Landroid/graphics/Bitmap;IIII)V

    .line 814
    return-object v6
.end method

.method private renderBuffer()Landroid/graphics/Bitmap;
    .locals 3

    .line 819
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->spareWindowBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->spareWindowBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->spareWindowBitmap:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->bitmap:Landroid/graphics/Bitmap;

    if-eq v0, v1, :cond_1

    .line 821
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->spareWindowBitmap:Landroid/graphics/Bitmap;

    return-object v0

    .line 822
    :cond_1
    const/16 v0, 0x600

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0xa00

    invoke-static {v2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private renderShifted(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 829
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    iget-object v12, v10, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->window:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    .line 830
    iget v0, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->left:I

    sub-int v0, p2, v0

    .line 831
    iget v1, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->top:I

    sub-int v13, p3, v1

    .line 832
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v2, 0xa0

    if-ge v1, v2, :cond_5

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v14, 0x60

    if-lt v1, v14, :cond_0

    goto/16 :goto_2

    .line 835
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->renderBuffer()Landroid/graphics/Bitmap;

    move-result-object v15

    .line 836
    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v15}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 837
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8}, Landroid/graphics/Paint;-><init>()V

    .line 838
    const/4 v1, 0x0

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 839
    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->bitmap:Landroid/graphics/Bitmap;

    neg-int v7, v0

    int-to-float v3, v7

    const/high16 v4, 0x41800000    # 16.0f

    mul-float/2addr v3, v4

    neg-int v6, v13

    int-to-float v5, v6

    mul-float/2addr v5, v4

    invoke-virtual {v9, v1, v3, v5, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 840
    if-lez v0, :cond_1

    .line 841
    rsub-int v7, v0, 0xa0

    const/16 v16, 0xa0

    const/16 v17, 0x60

    const/16 v18, 0x0

    move-object/from16 v0, p0

    move-object v1, v9

    move-object v2, v8

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v19, v6

    move v6, v7

    move/from16 v7, v18

    move-object/from16 v18, v8

    move/from16 v8, v16

    move-object/from16 v16, v9

    move/from16 v9, v17

    invoke-direct/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->drawExposedStrip(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;IIIIII)V

    goto :goto_0

    .line 843
    :cond_1
    move/from16 v19, v6

    move-object/from16 v18, v8

    move-object/from16 v16, v9

    if-gez v0, :cond_2

    .line 844
    const/4 v8, 0x0

    const/16 v9, 0x60

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move-object/from16 v2, v18

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v17, v7

    move v7, v8

    move/from16 v8, v17

    invoke-direct/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->drawExposedStrip(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;IIIIII)V

    .line 847
    :cond_2
    :goto_0
    if-lez v13, :cond_3

    .line 848
    rsub-int/lit8 v7, v13, 0x60

    const/16 v8, 0xa0

    const/16 v9, 0x60

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move-object/from16 v2, v18

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    invoke-direct/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->drawExposedStrip(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;IIIIII)V

    goto :goto_1

    .line 850
    :cond_3
    if-gez v13, :cond_4

    .line 851
    const/4 v7, 0x0

    const/16 v8, 0xa0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move-object/from16 v2, v18

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v9, v19

    invoke-direct/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->drawExposedStrip(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;IIIIII)V

    .line 854
    :cond_4
    :goto_1
    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->bitmap:Landroid/graphics/Bitmap;

    iput-object v0, v10, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->spareWindowBitmap:Landroid/graphics/Bitmap;

    .line 855
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->component:I

    iget v1, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    iget v2, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    .line 856
    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result v4

    move-object v1, v0

    move-object v2, v15

    move/from16 v5, p2

    move/from16 v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;-><init>(Landroid/graphics/Bitmap;IIII)V

    .line 855
    return-object v0

    .line 833
    :cond_5
    :goto_2
    invoke-direct/range {p0 .. p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->render(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;

    move-result-object v0

    return-object v0
.end method

.method private scheduleActorSave(ILjava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;",
            ">;)V"
        }
    .end annotation

    .line 705
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->actorMemoryFolder:Ljava/io/File;

    if-eqz v0, :cond_3

    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 706
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->pendingActorLock:Ljava/lang/Object;

    monitor-enter v0

    .line 707
    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->pendingActorWrites:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, p2}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 708
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->scheduledActorWrites:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    monitor-exit v0

    return-void

    .line 709
    :cond_1
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->savedActorMaps:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    const-wide/16 v1, 0x15e

    goto :goto_0

    :cond_2
    const-wide/16 v1, 0x0

    .line 710
    :goto_0
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->ACTOR_WRITER:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;I)V

    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p2, v3, v1, v2, p1}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 711
    monitor-exit v0

    .line 712
    return-void

    .line 711
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 705
    :cond_3
    :goto_1
    return-void
.end method

.method private showHiddenItems()Z
    .locals 1

    .line 472
    const-string v0, "show_hidden_items"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->itemSetting(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private showPickupItems()Z
    .locals 1

    .line 468
    const-string v0, "show_pickup_items"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->itemSetting(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private visibleFrom(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Z
    .locals 3

    .line 782
    const/4 v0, 0x0

    if-eqz p2, :cond_4

    invoke-static {p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->inside(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 784
    :cond_0
    nop

    .line 785
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->topology:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->group:I

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->map:I

    invoke-virtual {v1, v2, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->component(II)Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move v1, v0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    .line 786
    if-ne v2, p1, :cond_1

    .line 787
    const/4 v1, 0x1

    goto :goto_1

    .line 788
    :cond_1
    if-eqz v1, :cond_2

    invoke-static {v2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->inside(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;II)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 789
    return v0

    .line 791
    :cond_2
    :goto_1
    goto :goto_0

    .line 792
    :cond_3
    return v1

    .line 782
    :cond_4
    :goto_2
    return v0
.end method

.method private writeActorMap(I)V
    .locals 13

    .line 716
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->pendingActorLock:Ljava/lang/Object;

    monitor-enter v0

    .line 717
    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->pendingActorWrites:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 718
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->scheduledActorWrites:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 719
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 720
    if-eqz v1, :cond_8

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->actorMemoryFolder:Ljava/io/File;

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 721
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 722
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 723
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;

    .line 724
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->bitmap:Landroid/graphics/Bitmap;

    .line 725
    if-eqz v4, :cond_1

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    const/16 v6, 0x80

    if-gt v5, v6, :cond_1

    .line 726
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-le v5, v6, :cond_2

    goto :goto_0

    .line 727
    :cond_2
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 729
    :try_start_1
    sget-object v6, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v7, 0x64

    invoke-virtual {v4, v6, v7, v5}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_0

    .line 730
    :cond_3
    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iget v8, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->graphicsId:I

    iget v9, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->x:I

    iget v10, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->y:I

    iget v11, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->flag:I

    .line 731
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v12

    move-object v6, v4

    invoke-direct/range {v6 .. v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore$Actor;-><init>(IIIII[B)V

    .line 730
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 734
    goto :goto_1

    .line 732
    :catch_0
    move-exception v2

    .line 735
    :goto_1
    goto :goto_0

    .line 736
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->actorMemoryFolder:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->actorMemoryFolder:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_4

    .line 737
    :cond_5
    new-instance v1, Landroid/util/AtomicFile;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->actorMemoryFile(I)Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 738
    nop

    .line 740
    const/4 v2, 0x0

    :try_start_2
    invoke-virtual {v1}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v2

    .line 741
    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoActorMemoryStore;->write(Ljava/io/OutputStream;Ljava/util/Collection;)V

    .line 742
    invoke-virtual {v1, v2}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V

    .line 743
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->pendingActorLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    :try_start_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->savedActorMaps:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v3, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    .line 746
    goto :goto_3

    .line 743
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1

    .line 744
    :catch_1
    move-exception p1

    goto :goto_2

    :catch_2
    move-exception p1

    .line 745
    :goto_2
    if-eqz v2, :cond_6

    invoke-virtual {v1, v2}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 747
    :cond_6
    :goto_3
    return-void

    .line 736
    :cond_7
    :goto_4
    return-void

    .line 720
    :cond_8
    :goto_5
    return-void

    .line 719
    :catchall_1
    move-exception p1

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p1
.end method


# virtual methods
.method synthetic lambda$scheduleActorSave$3$com-chimeragaming-pixelnavigator-ui-TreJohtoMapAtlas(I)V
    .locals 0

    .line 710
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;->writeActorMap(I)V

    return-void
.end method
