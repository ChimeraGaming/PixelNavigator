.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;
.super Ljava/lang/Object;
.source "FinalFantasyVState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final actorData:[B

.field public final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final backgroundCameras:[I

.field public final backgroundProfile:I

.field public final backgroundSources:[I

.field public final backgroundStyle:I

.field public final battle:Z

.field public final cameraX:I

.field public final cameraY:I

.field public final field:Z

.field public final fieldActors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final heightTiles:I

.field public final io:[B

.field public final layouts:[[B

.field public final logicalActors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;",
            ">;"
        }
    .end annotation
.end field

.field public final mapId:I

.field public final menu:Z

.field public final mode:I

.field public final nanos:J

.field public final oam:[B

.field public final palette:[B

.field public final partyVisible:Z

.field public final player:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

.field public final previousMode:I

.field public final priorityStyle:I

.field public final renderData:[B

.field public final rendererBase:J

.field public final rootBase:J

.field public final saveBase:J

.field public final saveData:[B

.field public final sceneBase:J

.field public final selectedActor:I

.field public final statusString:Ljava/lang/String;

.field public final targetMapId:I

.field public final title:Z

.field public final transitioning:Z

.field public final uiPrefixVerified:Z

.field public final uiSpriteCount:I

.field public final vramBg:[B

.field public final vramObj:[B

.field public final widthTiles:I

.field public final world:Z


# direct methods
.method constructor <init>(JJIIIIIILcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;Ljava/util/List;Ljava/util/List;[B[B[B[B[B[B[B[BJ[B[B[B[B[BIJ[B[B[BJ)V
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJIIIIII",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;",
            ">;[B[B[B[B[B[B[B[BJ[B[B[B[B[BIJ[B[B[BJ)V"
        }
    .end annotation

    .line 239
    move-object v0, p0

    move/from16 v1, p5

    move/from16 v2, p7

    move/from16 v3, p8

    move-object/from16 v4, p14

    move-object/from16 v5, p21

    move-object/from16 v6, p27

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 235
    const/4 v7, 0x0

    iput-boolean v7, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->menu:Z

    .line 240
    move-wide/from16 v8, p1

    iput-wide v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->rootBase:J

    move-wide/from16 v8, p3

    iput-wide v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->saveBase:J

    const/4 v8, 0x4

    new-array v9, v8, [I

    iput-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundSources:[I

    const/16 v9, 0x8

    new-array v9, v9, [I

    iput-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundCameras:[I

    move v9, v7

    :goto_0
    const/4 v10, -0x1

    const/4 v11, 0x1

    if-ge v9, v8, :cond_1

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundSources:[I

    if-nez p26, :cond_0

    goto :goto_1

    :cond_0
    aget-byte v10, p26, v9

    and-int/lit16 v10, v10, 0xff

    :goto_1
    aput v10, v12, v9

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundCameras:[I

    mul-int/lit8 v12, v9, 0x2

    mul-int/lit8 v13, v9, 0x4

    add-int/lit8 v14, v13, 0x14

    invoke-static {v6, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v14

    aput v14, v10, v12

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundCameras:[I

    add-int/2addr v12, v11

    add-int/lit8 v13, v13, 0x16

    invoke-static {v6, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v11

    aput v11, v10, v12

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_1
    move-wide/from16 v12, p22

    iput-wide v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->rendererBase:J

    move/from16 v6, p29

    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->priorityStyle:I

    if-nez p28, :cond_2

    new-array v6, v7, [B

    goto :goto_2

    :cond_2
    move-object/from16 v6, p28

    :goto_2
    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->vramBg:[B

    if-nez p24, :cond_3

    move v6, v10

    goto :goto_3

    :cond_3
    aget-byte v6, p24, v7

    and-int/lit16 v6, v6, 0xff

    :goto_3
    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundProfile:I

    if-nez p24, :cond_4

    move v6, v10

    goto :goto_4

    :cond_4
    aget-byte v6, p24, v11

    and-int/lit16 v6, v6, 0xff

    :goto_4
    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundStyle:I

    if-nez p25, :cond_5

    move v6, v10

    goto :goto_5

    :cond_5
    aget-byte v6, p25, v7

    and-int/lit16 v6, v6, 0xff

    :goto_5
    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->selectedActor:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->mode:I

    move/from16 v6, p6

    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->previousMode:I

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->mapId:I

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->targetMapId:I

    move/from16 v6, p9

    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->cameraX:I

    move/from16 v6, p10

    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->cameraY:I

    move-object/from16 v6, p11

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    .line 241
    const/16 v6, 0xa

    if-ne v1, v6, :cond_6

    move v6, v11

    goto :goto_6

    :cond_6
    move v6, v7

    :goto_6
    iput-boolean v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->battle:Z

    if-gt v2, v8, :cond_7

    move v6, v11

    goto :goto_7

    :cond_7
    move v6, v7

    :goto_7
    iput-boolean v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->world:Z

    const/4 v6, 0x5

    if-ne v1, v6, :cond_8

    if-ne v2, v3, :cond_8

    const/16 v8, 0x223

    if-ge v2, v8, :cond_8

    move v8, v11

    goto :goto_8

    :cond_8
    move v8, v7

    :goto_8
    iput-boolean v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->field:Z

    const/4 v8, 0x2

    if-eq v1, v11, :cond_a

    if-ne v1, v8, :cond_9

    goto :goto_9

    :cond_9
    move v9, v7

    goto :goto_a

    :cond_a
    :goto_9
    move v9, v11

    :goto_a
    iput-boolean v9, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->title:Z

    const/16 v9, 0x10

    if-eq v1, v9, :cond_c

    if-ne v1, v6, :cond_b

    if-eq v2, v3, :cond_b

    goto :goto_b

    :cond_b
    move v1, v7

    goto :goto_c

    :cond_c
    :goto_b
    move v1, v11

    :goto_c
    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->transitioning:Z

    .line 242
    const/16 v1, 0x8d3

    aget-byte v1, v4, v1

    and-int/lit16 v1, v1, 0xff

    if-eqz v1, :cond_d

    const/16 v1, 0x8e2

    aget-byte v1, v4, v1

    and-int/lit16 v1, v1, 0xff

    if-nez v1, :cond_d

    move v1, v11

    goto :goto_d

    :cond_d
    move v1, v7

    :goto_d
    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->partyVisible:Z

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->world:Z

    if-eqz v1, :cond_e

    const/16 v1, 0x100

    goto :goto_e

    :cond_e
    const/16 v1, 0x40

    :goto_e
    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->heightTiles:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->widthTiles:I

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->field:Z

    if-eqz v1, :cond_f

    const-string v1, "Live"

    goto :goto_f

    :cond_f
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->battle:Z

    if-eqz v1, :cond_10

    const-string v1, "Battle"

    goto :goto_f

    :cond_10
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->title:Z

    if-eqz v1, :cond_11

    const-string v1, "Title screen"

    goto :goto_f

    :cond_11
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->transitioning:Z

    if-eqz v1, :cond_12

    const-string v1, "Entering area"

    goto :goto_f

    :cond_12
    const-string v1, "Waiting for a walkable area"

    :goto_f
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->statusString:Ljava/lang/String;

    .line 243
    invoke-static/range {p12 .. p12}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->actors:Ljava/util/List;

    move-wide/from16 v1, p30

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->sceneBase:J

    .line 246
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->field:Z

    if-eqz v3, :cond_13

    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->world:Z

    if-nez v3, :cond_13

    move-wide/from16 p1, p30

    move-object/from16 p3, p32

    move-object/from16 p4, p33

    move-object/from16 p5, p34

    move-object/from16 p6, p18

    invoke-static/range {p1 .. p6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->verifiedUiPrefix(J[B[B[B[B)I

    move-result v10

    .line 247
    :cond_13
    if-ltz v10, :cond_14

    move v1, v11

    goto :goto_10

    :cond_14
    move v1, v7

    :goto_10
    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->uiPrefixVerified:Z

    iput v10, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->uiSpriteCount:I

    .line 248
    if-lez v10, :cond_17

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p12 .. p12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_15
    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_16

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->index:I

    if-lt v6, v10, :cond_15

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_16
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    goto :goto_12

    :cond_17
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->actors:Ljava/util/List;

    :goto_12
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->fieldActors:Ljava/util/List;

    .line 249
    invoke-static/range {p13 .. p13}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->logicalActors:Ljava/util/List;

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->saveData:[B

    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->actorData:[B

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->renderData:[B

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->palette:[B

    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->oam:[B

    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->io:[B

    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->vramObj:[B

    move-wide/from16 v1, p35

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->nanos:J

    .line 250
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->world:Z

    if-nez v1, :cond_18

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->field:Z

    if-eqz v1, :cond_18

    if-eqz v5, :cond_18

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/16 v2, 0x1002

    invoke-static {v5, v8, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    aput-object v3, v1, v7

    const/16 v3, 0x2002

    invoke-static {v5, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    aput-object v2, v1, v11

    const/16 v2, 0x3002

    invoke-static {v5, v3, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    aput-object v2, v1, v8

    goto :goto_13

    :cond_18
    const/4 v1, 0x0

    :goto_13
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->layouts:[[B

    .line 251
    return-void
.end method

.method private static verifiedUiPrefix(J[B[B[B[B)I
    .locals 7

    .line 253
    const/16 v0, 0xc10

    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->access$100(JI)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_4

    if-eqz p2, :cond_4

    if-eqz p3, :cond_4

    if-eqz p4, :cond_4

    array-length v0, p2

    const/4 v2, 0x4

    if-ne v0, v2, :cond_4

    array-length v0, p3

    const/16 v2, 0x408

    if-ne v0, v2, :cond_4

    array-length v0, p4

    const/4 v2, 0x1

    if-ne v0, v2, :cond_4

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v3

    const-wide/32 v5, 0x8707e74

    cmp-long p2, v3, v5

    if-nez p2, :cond_4

    const/16 p2, 0x404

    invoke-static {p3, p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v3

    const-wide/16 v5, 0x5cc

    add-long/2addr p0, v5

    cmp-long p0, v3, p0

    if-eqz p0, :cond_0

    goto :goto_1

    .line 254
    :cond_0
    aget-byte p0, p3, v2

    and-int/lit16 p0, p0, 0xff

    aget-byte p1, p4, v0

    and-int/lit16 p1, p1, 0xff

    .line 255
    mul-int/lit8 p2, p0, 0x8

    if-eq p2, p1, :cond_1

    return v1

    .line 256
    :cond_1
    nop

    :goto_0
    if-ge v0, p1, :cond_3

    add-int/lit8 p2, v0, 0x4

    aget-byte p2, p3, p2

    aget-byte p4, p5, v0

    if-eq p2, p4, :cond_2

    return v1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 257
    :cond_3
    return p0

    .line 253
    :cond_4
    :goto_1
    return v1
.end method


# virtual methods
.method public chestOpened(I)Z
    .locals 2

    .line 259
    if-ltz p1, :cond_0

    const/16 v0, 0x151

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->saveData:[B

    ushr-int/lit8 v1, p1, 0x3

    add-int/lit16 v1, v1, 0x6ac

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

.method public eventSwitch(I)Z
    .locals 0

    .line 260
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->chestOpened(I)Z

    move-result p1

    return p1
.end method
