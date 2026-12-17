.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;
.super Ljava/lang/Object;
.source "FinalFantasyVIState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;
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
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final backgroundCameras:[I

.field public final backgroundSources:[I

.field public final battle:Z

.field public final cameraX:I

.field public final cameraY:I

.field public final field:Z

.field public final fieldActors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final heightTiles:I

.field public final io:[B

.field public final layerHeights:[I

.field public final layerWidths:[I

.field public final layouts:[[B

.field public final mapId:I

.field public final menu:Z

.field public final nanos:J

.field public final nativeActorContext:[B

.field public final nativeMode:I

.field public final oam:[B

.field public final palette:[B

.field public final partyVisible:Z

.field public final player:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

.field public final ram:[B

.field public final rendererData:[B

.field public final romCode:Ljava/lang/String;

.field public final rootBase:J

.field public final saveBase:J

.field public final saveData:[B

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

.field public final worldActorData:[B

.field public final worldCoordinatesKnown:Z

.field public final worldX:F

.field public final worldY:F


# direct methods
.method constructor <init>([B[[B[I[I[B[B[B[B[B[BZJIIII[IIIFFZZZZZZLcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;Ljava/util/List;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B[I[I[B[B[B[B[B[BZJIIII[IIIFFZZZZZZ",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;",
            ">;)V"
        }
    .end annotation

    .line 153
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p7

    move-object/from16 v6, p9

    move/from16 v7, p14

    move/from16 v8, p23

    move/from16 v9, p24

    move/from16 v10, p25

    move/from16 v11, p26

    move/from16 v12, p27

    move/from16 v13, p28

    move-object/from16 v14, p29

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 145
    const-wide/32 v14, 0x2000000

    iput-wide v14, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->rootBase:J

    iput-wide v14, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->saveBase:J

    .line 152
    const/4 v14, 0x0

    const/4 v15, 0x1

    const/4 v13, 0x2

    filled-new-array {v14, v14, v15, v13}, [I

    move-result-object v12

    iput-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->backgroundSources:[I

    .line 154
    move/from16 v12, p20

    iput v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->nativeMode:I

    move/from16 v12, p21

    iput v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->worldX:F

    move/from16 v12, p22

    iput v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->worldY:F

    iput-boolean v9, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->worldCoordinatesKnown:Z

    if-eqz p11, :cond_0

    const-string v12, "BZ6P"

    goto :goto_0

    :cond_0
    const-string v12, "BZ6E"

    :goto_0
    iput-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->romCode:Ljava/lang/String;

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->ram:[B

    move-object/from16 v12, p10

    iput-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->worldActorData:[B

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->saveData:[B

    const/16 v12, 0x867

    const/16 v13, 0x1017

    invoke-static {v1, v12, v13}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v12

    iput-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->actorData:[B

    move-object/from16 v12, p2

    iput-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->layouts:[[B

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->layerWidths:[I

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->layerHeights:[I

    move-object/from16 v12, p6

    iput-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->palette:[B

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->oam:[B

    move-object/from16 v12, p8

    iput-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->io:[B

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->nativeActorContext:[B

    array-length v12, v6

    const/16 v13, 0x31a8

    if-lt v12, v13, :cond_1

    const/16 v12, 0x3090

    invoke-static {v6, v12, v13}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v12

    goto :goto_1

    :cond_1
    new-array v12, v14, [B

    :goto_1
    iput-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->rendererData:[B

    const v12, 0x8000

    invoke-static {v4, v12}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v12

    iput-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->vramBg:[B

    const/high16 v12, 0x10000

    const v13, 0x18000

    invoke-static {v4, v12, v13}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->vramObj:[B

    move-wide/from16 v12, p12

    iput-wide v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->nanos:J

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->mapId:I

    move/from16 v4, p15

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->targetMapId:I

    move/from16 v4, p16

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->cameraX:I

    move/from16 v4, p17

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->cameraY:I

    move-object/from16 v4, p18

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->backgroundCameras:[I

    div-int/lit8 v4, p19, 0x29

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->selectedActor:I

    iput-boolean v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->field:Z

    iput-boolean v9, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->world:Z

    iput-boolean v10, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->title:Z

    iput-boolean v11, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->menu:Z

    move/from16 v4, p27

    iput-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->battle:Z

    move/from16 v12, p28

    const/4 v13, 0x2

    iput-boolean v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->transitioning:Z

    move-object/from16 v15, p29

    iput-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    if-eqz v15, :cond_2

    const/4 v15, 0x1

    goto :goto_2

    :cond_2
    move v15, v14

    :goto_2
    iput-boolean v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->partyVisible:Z

    invoke-static/range {p30 .. p30}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v15

    iput-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->actors:Ljava/util/List;

    if-eqz v8, :cond_3

    if-nez v9, :cond_3

    invoke-static {v1, v6, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->verifiedUiPrefix([B[B[B)I

    move-result v1

    goto :goto_3

    :cond_3
    const/4 v1, -0x1

    :goto_3
    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->uiSpriteCount:I

    if-ltz v1, :cond_4

    const/4 v15, 0x1

    goto :goto_4

    :cond_4
    move v15, v14

    :goto_4
    iput-boolean v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->uiPrefixVerified:Z

    if-lez v1, :cond_7

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p30 .. p30}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    iget v14, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->index:I

    if-lt v14, v1, :cond_5

    invoke-interface {v5, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    const/4 v14, 0x0

    goto :goto_5

    :cond_6
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    goto :goto_6

    :cond_7
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->actors:Ljava/util/List;

    :goto_6
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->fieldActors:Ljava/util/List;

    const/16 v1, 0x80

    const/16 v5, 0x100

    if-eqz v9, :cond_9

    if-ne v7, v13, :cond_8

    move v6, v1

    goto :goto_7

    :cond_8
    move v6, v5

    goto :goto_7

    :cond_9
    const/4 v6, 0x0

    if-eqz v8, :cond_a

    aget v2, v2, v6

    move v6, v2

    :cond_a
    :goto_7
    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->widthTiles:I

    if-eqz v9, :cond_c

    if-ne v7, v13, :cond_b

    goto :goto_8

    :cond_b
    move v14, v5

    goto :goto_9

    :cond_c
    if-eqz v8, :cond_d

    const/4 v1, 0x0

    aget v14, v3, v1

    goto :goto_9

    :cond_d
    const/4 v1, 0x0

    :goto_8
    move v14, v1

    :goto_9
    iput v14, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->heightTiles:I

    if-eqz v8, :cond_e

    const-string v1, "Live"

    goto :goto_a

    :cond_e
    if-eqz v4, :cond_f

    const-string v1, "Battle"

    goto :goto_a

    :cond_f
    if-eqz v11, :cond_10

    const-string v1, "Menu"

    goto :goto_a

    :cond_10
    if-eqz v10, :cond_11

    const-string v1, "Title screen"

    goto :goto_a

    :cond_11
    if-eqz v12, :cond_12

    const-string v1, "Entering area"

    goto :goto_a

    :cond_12
    const-string v1, "Waiting for a walkable area"

    :goto_a
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->statusString:Ljava/lang/String;

    .line 155
    return-void
.end method

.method private static triple([BIIII)Z
    .locals 2

    .line 156
    mul-int/lit8 p1, p1, 0x8

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v0

    const v1, 0xffff

    and-int/2addr p2, v1

    if-ne v0, p2, :cond_0

    add-int/lit8 p2, p1, 0x2

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result p2

    if-ne p2, p3, :cond_0

    add-int/lit8 p1, p1, 0x4

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result p0

    if-ne p0, p4, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static verifiedUiPrefix([B[B[B)I
    .locals 9

    .line 158
    array-length v0, p1

    const/16 v1, 0x31a8

    const/4 v2, -0x1

    if-ge v0, v1, :cond_0

    return v2

    .line 160
    :cond_0
    const/16 v0, 0x31a0

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0xd0

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v1

    const/16 v3, 0x8c7

    const/4 v4, 0x0

    if-ne v1, v3, :cond_1

    move p0, v4

    goto :goto_0

    :cond_1
    const/16 v1, 0xbc

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    .line 161
    :goto_0
    const/16 v1, 0x3128

    aget-byte v1, p1, v1

    const/16 v3, 0x60

    const/4 v5, 0x3

    const/4 v6, 0x1

    if-eqz v1, :cond_4

    mul-int/lit8 v1, v0, 0x10

    if-ne p0, v6, :cond_2

    const/16 v7, -0x10

    goto :goto_1

    :cond_2
    move v7, v3

    :goto_1
    add-int/2addr v1, v7

    const/16 v7, 0x3129

    aget-byte v7, p1, v7

    ushr-int/2addr v7, v5

    and-int/2addr v7, v5

    add-int/2addr v1, v7

    const/16 v7, 0x40e4

    const v8, 0xe310

    invoke-static {p2, v4, v1, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->triple([BIIII)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    move v1, v6

    goto :goto_2

    :cond_4
    move v1, v4

    .line 162
    :goto_2
    const/16 v7, 0x313c

    aget-byte p1, p1, v7

    if-eqz p1, :cond_9

    if-ne p0, v6, :cond_5

    if-le v0, v5, :cond_7

    const/16 v4, 0x10

    goto :goto_3

    :cond_5
    if-le v0, v5, :cond_6

    move v4, v3

    goto :goto_3

    :cond_6
    const/16 v4, 0x70

    :cond_7
    :goto_3
    add-int/lit8 p0, v1, 0x1

    add-int/lit8 p1, v4, 0x6

    const v0, 0x8008

    const v3, 0x9010

    invoke-static {p2, v1, p1, v0, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->triple([BIIII)Z

    move-result p1

    if-eqz p1, :cond_8

    add-int/lit8 p1, p0, 0x1

    const v0, 0x8006

    add-int/2addr v0, v4

    const/16 v1, 0x4028

    const v3, 0x9014

    invoke-static {p2, p0, v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->triple([BIIII)Z

    move-result p0

    if-eqz p0, :cond_8

    add-int/lit8 p0, p1, 0x1

    add-int/lit16 v0, v4, 0x4026

    const/16 v1, 0x400a

    const v3, 0x9090

    invoke-static {p2, p1, v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->triple([BIIII)Z

    move-result p1

    if-eqz p1, :cond_8

    add-int/lit8 v1, p0, 0x1

    add-int/lit8 v4, v4, 0x1a

    const/16 p1, 0x28

    const v0, 0x9094

    invoke-static {p2, p0, v4, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->triple([BIIII)Z

    move-result p0

    if-nez p0, :cond_9

    :cond_8
    return v2

    .line 163
    :cond_9
    return v1
.end method


# virtual methods
.method public chestOpened(I)Z
    .locals 2

    .line 166
    if-ltz p1, :cond_0

    const/16 v0, 0x200

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->ram:[B

    ushr-int/lit8 v1, p1, 0x3

    add-int/lit16 v1, v1, 0x1e40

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
    .locals 2

    .line 167
    if-ltz p1, :cond_0

    const/16 v0, 0x300

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->ram:[B

    ushr-int/lit8 v1, p1, 0x3

    add-int/lit16 v1, v1, 0x1e80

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
