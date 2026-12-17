.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;
.super Ljava/lang/Object;
.source "DragonWarriorIIIActorGraphics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;
    }
.end annotation


# instance fields
.field private final attributes:[B

.field private cachedActors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field private cachedBank1:[B

.field private cachedState:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;

.field private final graphics:[B

.field private originalParts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final sceneObjects:[B

.field private final supported:Z


# direct methods
.method public constructor <init>([B[B)V
    .locals 1

    .line 19
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;-><init>([B[B[B)V

    return-void
.end method

.method public constructor <init>([B[B[B)V
    .locals 3

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->originalParts:Ljava/util/Map;

    .line 21
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    array-length v1, p1

    const/high16 v2, 0x20000

    if-ne v1, v2, :cond_0

    if-eqz p2, :cond_0

    array-length v1, p2

    const/16 v2, 0x100

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->supported:Z

    .line 22
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->supported:Z

    if-eqz v1, :cond_1

    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    goto :goto_1

    :cond_1
    new-array p1, v0, [B

    :goto_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->graphics:[B

    .line 23
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->supported:Z

    if-eqz p1, :cond_2

    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    goto :goto_2

    :cond_2
    new-array p1, v0, [B

    :goto_2
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->attributes:[B

    .line 24
    if-eqz p3, :cond_3

    array-length p1, p3

    const/16 p2, 0x4c0

    if-ne p1, p2, :cond_3

    invoke-virtual {p3}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    goto :goto_3

    :cond_3
    new-array p1, v0, [B

    :goto_3
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->sceneObjects:[B

    .line 25
    return-void
.end method

.method private static effectGlyph(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)I
    .locals 12

    .line 75
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->wramBanks:[[B

    const/4 v1, 0x5

    aget-object v0, v0, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    .line 76
    const/16 v3, 0x6a0

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x1

    if-ne v3, v5, :cond_b

    const/16 v3, 0x6a9

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    const/16 v6, 0x78

    if-ne v3, v6, :cond_b

    const/16 v3, 0x6ac

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->word([BI)I

    move-result v3

    const/16 v7, 0x6cbe

    if-eq v3, v7, :cond_0

    goto/16 :goto_3

    .line 77
    :cond_0
    const/16 v3, 0x6a3

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    .line 78
    const/16 v7, 0x6aa

    const/4 v8, 0x2

    if-ne v3, v8, :cond_1

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->word([BI)I

    move-result v8

    const/16 v9, 0x6b88

    if-ne v8, v9, :cond_1

    const/16 v0, 0xad

    goto :goto_0

    .line 79
    :cond_1
    if-ne v3, v5, :cond_a

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->word([BI)I

    move-result v0

    const/16 v3, 0x6ab3

    if-ne v0, v3, :cond_a

    .line 80
    const/16 v0, 0x228

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v0

    const/16 v3, 0x96

    if-eq v0, v3, :cond_2

    const/16 v3, 0x97

    if-eq v0, v3, :cond_2

    return v4

    .line 81
    :cond_2
    and-int/lit8 v3, v0, 0x1f

    mul-int/lit16 v3, v3, 0x200

    add-int/lit16 v3, v3, 0x4000

    shr-int/lit8 v7, v0, 0x5

    add-int/lit8 v7, v7, 0x42

    .line 82
    const/16 v8, 0xda0

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v8

    shr-int/lit8 v9, v3, 0x8

    if-ne v8, v9, :cond_9

    const/16 v8, 0xda1

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v8

    and-int/lit16 v3, v3, 0xff

    if-ne v8, v3, :cond_9

    const/16 v3, 0xda2

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    const/16 v8, 0x87

    if-ne v3, v8, :cond_9

    .line 83
    const/16 v3, 0xda3

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    const/16 v8, 0x80

    if-ne v3, v8, :cond_9

    const/16 v3, 0xda4

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    if-ne v3, v7, :cond_9

    const/16 v3, 0xda5

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    if-ne v3, v5, :cond_9

    const/16 v3, 0xda6

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    const/4 v7, 0x7

    if-ne v3, v7, :cond_9

    const/16 v3, 0xda7

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_2

    .line 84
    :cond_3
    nop

    .line 85
    :goto_0
    const/16 v3, 0x180

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    const/16 v7, 0x10

    if-le v3, v7, :cond_4

    return v4

    .line 86
    :cond_4
    const/4 v8, 0x0

    :goto_1
    if-ge v8, v3, :cond_6

    .line 87
    mul-int/lit8 v9, v8, 0x8

    add-int/lit16 v9, v9, 0x181

    add-int/lit8 v10, v9, 0x2

    invoke-static {v2, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v10

    shl-int/lit8 v10, v10, 0x8

    add-int/lit8 v11, v9, 0x3

    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v11

    or-int/2addr v10, v11

    add-int/lit8 v11, v9, 0x6

    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v11

    add-int/2addr v11, v5

    mul-int/2addr v11, v7

    .line 88
    add-int/2addr v9, v1

    invoke-static {v2, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v9

    if-ne v9, v5, :cond_5

    const v9, 0x8800

    if-ge v10, v9, :cond_5

    add-int/2addr v10, v11

    const v9, 0x8780

    if-le v10, v9, :cond_5

    return v4

    .line 86
    :cond_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 90
    :cond_6
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->rawActors:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;

    .line 91
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->height:I

    if-ne v2, v7, :cond_7

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->bank:I

    if-ne v2, v5, :cond_7

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->tile:I

    and-int/lit16 v1, v1, 0xf8

    if-ne v1, v6, :cond_7

    return v0

    .line 92
    :cond_8
    return v4

    .line 83
    :cond_9
    :goto_2
    return v4

    .line 84
    :cond_a
    return v4

    .line 76
    :cond_b
    :goto_3
    return v4
.end method

.method private static find(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;II)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;",
            "II)I"
        }
    .end annotation

    .line 256
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 257
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;

    .line 258
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->index:I

    const/16 v3, 0x28

    if-ge v2, v3, :cond_0

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->height:I

    const/16 v3, 0x10

    if-ne v2, v3, :cond_0

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->screenX:I

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->x:I

    sub-int/2addr v3, p2

    if-ne v2, v3, :cond_0

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->screenY:I

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->y:I

    sub-int/2addr v3, p3

    if-ne v2, v3, :cond_0

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->tile:I

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->tile:I

    if-ne v2, v3, :cond_0

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->flags:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->flags:I

    if-ne v1, v2, :cond_0

    .line 259
    return v0

    .line 256
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 261
    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static findWorld(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;",
            ")I"
        }
    .end annotation

    .line 264
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 265
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;

    .line 266
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->height:I

    const/16 v3, 0x10

    if-ne v2, v3, :cond_0

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->worldX:I

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->x:I

    if-ne v2, v3, :cond_0

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->worldY:I

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->y:I

    if-ne v2, v3, :cond_0

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->tile:I

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->tile:I

    if-ne v2, v3, :cond_0

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->flags:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->flags:I

    if-ne v1, v2, :cond_0

    return v0

    .line 264
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 268
    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private group(IIIIIIZ)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;
    .locals 15

    .line 241
    move/from16 v0, p2

    move/from16 v1, p3

    move/from16 v2, p5

    move/from16 v3, p6

    const/16 v4, 0x81

    const/4 v5, 0x0

    if-ne v3, v4, :cond_0

    return-object v5

    .line 242
    :cond_0
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;

    move/from16 v6, p1

    move/from16 v7, p7

    invoke-direct {v4, v6, v0, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;-><init>(IIIZ)V

    .line 243
    const/16 v6, 0x2f

    const/16 v7, 0x8

    const/4 v8, 0x1

    const/4 v9, 0x2

    const/4 v10, 0x4

    if-ne v3, v6, :cond_4

    .line 244
    const/16 v3, -0x10

    const/4 v5, 0x0

    filled-new-array {v3, v5, v3, v5}, [I

    move-result-object v3

    const/4 v11, 0x3

    new-array v12, v10, [I

    if-nez v2, :cond_1

    aput v5, v12, v5

    aput v5, v12, v8

    aput v7, v12, v9

    aput v7, v12, v11

    goto :goto_0

    :cond_1
    aput v7, v12, v5

    aput v7, v12, v8

    aput v5, v12, v9

    aput v5, v12, v11

    .line 245
    :goto_0
    if-nez v2, :cond_2

    new-array v2, v10, [I

    aput v5, v2, v5

    aput v10, v2, v8

    aput v5, v2, v9

    aput v10, v2, v11

    goto :goto_1

    :cond_2
    new-array v2, v10, [I

    aput v9, v2, v5

    const/4 v7, 0x6

    aput v7, v2, v8

    aput v9, v2, v9

    aput v7, v2, v11

    :goto_1
    const/16 v7, 0xe

    const/16 v8, 0x2e

    const/16 v9, 0xf

    filled-new-array {v9, v7, v6, v8}, [I

    move-result-object v6

    .line 246
    nop

    :goto_2
    if-ge v5, v10, :cond_3

    iget-object v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->pieces:Ljava/util/List;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;

    aget v9, v12, v5

    add-int/2addr v9, v0

    aget v11, v3, v5

    add-int/2addr v11, v1

    aget v13, v2, v5

    add-int v13, p4, v13

    aget v14, v6, v5

    invoke-direct {v8, v9, v11, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;-><init>(IIII)V

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 247
    :cond_3
    move-object v5, p0

    goto :goto_3

    .line 248
    :cond_4
    if-le v2, v8, :cond_5

    return-object v5

    .line 249
    :cond_5
    move-object v5, p0

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->attributes:[B

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    or-int/2addr v3, v7

    .line 250
    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->pieces:Ljava/util/List;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;

    mul-int/2addr v2, v10

    add-int v2, p4, v2

    invoke-direct {v8, v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;-><init>(IIII)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 251
    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->pieces:Ljava/util/List;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;

    add-int/2addr v0, v7

    add-int/2addr v2, v9

    invoke-direct {v8, v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;-><init>(IIII)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 253
    :goto_3
    return-object v4
.end method

.method private static nativeField(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Z
    .locals 3

    .line 31
    if-eqz p0, :cond_0

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->field:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->transitioning:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    array-length v0, v0

    const/16 v1, 0x1000

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->high:[B

    array-length v0, v0

    const/16 v2, 0x100

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->wramBanks:[[B

    array-length v0, v0

    const/16 v2, 0x8

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->wramBanks:[[B

    const/4 v2, 0x5

    aget-object v0, v0, v2

    array-length v0, v0

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->wramBanks:[[B

    const/4 v0, 0x7

    aget-object p0, p0, v0

    array-length p0, p0

    if-ne p0, v1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static normalActors([B)Z
    .locals 2

    .line 35
    const/16 v0, 0x54e

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v0

    const/4 v1, 0x2

    and-int/2addr v0, v1

    if-nez v0, :cond_0

    const/16 v0, 0xdc6

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v0

    and-int/lit8 v0, v0, 0xf

    if-nez v0, :cond_0

    const/16 v0, 0xcb6

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v0

    if-eq v0, v1, :cond_0

    const/16 v0, 0xcc7

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result p0

    const/16 v0, 0x17

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private npc(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;[BI)Z
    .locals 13

    .line 58
    move-object v0, p1

    move-object v1, p2

    invoke-static/range {p2 .. p3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->npc([BI)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    return v3

    .line 59
    :cond_0
    mul-int/lit8 v2, p3, 0x20

    add-int/lit16 v2, v2, 0x200

    add-int/lit8 v4, v2, 0xf

    invoke-static {p2, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v5

    and-int/lit8 v5, v5, 0xf

    add-int/lit16 v6, v5, 0x620

    invoke-static {p2, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v6

    add-int/lit8 v7, v2, 0x4

    invoke-static {p2, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v10

    .line 60
    invoke-static {p2, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v4

    and-int/lit16 v4, v4, 0x80

    const/4 v12, 0x0

    if-eqz v4, :cond_8

    add-int/lit8 v4, v2, 0x6

    invoke-static {p2, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v7

    and-int/lit16 v7, v7, 0x80

    if-nez v7, :cond_8

    add-int/lit8 v7, v2, 0x7

    invoke-static {p2, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v8

    and-int/lit8 v8, v8, 0x30

    if-nez v8, :cond_8

    and-int/lit16 v8, v6, 0x80

    if-eqz v8, :cond_8

    shr-int/lit8 v6, v6, 0x5

    and-int/lit8 v6, v6, 0x3

    .line 61
    invoke-static {p2, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v7

    and-int/lit8 v7, v7, 0x3

    if-ne v6, v7, :cond_8

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->specialActor(I)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_2

    .line 62
    :cond_1
    add-int/lit8 v6, v2, 0x2

    invoke-static {p2, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->word([BI)I

    move-result v6

    invoke-static {p2, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->word([BI)I

    move-result v7

    mul-int/lit8 v8, v5, 0x8

    invoke-static {p2, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v9

    const/4 v11, 0x0

    move-object v4, p0

    move/from16 v5, p3

    invoke-direct/range {v4 .. v11}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->group(IIIIIIZ)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;

    move-result-object v1

    .line 63
    if-nez v1, :cond_2

    return v12

    .line 66
    :cond_2
    nop

    .line 67
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->pieces:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, v12

    :cond_3
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;

    .line 68
    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->x:I

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraX:I

    sub-int/2addr v5, v6

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->y:I

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraY:I

    sub-int/2addr v6, v7

    .line 69
    add-int/lit8 v7, v5, 0x8

    if-lez v7, :cond_3

    const/16 v7, 0xa0

    if-ge v5, v7, :cond_3

    add-int/lit8 v5, v6, 0x10

    if-lez v5, :cond_3

    const/16 v5, 0x90

    if-lt v6, v5, :cond_4

    goto :goto_0

    .line 70
    :cond_4
    add-int/lit8 v2, v2, 0x1

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->rawActors:Ljava/util/List;

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraX:I

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraY:I

    invoke-static {v5, v4, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->find(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;II)I

    move-result v4

    if-gez v4, :cond_5

    return v12

    .line 71
    :cond_5
    goto :goto_0

    .line 72
    :cond_6
    if-lez v2, :cond_7

    goto :goto_1

    :cond_7
    move v3, v12

    :goto_1
    return v3

    .line 61
    :cond_8
    :goto_2
    return v12
.end method

.method private static npc([BI)Z
    .locals 3

    .line 53
    mul-int/lit8 v0, p1, 0x20

    add-int/lit16 v0, v0, 0x200

    add-int/lit8 v1, v0, 0xf

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v2

    and-int/lit8 v2, v2, 0xf

    add-int/lit16 v2, v2, 0x620

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v2

    .line 54
    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_0

    add-int/lit8 v1, v0, 0x6

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_0

    add-int/lit8 v0, v0, 0x7

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v1

    and-int/lit8 v1, v1, 0x30

    if-nez v1, :cond_0

    and-int/lit16 v1, v2, 0x80

    if-eqz v1, :cond_0

    and-int/lit8 v1, v2, 0x1f

    if-ne v1, p1, :cond_0

    shr-int/lit8 p1, v2, 0x5

    and-int/lit8 p1, p1, 0x3

    .line 55
    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result p0

    and-int/lit8 p0, p0, 0x3

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 54
    :goto_0
    return p0
.end method

.method private prepare(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)V
    .locals 47

    .line 126
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->cachedState:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;

    if-ne v0, v9, :cond_0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->cachedBank1:[B

    if-eqz v0, :cond_0

    return-void

    .line 127
    :cond_0
    iput-object v9, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->cachedState:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;

    const/16 v0, 0x2000

    new-array v0, v0, [B

    iput-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->cachedBank1:[B

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->originalParts:Ljava/util/Map;

    .line 128
    if-nez v9, :cond_1

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->rawActors:Ljava/util/List;

    :goto_0
    iput-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->cachedActors:Ljava/util/List;

    .line 129
    const/4 v10, 0x2

    const/4 v11, 0x0

    if-eqz v9, :cond_7

    iget-boolean v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->scene:Z

    if-eqz v0, :cond_7

    .line 130
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->sceneObjects:[B

    array-length v0, v0

    const/16 v1, 0x4c0

    if-ne v0, v1, :cond_2

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->sceneObjects:[B

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->cachedBank1:[B

    invoke-static {v0, v11, v2, v11, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 131
    :cond_2
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->rawActors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 132
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->rawActors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;

    .line 133
    iget-boolean v3, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->scenePlayerKnown:Z

    if-eqz v3, :cond_3

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->index:I

    if-ge v3, v10, :cond_3

    const/16 v25, 0x1

    goto :goto_2

    :cond_3
    move/from16 v25, v11

    .line 134
    :goto_2
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;

    iget v14, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->index:I

    iget v15, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->rawY:I

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->rawX:I

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->tile:I

    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->flags:I

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->height:I

    iget v13, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->screenX:I

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->screenY:I

    iget v10, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->worldX:I

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->worldY:I

    iget-boolean v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->nativeActor:Z

    if-nez v2, :cond_5

    if-eqz v25, :cond_4

    goto :goto_3

    :cond_4
    const/16 v24, 0x0

    goto :goto_4

    :cond_5
    :goto_3
    const/16 v24, 0x1

    :goto_4
    move v2, v13

    move-object v13, v3

    move/from16 v16, v4

    move/from16 v17, v5

    move/from16 v18, v6

    move/from16 v19, v7

    move/from16 v20, v2

    move/from16 v21, v12

    move/from16 v22, v10

    move/from16 v23, v11

    invoke-direct/range {v13 .. v25}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;-><init>(IIIIIIIIIIZZ)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 136
    const/4 v10, 0x2

    const/4 v11, 0x0

    goto :goto_1

    .line 137
    :cond_6
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->cachedActors:Ljava/util/List;

    return-void

    .line 139
    :cond_7
    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->supported:Z

    if-eqz v0, :cond_3e

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->nativeField(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Z

    move-result v0

    if-nez v0, :cond_8

    move-object v7, v8

    goto/16 :goto_21

    .line 140
    :cond_8
    iget-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->wramBanks:[[B

    const/4 v1, 0x5

    aget-object v11, v0, v1

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->wramBanks:[[B

    const/4 v1, 0x7

    aget-object v12, v0, v1

    .line 141
    const/16 v13, 0x10

    new-array v14, v13, [I

    const/4 v0, 0x0

    :goto_5
    const/4 v2, -0x1

    if-ge v0, v13, :cond_9

    aput v2, v14, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 142
    :cond_9
    const/4 v0, 0x0

    :goto_6
    if-ge v0, v13, :cond_b

    .line 143
    invoke-static {v10, v12, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->scriptGlyph([B[BI)I

    move-result v3

    if-gez v3, :cond_a

    goto :goto_7

    .line 144
    :cond_a
    mul-int/lit8 v4, v0, 0x10

    add-int/lit16 v4, v4, 0x600

    add-int/2addr v4, v1

    invoke-static {v12, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v4

    and-int/lit8 v4, v4, 0x3

    invoke-static {v14, v0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->source([IIII)V

    .line 142
    :goto_7
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 146
    :cond_b
    const/16 v0, 0x632

    invoke-static {v11, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v15

    .line 147
    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->normalActors([B)Z

    move-result v0

    const/16 v7, 0xf

    const/16 v6, 0x20

    if-eqz v0, :cond_d

    if-gt v15, v6, :cond_d

    const/4 v0, 0x0

    :goto_8
    if-ge v0, v15, :cond_d

    invoke-direct {v8, v9, v11, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->npc(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;[BI)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 148
    mul-int/lit8 v3, v0, 0x20

    add-int/lit16 v3, v3, 0x200

    add-int/lit8 v4, v3, 0xf

    invoke-static {v11, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v4

    and-int/2addr v4, v7

    add-int/lit8 v5, v3, 0x4

    invoke-static {v11, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v5

    add-int/2addr v3, v1

    invoke-static {v11, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    and-int/lit8 v3, v3, 0x3

    invoke-static {v14, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->source([IIII)V

    .line 147
    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 150
    :cond_d
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->effectGlyph(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)I

    move-result v0

    if-ltz v0, :cond_e

    const/4 v5, 0x0

    invoke-static {v14, v7, v0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->source([IIII)V

    goto :goto_9

    :cond_e
    const/4 v5, 0x0

    .line 151
    :goto_9
    move v0, v5

    :goto_a
    const/16 v4, 0x80

    if-ge v0, v13, :cond_10

    aget v1, v14, v0

    if-ltz v1, :cond_f

    .line 152
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->graphics:[B

    aget v3, v14, v0

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->cachedBank1:[B

    mul-int/lit16 v5, v0, 0x80

    invoke-static {v1, v3, v2, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 151
    :cond_f
    add-int/lit8 v0, v0, 0x1

    const/4 v2, -0x1

    const/4 v5, 0x0

    goto :goto_a

    .line 153
    :cond_10
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->high:[B

    const/16 v1, 0x40

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v0

    const/4 v5, 0x4

    and-int/2addr v0, v5

    if-nez v0, :cond_11

    return-void

    .line 154
    :cond_11
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 155
    const/16 v0, 0x554

    invoke-static {v10, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v2

    if-ge v2, v5, :cond_12

    add-int/lit16 v0, v2, 0xdd6

    invoke-static {v10, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v0

    move v1, v0

    goto :goto_b

    :cond_12
    const/4 v1, -0x1

    .line 156
    :goto_b
    const/4 v0, 0x0

    :goto_c
    if-ge v0, v13, :cond_18

    .line 157
    invoke-static {v10, v12, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->scriptGlyph([B[BI)I

    move-result v6

    if-ltz v6, :cond_16

    aget v17, v14, v0

    if-gez v17, :cond_13

    move/from16 v24, v0

    move/from16 v29, v1

    move/from16 v17, v2

    move/from16 v16, v7

    move-object/from16 v21, v12

    move-object/from16 v23, v14

    const/16 v14, 0x20

    const/16 v18, 0x0

    move-object v12, v3

    goto/16 :goto_e

    .line 158
    :cond_13
    mul-int/lit8 v4, v0, 0x10

    add-int/lit16 v4, v4, 0x600

    add-int/lit8 v5, v4, 0x4

    invoke-static {v12, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->word([BI)I

    move-result v5

    add-int/lit8 v7, v4, 0x2

    invoke-static {v12, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->word([BI)I

    move-result v7

    .line 159
    if-ne v6, v1, :cond_14

    add-int/lit8 v13, v5, 0x8

    move/from16 v21, v1

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->x:I

    if-ne v13, v1, :cond_15

    add-int/lit8 v1, v7, 0x10

    iget v13, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->y:I

    if-ne v1, v13, :cond_15

    const/4 v13, 0x1

    goto :goto_d

    :cond_14
    move/from16 v21, v1

    :cond_15
    const/4 v13, 0x0

    .line 160
    :goto_d
    add-int/lit8 v1, v0, 0x64

    mul-int/lit8 v22, v0, 0x8

    add-int/lit8 v4, v4, 0x6

    invoke-static {v12, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v23

    move/from16 v24, v0

    move-object/from16 v0, p0

    move/from16 v4, v21

    move-object/from16 v21, v12

    move v12, v2

    move v2, v5

    move-object v5, v3

    move v3, v7

    move v7, v4

    move/from16 v17, v12

    const/16 v12, 0x80

    move/from16 v4, v22

    move-object v12, v5

    const/16 v18, 0x0

    move/from16 v5, v23

    move-object/from16 v23, v14

    const/16 v14, 0x20

    move/from16 v29, v7

    const/16 v16, 0xf

    move v7, v13

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->group(IIIIIIZ)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;

    move-result-object v0

    .line 161
    if-eqz v0, :cond_17

    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 157
    :cond_16
    move/from16 v24, v0

    move/from16 v29, v1

    move/from16 v17, v2

    move/from16 v16, v7

    move-object/from16 v21, v12

    move-object/from16 v23, v14

    const/16 v14, 0x20

    const/16 v18, 0x0

    move-object v12, v3

    .line 156
    :cond_17
    :goto_e
    add-int/lit8 v0, v24, 0x1

    move-object v3, v12

    move v6, v14

    move/from16 v7, v16

    move/from16 v2, v17

    move-object/from16 v12, v21

    move-object/from16 v14, v23

    move/from16 v1, v29

    const/16 v4, 0x80

    const/4 v5, 0x4

    const/16 v13, 0x10

    goto/16 :goto_c

    .line 163
    :cond_18
    move/from16 v29, v1

    move/from16 v17, v2

    move-object v12, v3

    move/from16 v16, v7

    move-object/from16 v23, v14

    const/16 v18, 0x0

    move v14, v6

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->normalActors([B)Z

    move-result v0

    const/16 v13, 0xc8

    if-eqz v0, :cond_1f

    .line 164
    if-gt v15, v14, :cond_1d

    move/from16 v7, v18

    :goto_f
    if-ge v7, v15, :cond_1d

    invoke-direct {v8, v9, v11, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->npc(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;[BI)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 165
    mul-int/lit8 v0, v7, 0x20

    add-int/lit16 v0, v0, 0x200

    add-int/lit8 v1, v0, 0xf

    invoke-static {v11, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v1

    and-int/lit8 v1, v1, 0xf

    .line 166
    aget v2, v23, v1

    if-gez v2, :cond_19

    move/from16 v21, v7

    goto :goto_10

    .line 167
    :cond_19
    add-int/lit8 v2, v0, 0x4

    invoke-static {v11, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v6

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->specialActor(I)Z

    move-result v2

    if-eqz v2, :cond_1a

    move/from16 v21, v7

    goto :goto_10

    .line 168
    :cond_1a
    add-int/lit8 v2, v0, 0x2

    invoke-static {v11, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->word([BI)I

    move-result v2

    invoke-static {v11, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->word([BI)I

    move-result v3

    mul-int/lit8 v4, v1, 0x8

    add-int/lit8 v0, v0, 0x6

    invoke-static {v11, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v5

    const/16 v19, 0x0

    move-object/from16 v0, p0

    move v1, v7

    move/from16 v21, v7

    move/from16 v7, v19

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->group(IIIIIIZ)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;

    move-result-object v0

    .line 169
    if-eqz v0, :cond_1c

    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 164
    :cond_1b
    move/from16 v21, v7

    :cond_1c
    :goto_10
    add-int/lit8 v7, v21, 0x1

    goto :goto_f

    .line 171
    :cond_1d
    const/16 v0, 0x54e

    invoke-static {v10, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v0

    const/16 v1, 0x80

    and-int/2addr v0, v1

    if-nez v0, :cond_1e

    move/from16 v0, v17

    const/4 v1, 0x4

    if-ge v0, v1, :cond_20

    const/16 v2, 0x553

    invoke-static {v10, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v2

    if-lez v2, :cond_20

    .line 172
    const/16 v2, 0xdb4

    invoke-static {v10, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v2

    and-int/lit8 v2, v2, 0x3

    const/4 v3, 0x2

    mul-int/2addr v2, v3

    const/16 v3, 0xdba

    invoke-static {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    const/4 v4, 0x1

    and-int/2addr v3, v4

    add-int/2addr v2, v3

    .line 173
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;

    iget v5, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->x:I

    add-int/lit8 v5, v5, -0x8

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->y:I

    const/16 v7, 0x10

    sub-int/2addr v6, v7

    invoke-direct {v3, v13, v5, v6, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;-><init>(IIIZ)V

    .line 174
    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->attributes:[B

    move/from16 v5, v29

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v4

    mul-int/2addr v0, v14

    mul-int/2addr v2, v1

    add-int/2addr v0, v2

    .line 175
    iget-object v2, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->pieces:Ljava/util/List;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->x:I

    add-int/lit8 v6, v6, -0x8

    iget v7, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->y:I

    const/16 v17, 0x10

    add-int/lit8 v7, v7, -0x10

    invoke-direct {v5, v6, v7, v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;-><init>(IIII)V

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 176
    iget-object v2, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->pieces:Ljava/util/List;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->x:I

    iget v7, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->y:I

    add-int/lit8 v7, v7, -0x10

    const/16 v17, 0x2

    add-int/lit8 v0, v0, 0x2

    invoke-direct {v5, v6, v7, v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;-><init>(IIII)V

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v12, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11

    .line 171
    :cond_1e
    const/4 v1, 0x4

    goto :goto_11

    .line 163
    :cond_1f
    const/4 v1, 0x4

    .line 179
    :cond_20
    :goto_11
    new-instance v7, Ljava/util/ArrayList;

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->rawActors:Ljava/util/List;

    invoke-direct {v7, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 180
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->rawActors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v2, v0, [Z

    .line 181
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 182
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_12
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;

    .line 183
    nop

    .line 184
    iget-object v14, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->pieces:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    move/from16 v19, v18

    :goto_13
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_24

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v1, v21

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;

    .line 185
    iget v13, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->x:I

    iget v12, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraX:I

    sub-int/2addr v13, v12

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->y:I

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraY:I

    sub-int/2addr v12, v6

    .line 186
    add-int/lit8 v6, v13, 0x8

    if-lez v6, :cond_23

    const/16 v6, 0xa0

    if-ge v13, v6, :cond_23

    add-int/lit8 v13, v12, 0x10

    if-lez v13, :cond_23

    const/16 v13, 0x90

    if-lt v12, v13, :cond_21

    goto :goto_14

    .line 187
    :cond_21
    add-int/lit8 v19, v19, 0x1

    iget-object v12, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->rawActors:Ljava/util/List;

    iget v13, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraX:I

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraY:I

    invoke-static {v12, v1, v13, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->find(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;II)I

    move-result v1

    if-gez v1, :cond_22

    move/from16 v1, v18

    goto :goto_15

    .line 188
    :cond_22
    const/4 v1, 0x4

    const/16 v13, 0xc8

    goto :goto_13

    .line 184
    :cond_23
    :goto_14
    const/4 v1, 0x4

    const/16 v13, 0xc8

    goto :goto_13

    :cond_24
    const/4 v1, 0x1

    .line 189
    :goto_15
    if-lez v19, :cond_28

    .line 190
    if-nez v1, :cond_25

    const/4 v1, 0x4

    const/16 v13, 0xc8

    const/16 v14, 0x20

    goto :goto_12

    .line 191
    :cond_25
    iget-object v1, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->pieces:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_27

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;

    .line 192
    iget v12, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraX:I

    iget v13, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraY:I

    invoke-static {v7, v6, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->find(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;II)I

    move-result v6

    if-gez v6, :cond_26

    goto :goto_16

    .line 193
    :cond_26
    const/4 v12, 0x1

    aput-boolean v12, v2, v6

    .line 194
    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;

    .line 195
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;

    iget v12, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->index:I

    move-object/from16 v19, v1

    iget v1, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->rawY:I

    move-object/from16 v25, v4

    iget v4, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->rawX:I

    iget v8, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->tile:I

    move-object/from16 v26, v11

    iget v11, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->flags:I

    move/from16 v27, v15

    iget v15, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->height:I

    move-object/from16 v42, v10

    iget v10, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->screenX:I

    move-object/from16 v43, v2

    iget v2, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->screenY:I

    move/from16 v44, v0

    iget v0, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->worldX:I

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->worldY:I

    const/16 v40, 0x1

    move-object/from16 v45, v3

    iget-boolean v3, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->player:Z

    move-object/from16 v29, v14

    move/from16 v30, v12

    move/from16 v31, v1

    move/from16 v32, v4

    move/from16 v33, v8

    move/from16 v34, v11

    move/from16 v35, v15

    move/from16 v36, v10

    move/from16 v37, v2

    move/from16 v38, v0

    move/from16 v39, v13

    move/from16 v41, v3

    invoke-direct/range {v29 .. v41}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;-><init>(IIIIIIIIIIZZ)V

    invoke-interface {v7, v6, v14}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 197
    move-object/from16 v8, p0

    move-object/from16 v1, v19

    move-object/from16 v4, v25

    move-object/from16 v11, v26

    move/from16 v15, v27

    move-object/from16 v10, v42

    move-object/from16 v2, v43

    move/from16 v0, v44

    move-object/from16 v3, v45

    goto :goto_16

    :cond_27
    move/from16 v44, v0

    move-object/from16 v43, v2

    move-object/from16 v45, v3

    move-object/from16 v25, v4

    move-object/from16 v42, v10

    move-object/from16 v26, v11

    move/from16 v27, v15

    move-object/from16 v0, v45

    const/16 v1, 0xc8

    goto :goto_17

    .line 198
    :cond_28
    move/from16 v44, v0

    move-object/from16 v43, v2

    move-object/from16 v45, v3

    move-object/from16 v25, v4

    move-object/from16 v42, v10

    move-object/from16 v26, v11

    move/from16 v27, v15

    iget-boolean v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    if-nez v0, :cond_2a

    iget v0, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->id:I

    const/16 v1, 0x64

    if-lt v0, v1, :cond_2a

    iget v0, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->id:I

    const/16 v1, 0xc8

    if-ge v0, v1, :cond_29

    move-object/from16 v0, v45

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_17

    :cond_29
    move-object/from16 v0, v45

    goto :goto_17

    :cond_2a
    move-object/from16 v0, v45

    const/16 v1, 0xc8

    .line 199
    :goto_17
    move-object/from16 v8, p0

    move-object v3, v0

    move v13, v1

    move-object/from16 v4, v25

    move-object/from16 v11, v26

    move/from16 v15, v27

    move-object/from16 v10, v42

    move-object/from16 v2, v43

    move/from16 v0, v44

    const/4 v1, 0x4

    const/16 v14, 0x20

    goto/16 :goto_12

    .line 200
    :cond_2b
    move/from16 v44, v0

    move-object/from16 v43, v2

    move-object v0, v3

    move-object/from16 v42, v10

    move-object/from16 v26, v11

    move/from16 v27, v15

    move/from16 v5, v18

    const/4 v4, 0x1

    :goto_18
    move/from16 v1, v44

    if-ge v5, v1, :cond_2c

    aget-boolean v2, v43, v5

    and-int/2addr v4, v2

    add-int/lit8 v5, v5, 0x1

    move/from16 v44, v1

    goto :goto_18

    .line 201
    :cond_2c
    if-eqz v4, :cond_2f

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;

    .line 202
    nop

    .line 203
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->pieces:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move/from16 v5, v18

    :goto_1a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;

    .line 204
    invoke-static {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->findWorld(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;)I

    move-result v4

    if-ltz v4, :cond_2d

    add-int/lit8 v5, v5, 0x1

    goto :goto_1a

    .line 205
    :cond_2d
    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->x:I

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraX:I

    sub-int v36, v4, v6

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->y:I

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraY:I

    sub-int v37, v4, v6

    .line 206
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->id:I

    const/4 v8, 0x4

    mul-int/2addr v6, v8

    add-int/lit8 v6, v6, 0x28

    add-int v30, v6, v5

    add-int/lit8 v6, v37, 0x10

    and-int/lit16 v6, v6, 0xff

    add-int/lit8 v10, v36, 0x8

    and-int/lit16 v10, v10, 0xff

    iget v11, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->tile:I

    iget v12, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->flags:I

    iget v13, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->x:I

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->y:I

    const/16 v40, 0x1

    iget-boolean v14, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->player:Z

    const/16 v35, 0x10

    move-object/from16 v29, v4

    move/from16 v31, v6

    move/from16 v32, v10

    move/from16 v33, v11

    move/from16 v34, v12

    move/from16 v38, v13

    move/from16 v39, v3

    move/from16 v41, v14

    invoke-direct/range {v29 .. v41}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;-><init>(IIIIIIIIIIZZ)V

    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 207
    add-int/lit8 v5, v5, 0x1

    .line 208
    goto :goto_1a

    .line 209
    :cond_2e
    const/4 v8, 0x4

    goto :goto_19

    .line 210
    :cond_2f
    invoke-static/range {v42 .. v42}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->normalActors([B)Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-boolean v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    if-nez v0, :cond_3d

    move/from16 v8, v27

    const/16 v0, 0x20

    if-gt v8, v0, :cond_3d

    move/from16 v10, v18

    :goto_1b
    if-ge v10, v8, :cond_3d

    .line 211
    mul-int/lit8 v0, v10, 0x20

    add-int/lit16 v0, v0, 0x200

    add-int/lit8 v1, v0, 0x4

    move-object/from16 v11, v26

    invoke-static {v11, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v12

    add-int/lit8 v1, v0, 0x6

    invoke-static {v11, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v5

    add-int/lit8 v1, v0, 0x7

    invoke-static {v11, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v13

    .line 212
    and-int/lit16 v1, v5, 0x80

    if-nez v1, :cond_3c

    and-int/lit8 v1, v13, 0x30

    if-nez v1, :cond_3c

    const/16 v1, 0x81

    if-eq v12, v1, :cond_3c

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->specialActor(I)Z

    move-result v1

    if-eqz v1, :cond_30

    const/16 v17, 0x10

    move-object v2, v7

    move/from16 v27, v8

    move-object/from16 v26, v11

    move-object/from16 v7, p0

    goto/16 :goto_20

    .line 213
    :cond_30
    add-int/lit8 v1, v0, 0x2

    invoke-static {v11, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->word([BI)I

    move-result v2

    invoke-static {v11, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->word([BI)I

    move-result v3

    invoke-static {v9, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->roomVisible(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;II)Z

    move-result v1

    if-nez v1, :cond_31

    const/16 v17, 0x10

    move-object v2, v7

    move/from16 v27, v8

    move-object/from16 v26, v11

    move-object/from16 v7, p0

    goto/16 :goto_20

    .line 214
    :cond_31
    add-int/lit8 v0, v0, 0xf

    invoke-static {v11, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v0

    and-int/lit8 v0, v0, 0xf

    mul-int/lit8 v14, v0, 0x8

    .line 215
    const/4 v15, 0x0

    move-object/from16 v0, p0

    move v1, v10

    move v4, v14

    move/from16 v27, v8

    const/16 v8, 0xa0

    move v6, v12

    move-object/from16 v46, v7

    move v7, v15

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->group(IIIIIIZ)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;

    move-result-object v0

    .line 216
    if-nez v0, :cond_32

    const/16 v17, 0x10

    move-object/from16 v7, p0

    move-object/from16 v26, v11

    move-object/from16 v2, v46

    goto/16 :goto_20

    .line 217
    :cond_32
    nop

    .line 218
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->pieces:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->x:I

    iget v4, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraX:I

    sub-int/2addr v3, v4

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->y:I

    iget v5, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraY:I

    sub-int/2addr v4, v5

    .line 219
    add-int/lit8 v5, v3, 0x8

    if-lez v5, :cond_33

    if-ge v3, v8, :cond_33

    add-int/lit8 v3, v4, 0x10

    if-lez v3, :cond_33

    const/16 v3, 0x90

    if-ge v4, v3, :cond_33

    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->rawActors:Ljava/util/List;

    iget v4, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraX:I

    iget v5, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraY:I

    invoke-static {v3, v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->find(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;II)I

    move-result v2

    if-gez v2, :cond_33

    move/from16 v5, v18

    goto :goto_1d

    .line 220
    :cond_33
    goto :goto_1c

    .line 218
    :cond_34
    const/4 v5, 0x1

    .line 221
    :goto_1d
    if-nez v5, :cond_35

    const/16 v17, 0x10

    move-object/from16 v7, p0

    move-object/from16 v26, v11

    move-object/from16 v2, v46

    goto/16 :goto_20

    .line 222
    :cond_35
    mul-int/lit16 v12, v12, 0x200

    and-int/lit8 v1, v13, 0x3

    const/16 v2, 0x80

    mul-int/2addr v1, v2

    add-int/2addr v12, v1

    .line 223
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->pieces:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move/from16 v5, v18

    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;

    .line 224
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->x:I

    iget v4, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraX:I

    sub-int/2addr v3, v4

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->y:I

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraY:I

    sub-int/2addr v4, v6

    .line 225
    add-int/lit8 v6, v3, 0x8

    if-lez v6, :cond_36

    if-ge v3, v8, :cond_36

    add-int/lit8 v7, v4, 0x10

    if-lez v7, :cond_36

    const/16 v7, 0x90

    if-ge v4, v7, :cond_37

    add-int/lit8 v5, v5, 0x1

    goto :goto_1e

    :cond_36
    const/16 v7, 0x90

    .line 226
    :cond_37
    mul-int/lit8 v13, v10, 0x4

    add-int/lit8 v13, v13, 0x28

    add-int/2addr v13, v5

    iget v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->tile:I

    sub-int/2addr v15, v14

    const/16 v17, 0x10

    mul-int/lit8 v15, v15, 0x10

    add-int/2addr v15, v12

    .line 227
    if-ltz v15, :cond_3a

    add-int/lit8 v2, v15, 0x20

    move-object/from16 v7, p0

    iget-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->graphics:[B

    array-length v8, v8

    if-le v2, v8, :cond_38

    move-object/from16 v19, v0

    move-object/from16 v26, v11

    move/from16 v20, v12

    move-object/from16 v2, v46

    goto/16 :goto_1f

    .line 228
    :cond_38
    move-object/from16 v2, v46

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->findWorld(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;)I

    move-result v8

    if-ltz v8, :cond_39

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v46, v2

    const/16 v2, 0x80

    const/16 v8, 0xa0

    goto :goto_1e

    .line 229
    :cond_39
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;

    move-object/from16 v19, v0

    add-int/lit8 v0, v4, 0x10

    and-int/lit16 v0, v0, 0xff

    and-int/lit16 v6, v6, 0xff

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->tile:I

    move-object/from16 v26, v11

    iget v11, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->flags:I

    move/from16 v20, v12

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->x:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->y:I

    const/16 v39, 0x1

    const/16 v40, 0x0

    const/16 v34, 0x10

    move-object/from16 v28, v8

    move/from16 v29, v13

    move/from16 v30, v0

    move/from16 v31, v6

    move/from16 v32, v9

    move/from16 v33, v11

    move/from16 v35, v3

    move/from16 v36, v4

    move/from16 v37, v12

    move/from16 v38, v1

    invoke-direct/range {v28 .. v40}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;-><init>(IIIIIIIIIIZZ)V

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 230
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->originalParts:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x1

    .line 231
    move-object/from16 v9, p1

    move-object/from16 v46, v2

    move-object/from16 v0, v19

    move/from16 v12, v20

    move-object/from16 v11, v26

    const/16 v2, 0x80

    const/16 v8, 0xa0

    goto/16 :goto_1e

    .line 227
    :cond_3a
    move-object/from16 v7, p0

    move-object/from16 v19, v0

    move-object/from16 v26, v11

    move/from16 v20, v12

    move-object/from16 v2, v46

    :goto_1f
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v9, p1

    move-object/from16 v46, v2

    move-object/from16 v0, v19

    move/from16 v12, v20

    move-object/from16 v11, v26

    const/16 v2, 0x80

    const/16 v8, 0xa0

    goto/16 :goto_1e

    .line 223
    :cond_3b
    const/16 v17, 0x10

    move-object/from16 v7, p0

    move-object/from16 v26, v11

    move-object/from16 v2, v46

    goto :goto_20

    .line 212
    :cond_3c
    const/16 v17, 0x10

    move-object v2, v7

    move/from16 v27, v8

    move-object/from16 v26, v11

    move-object/from16 v7, p0

    .line 210
    :goto_20
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v9, p1

    move-object v7, v2

    move/from16 v8, v27

    goto/16 :goto_1b

    :cond_3d
    move-object v2, v7

    move-object/from16 v7, p0

    .line 234
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->cachedActors:Ljava/util/List;

    .line 235
    return-void

    .line 139
    :cond_3e
    move-object v7, v8

    :goto_21
    return-void
.end method

.method static roomVisible(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;II)Z
    .locals 3

    .line 113
    const/4 v0, 0x0

    if-ltz p1, :cond_5

    if-ltz p2, :cond_5

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->widthTiles:I

    mul-int/lit8 v1, v1, 0x10

    if-ge p1, v1, :cond_5

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->heightTiles:I

    mul-int/lit8 v1, v1, 0x10

    if-lt p2, v1, :cond_0

    goto :goto_0

    .line 114
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v2, 0xcb1

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    return v2

    .line 116
    :cond_1
    shr-int/lit8 p2, p2, 0x4

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->widthTiles:I

    mul-int/2addr p2, v1

    shr-int/lit8 p1, p1, 0x4

    add-int/2addr p2, p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->wramBanks:[[B

    aget-object p1, p1, v2

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result p1

    and-int/lit8 p1, p1, 0x1e

    shr-int/2addr p1, v2

    .line 117
    const/16 p2, 0xf

    if-ne p1, p2, :cond_2

    return v2

    .line 118
    :cond_2
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v1, 0xcee

    invoke-static {p2, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result p2

    and-int/2addr p2, v2

    if-eqz p2, :cond_3

    if-eqz p1, :cond_3

    move p1, v2

    .line 119
    :cond_3
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 p2, 0xc89

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result p0

    if-ne p1, p0, :cond_4

    move v0, v2

    :cond_4
    return v0

    .line 113
    :cond_5
    :goto_0
    return v0
.end method

.method private static scriptGlyph([B[BI)I
    .locals 7

    .line 38
    mul-int/lit8 p2, p2, 0x10

    add-int/lit16 p2, p2, 0x600

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v0

    add-int/lit8 v1, p2, 0x1

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v1

    .line 39
    const/16 v2, 0x580

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    and-int/lit16 v3, v3, 0x80

    const/4 v4, -0x1

    if-eqz v3, :cond_8

    add-int/lit8 v3, p2, 0xb

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    const/16 v5, 0xfe

    if-eq v3, v5, :cond_8

    add-int/lit8 v3, p2, 0x7

    .line 40
    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_8

    add-int/lit8 v3, p2, 0xe

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v3

    and-int/lit16 v3, v3, 0xc0

    if-eqz v3, :cond_0

    goto :goto_5

    .line 41
    :cond_0
    const/4 v3, 0x1

    if-le v0, v3, :cond_5

    .line 42
    and-int/lit8 v5, v0, 0x7f

    .line 43
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_4

    const/16 v0, 0x553

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v0

    if-ge v5, v0, :cond_4

    const/4 v0, 0x4

    if-lt v5, v0, :cond_1

    goto :goto_1

    .line 44
    :cond_1
    add-int/lit16 v6, v5, 0x54f

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v6

    if-ne v1, v6, :cond_5

    .line 45
    add-int/lit16 v5, v5, 0x554

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v1

    .line 46
    if-ge v1, v0, :cond_3

    const/16 v0, 0x549

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v0

    and-int/lit8 v0, v0, 0x3f

    if-nez v0, :cond_3

    mul-int/lit8 v0, v1, 0x48

    add-int/2addr v0, v2

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v0

    and-int/2addr v0, v3

    if-eqz v0, :cond_2

    goto :goto_0

    .line 47
    :cond_2
    add-int/lit16 v1, v1, 0x54f

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v1

    goto :goto_2

    .line 46
    :cond_3
    :goto_0
    return v4

    .line 43
    :cond_4
    :goto_1
    return v4

    .line 50
    :cond_5
    :goto_2
    const/4 p0, 0x0

    :goto_3
    const/16 v0, 0x8

    if-ge v3, v0, :cond_6

    add-int v0, p2, v3

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v0

    or-int/2addr p0, v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_6
    if-nez p0, :cond_7

    goto :goto_4

    :cond_7
    move v4, v1

    :goto_4
    return v4

    .line 40
    :cond_8
    :goto_5
    return v4
.end method

.method private static source([IIII)V
    .locals 1

    .line 95
    mul-int/lit16 p2, p2, 0x200

    mul-int/lit16 p3, p3, 0x80

    add-int/2addr p2, p3

    .line 96
    aget p3, p0, p1

    const/4 v0, -0x1

    if-ne p3, v0, :cond_0

    aput p2, p0, p1

    goto :goto_0

    .line 97
    :cond_0
    aget p3, p0, p1

    if-eq p3, p2, :cond_1

    const/4 p2, -0x2

    aput p2, p0, p1

    .line 98
    :cond_1
    :goto_0
    return-void
.end method

.method private static specialActor(I)Z
    .locals 2

    .line 237
    const/16 v0, 0x80

    const/4 v1, 0x0

    if-lt p0, v0, :cond_4

    const/16 v0, 0x90

    if-lt p0, v0, :cond_0

    goto :goto_0

    .line 238
    :cond_0
    const/16 v0, 0x82

    if-lt p0, v0, :cond_1

    const/16 v0, 0x8a

    if-le p0, v0, :cond_2

    :cond_1
    const/16 v0, 0x8d

    if-ne p0, v0, :cond_3

    :cond_2
    const/4 v1, 0x1

    :cond_3
    return v1

    .line 237
    :cond_4
    :goto_0
    return v1
.end method

.method private static u([BI)I
    .locals 0

    .line 28
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method static whollyOffscreen(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Z
    .locals 3

    .line 122
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->pieces:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->x:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraX:I

    sub-int/2addr v1, v2

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->y:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraY:I

    sub-int/2addr v0, v2

    add-int/lit8 v2, v1, 0x8

    if-lez v2, :cond_0

    const/16 v2, 0xa0

    if-ge v1, v2, :cond_0

    add-int/lit8 v1, v0, 0x10

    if-lez v1, :cond_0

    const/16 v1, 0x90

    if-ge v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 123
    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private static word([BI)I
    .locals 1

    .line 29
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method public declared-synchronized actorTiles(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;)[B
    .locals 1

    monitor-enter p0

    .line 109
    :try_start_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->prepare(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->originalParts:Ljava/util/Map;

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->index:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 110
    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->graphics:[B

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/lit8 p1, p1, 0x20

    invoke-static {p2, v0, p1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-object p1

    .line 108
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized actors(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 105
    :try_start_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->prepare(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->cachedActors:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 105
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized bank1Tiles(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)[B
    .locals 2

    monitor-enter p0

    .line 101
    if-eqz p1, :cond_0

    :try_start_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram1:[B

    array-length v0, v0

    const/16 v1, 0x2000

    if-ne v0, v1, :cond_0

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram1:[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 102
    :cond_0
    :try_start_1
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->prepare(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->cachedBank1:[B
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    .line 100
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public fallbackReason()Ljava/lang/String;
    .locals 1

    .line 27
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->supported:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const-string v0, "Original actor graphics are unavailable"

    :goto_0
    return-object v0
.end method

.method public isSupported()Z
    .locals 1

    .line 26
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;->supported:Z

    return v0
.end method
