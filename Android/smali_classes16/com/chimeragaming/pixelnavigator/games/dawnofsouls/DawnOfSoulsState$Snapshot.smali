.class public final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;
.super Ljava/lang/Object;
.source "DawnOfSoulsState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final actorModeMask:I

.field public final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final alternateTerrain:Z

.field public final capturedAtNanos:J

.field public final chestFlags:[B

.field public final chestsVisible:Z

.field public final doorTiles:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final eventFlags:[B

.field public final gamePart:I

.field public final height:I

.field public final layoutAddress:J

.field public final layoutBuffer:J

.field public final mapId:I

.field public final objectPalette:[B

.field public final objectPriority:I

.field public final openDoorOtherX:I

.field public final openDoorOtherY:I

.field public final openDoorX:I

.field public final openDoorY:I

.field public final player:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

.field public final playerDirection:I

.field public final playerX:I

.field public final playerY:I

.field public final rootAddress:J

.field public final socCollectedMask:I

.field public final socDungeon:I

.field public final socFloor:I

.field public final socPresenceMask:I

.field public final socValid:Z

.field public final tilesetId:I

.field public final width:I

.field public final worldVariant:I


# direct methods
.method private constructor <init>(IIIIIIIJJLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[B[BILjava/util/Map;J)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIIIIJJ",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;",
            "[B[BI",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;J)V"
        }
    .end annotation

    .line 306
    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 307
    const/4 v1, 0x0

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->objectPriority:I

    move-object/from16 v2, p15

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->objectPalette:[B

    move/from16 v2, p16

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->worldVariant:I

    new-instance v2, Ljava/util/LinkedHashMap;

    move-object/from16 v3, p17

    invoke-direct {v2, v3}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    invoke-static {v2}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->doorTiles:Ljava/util/Map;

    const/4 v2, 0x2

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->gamePart:I

    move v2, p1

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->mapId:I

    move v2, p2

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->width:I

    move v2, p3

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->height:I

    move v2, p4

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->tilesetId:I

    .line 308
    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->alternateTerrain:Z

    move v2, p5

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->playerX:I

    move v2, p6

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->playerY:I

    move v2, p7

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->playerDirection:I

    .line 309
    move-wide v2, p8

    iput-wide v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->rootAddress:J

    move-wide v2, p10

    iput-wide v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->layoutAddress:J

    const-wide/16 v2, 0x0

    iput-wide v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->layoutBuffer:J

    .line 310
    new-instance v2, Ljava/util/ArrayList;

    move-object/from16 v3, p12

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->actors:Ljava/util/List;

    move-object/from16 v2, p13

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

    .line 311
    move-object/from16 v2, p14

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->chestFlags:[B

    new-array v2, v1, [B

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->eventFlags:[B

    move-wide/from16 v2, p18

    iput-wide v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->capturedAtNanos:J

    .line 312
    const/16 v2, 0x18

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->actorModeMask:I

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->chestsVisible:Z

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socValid:Z

    const/4 v2, -0x1

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socDungeon:I

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socFloor:I

    .line 313
    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socPresenceMask:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socCollectedMask:I

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->openDoorOtherY:I

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->openDoorOtherX:I

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->openDoorY:I

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->openDoorX:I

    .line 314
    return-void
.end method

.method private constructor <init>(IIIIZIIIJJJLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[B[BIJLcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;[II)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIZIIIJJJ",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;",
            "[B[BIJ",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;",
            "[II)V"
        }
    .end annotation

    .line 294
    move-object v0, p0

    move/from16 v1, p19

    move-object/from16 v2, p22

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 295
    move/from16 v3, p24

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->objectPriority:I

    .line 296
    const/4 v3, 0x0

    new-array v4, v3, [B

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->objectPalette:[B

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->worldVariant:I

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v4

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->doorTiles:Ljava/util/Map;

    const/4 v4, 0x1

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->gamePart:I

    move v5, p1

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->mapId:I

    move v5, p2

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->width:I

    move v5, p3

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->height:I

    move v5, p4

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->tilesetId:I

    .line 297
    move v5, p5

    iput-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->alternateTerrain:Z

    move v5, p6

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->playerX:I

    move v5, p7

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->playerY:I

    move v5, p8

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->playerDirection:I

    .line 298
    move-wide/from16 v5, p9

    iput-wide v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->rootAddress:J

    move-wide/from16 v5, p11

    iput-wide v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->layoutAddress:J

    move-wide/from16 v5, p13

    iput-wide v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->layoutBuffer:J

    .line 299
    move-object/from16 v5, p15

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->actors:Ljava/util/List;

    move-object/from16 v5, p16

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

    move-object/from16 v5, p17

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->chestFlags:[B

    move-wide/from16 v5, p20

    iput-wide v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->capturedAtNanos:J

    .line 300
    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->actorModeMask:I

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_0

    move v1, v4

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->chestsVisible:Z

    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->eventFlags:[B

    .line 301
    iget-boolean v1, v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;->valid:Z

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socValid:Z

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;->dungeon:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socDungeon:I

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;->floor:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socFloor:I

    .line 302
    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;->presence:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socPresenceMask:I

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;->collected:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->socCollectedMask:I

    .line 303
    aget v1, p23, v3

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->openDoorX:I

    aget v1, p23, v4

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->openDoorY:I

    const/4 v1, 0x2

    aget v1, p23, v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->openDoorOtherX:I

    const/4 v1, 0x3

    aget v1, p23, v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->openDoorOtherY:I

    .line 304
    return-void
.end method

.method synthetic constructor <init>(IIIIZIIIJJJLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[B[BIJLcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;[IILcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$1;)V
    .locals 0

    .line 281
    invoke-direct/range {p0 .. p24}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;-><init>(IIIIZIIIJJJLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[B[BIJLcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;[II)V

    return-void
.end method

.method public static forFinalFantasy2(IIIIIIIJJLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[BJ)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIIIIJJ",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;",
            "[BJ)",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;"
        }
    .end annotation

    move/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-wide/from16 v8, p7

    move-wide/from16 v10, p9

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move-object/from16 v14, p13

    move-wide/from16 v18, p14

    .line 317
    new-instance v20, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-object/from16 v0, v20

    const/4 v15, 0x0

    new-array v15, v15, [B

    const/16 v16, 0x0

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v17

    invoke-direct/range {v0 .. v19}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;-><init>(IIIIIIIJJLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[B[BILjava/util/Map;J)V

    return-object v20
.end method

.method public static forFinalFantasy2(IIIIIIIJJLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[B[BIJ)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIIIIJJ",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;",
            "[B[BIJ)",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;"
        }
    .end annotation

    move/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-wide/from16 v8, p7

    move-wide/from16 v10, p9

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move-object/from16 v14, p13

    move-object/from16 v15, p14

    move/from16 v16, p15

    move-wide/from16 v18, p16

    .line 325
    new-instance v20, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-object/from16 v0, v20

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v17

    invoke-direct/range {v0 .. v19}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;-><init>(IIIIIIIJJLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[B[BILjava/util/Map;J)V

    return-object v20
.end method

.method public static forFinalFantasy2(IIIIIIIJJLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[B[BILjava/util/Map;J)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIIIIJJ",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;",
            "[B[BI",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;J)",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;"
        }
    .end annotation

    move/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-wide/from16 v8, p7

    move-wide/from16 v10, p9

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move-object/from16 v14, p13

    move-object/from16 v15, p14

    move/from16 v16, p15

    move-object/from16 v17, p16

    move-wide/from16 v18, p17

    .line 329
    new-instance v20, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-object/from16 v0, v20

    invoke-direct/range {v0 .. v19}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;-><init>(IIIIIIIJJLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[B[BILjava/util/Map;J)V

    return-object v20
.end method

.method public static forFinalFantasy2(IIIIIIIJJLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[B[BJ)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIIIIJJ",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;",
            "[B[BJ)",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;"
        }
    .end annotation

    move/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-wide/from16 v8, p7

    move-wide/from16 v10, p9

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move-object/from16 v14, p13

    move-object/from16 v15, p14

    move-wide/from16 v18, p15

    .line 321
    new-instance v20, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-object/from16 v0, v20

    const/16 v16, 0x0

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v17

    invoke-direct/range {v0 .. v19}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;-><init>(IIIIIIIJJLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[B[BILjava/util/Map;J)V

    return-object v20
.end method


# virtual methods
.method public chestCollected(I)Z
    .locals 4

    .line 333
    const/4 v0, 0x0

    if-ltz p1, :cond_4

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->chestFlags:[B

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x8

    if-lt p1, v1, :cond_0

    goto :goto_2

    .line 334
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->chestFlags:[B

    ushr-int/lit8 v2, p1, 0x3

    aget-byte v1, v1, v2

    and-int/lit8 p1, p1, 0x7

    const/4 v2, 0x1

    shl-int p1, v2, p1

    and-int/2addr p1, v1

    if-eqz p1, :cond_1

    move p1, v2

    goto :goto_0

    :cond_1
    move p1, v0

    .line 335
    :goto_0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->gamePart:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_2

    if-nez p1, :cond_3

    move v0, v2

    goto :goto_1

    :cond_2
    move v0, p1

    :cond_3
    :goto_1
    return v0

    .line 333
    :cond_4
    :goto_2
    return v0
.end method

.method public eventFlag(I)Z
    .locals 2

    .line 331
    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->eventFlags:[B

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x8

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->eventFlags:[B

    ushr-int/lit8 v1, p1, 0x3

    aget-byte v0, v0, v1

    and-int/lit8 p1, p1, 0x7

    const/4 v1, 0x1

    shl-int p1, v1, p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
