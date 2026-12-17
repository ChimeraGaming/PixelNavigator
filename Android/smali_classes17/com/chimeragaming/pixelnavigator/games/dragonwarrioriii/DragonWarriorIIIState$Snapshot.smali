.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;
.super Ljava/lang/Object;
.source "DragonWarriorIIIState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final battle:Z

.field public final cameraX:I

.field public final cameraY:I

.field public final field:Z

.field public final header:[B

.field public final headerBank:I

.field public final headerPointer:I

.field public final heightTiles:I

.field public final high:[B

.field public final mapGroup:I

.field public final mapVariant:I

.field public final mode:I

.field public final oam:[B

.field public final palette:[B

.field public final ram:[B

.field public final rawActors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final scene:Z

.field public final scenePhase:I

.field public final scenePlayerKnown:Z

.field public final title:Z

.field public final transitioning:Z

.field public final vram0:[B

.field public final vram1:[B

.field public final widthTiles:I

.field public final world:Z

.field public final wramBanks:[[B

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIIIIIIIIIZZZZZ[[B[B[B[B[BLjava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIIIIIIIIZZZZZ[[B[B[B[B[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;",
            ">;)V"
        }
    .end annotation

    .line 158
    move-object v0, p0

    move v1, p1

    move-object/from16 v2, p17

    move-object/from16 v3, p18

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 159
    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->mode:I

    move v4, p2

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->mapGroup:I

    move v4, p3

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->mapVariant:I

    move v4, p4

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->headerBank:I

    move v4, p5

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->headerPointer:I

    move v4, p6

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->widthTiles:I

    move v4, p7

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->heightTiles:I

    .line 160
    move/from16 v4, p8

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraX:I

    move/from16 v4, p9

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->cameraY:I

    move/from16 v4, p10

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->x:I

    move/from16 v4, p11

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->y:I

    move/from16 v4, p12

    iput-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->field:Z

    move/from16 v4, p13

    iput-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->battle:Z

    move/from16 v4, p14

    iput-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->title:Z

    move/from16 v4, p16

    iput-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    .line 161
    const/4 v4, 0x7

    const/16 v5, 0xcd2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-ne v1, v4, :cond_0

    aget-object v1, v2, v7

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v1

    const/4 v4, 0x3

    if-gt v1, v4, :cond_0

    aget-object v1, v2, v7

    const/16 v4, 0x299

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v1

    if-nez v1, :cond_0

    const/16 v1, 0x40

    invoke-static {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_0

    move v1, v6

    goto :goto_0

    :cond_0
    move v1, v7

    :goto_0
    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->scene:Z

    .line 162
    aget-object v1, v2, v7

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->scenePhase:I

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->scene:Z

    if-eqz v1, :cond_1

    invoke-static/range {p18 .. p19}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->scenePlayerKnown([B[B)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v6

    goto :goto_1

    :cond_1
    move v1, v7

    :goto_1
    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->scenePlayerKnown:Z

    if-eqz p15, :cond_2

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->scene:Z

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    move v6, v7

    :goto_2
    iput-boolean v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->transitioning:Z

    .line 163
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->wramBanks:[[B

    aget-object v1, v2, v7

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->high:[B

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v2, 0x100

    const/16 v3, 0x180

    invoke-static {v1, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->palette:[B

    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->oam:[B

    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram0:[B

    move-object/from16 v1, p21

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram1:[B

    .line 164
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v2, 0xcd3

    const/16 v3, 0xcef

    invoke-static {v1, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->header:[B

    invoke-static/range {p22 .. p22}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->rawActors:Ljava/util/List;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->rawActors:Ljava/util/List;

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->actors:Ljava/util/List;

    .line 165
    return-void
.end method


# virtual methods
.method public mapKey()Ljava/lang/String;
    .locals 3

    .line 167
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->headerBank:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->headerPointer:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "map-%02x-%04x"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public sceneKey()Ljava/lang/String;
    .locals 1

    .line 166
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->scene:Z

    if-eqz v0, :cond_0

    const-string v0, "scene-waterfall"

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public treasureCollected(II)Z
    .locals 0

    .line 179
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->treasureStatus(II)I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return p2
.end method

.method public treasureStatus(II)I
    .locals 2

    .line 171
    const/16 v0, 0xc

    const/4 v1, -0x1

    if-ne p1, v0, :cond_0

    const/16 p1, 0xbbb

    const/16 v0, 0x100

    goto :goto_0

    .line 172
    :cond_0
    const/16 v0, 0xd

    if-ne p1, v0, :cond_1

    const/16 p1, 0xbdb

    const/16 v0, 0x7a

    goto :goto_0

    .line 173
    :cond_1
    const/16 v0, 0x21

    if-lt p1, v0, :cond_2

    const/16 v0, 0x24

    if-gt p1, v0, :cond_2

    const/16 p1, 0xbeb

    const/16 v0, 0x6b

    goto :goto_0

    .line 174
    :cond_2
    const/16 v0, 0x25

    if-ne p1, v0, :cond_6

    const/16 p1, 0xbfb

    const/16 v0, 0x67

    .line 176
    :goto_0
    if-ltz p2, :cond_5

    if-lt p2, v0, :cond_3

    goto :goto_2

    .line 177
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    shr-int/lit8 v1, p2, 0x3

    add-int/2addr p1, v1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result p1

    and-int/lit8 p2, p2, 0x7

    const/4 v0, 0x1

    shl-int p2, v0, p2

    and-int/2addr p1, p2

    if-eqz p1, :cond_4

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :goto_1
    return v0

    .line 176
    :cond_5
    :goto_2
    return v1

    .line 175
    :cond_6
    return v1
.end method
