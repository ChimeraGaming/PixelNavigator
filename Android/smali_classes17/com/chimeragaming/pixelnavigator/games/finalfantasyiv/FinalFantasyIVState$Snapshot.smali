.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;
.super Ljava/lang/Object;
.source "FinalFantasyIVState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;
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
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final battle:Z

.field public final cameraX:I

.field public final cameraY:I

.field public final capturedAt:J

.field public final eventFlags:[B

.field public final extendedEventFlags:[B

.field public final field:Z

.field public final gameAddress:J

.field public final height:I

.field public final io:[B

.field public final mapId:I

.field public final mapType:I

.field public final menu:Z

.field public final mode:I

.field public final oam:[B

.field public final palette:[B

.field public final party:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$PartyMember;",
            ">;"
        }
    .end annotation
.end field

.field public final partySlots:[I

.field public final player:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;

.field public final previousMode:I

.field public final statusString:Ljava/lang/String;

.field public final targetMapId:I

.field public final title:Z

.field public final transitioning:Z

.field public final width:I

.field public final world:Z

.field public final worldRecord:I


# direct methods
.method constructor <init>(JIIIIIIIIIILjava/util/List;Ljava/util/List;[I[B[B[B[B[BJ)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JIIIIIIIIII",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$PartyMember;",
            ">;[I[B[B[B[B[BJ)V"
        }
    .end annotation

    .line 284
    move-object v0, p0

    move v1, p3

    move v2, p5

    move v3, p6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 285
    move-wide v4, p1

    iput-wide v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->gameAddress:J

    move-wide/from16 v4, p21

    iput-wide v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->capturedAt:J

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->mode:I

    move v4, p4

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->previousMode:I

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->mapId:I

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->targetMapId:I

    move v4, p7

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->mapType:I

    move v4, p8

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->worldRecord:I

    move/from16 v4, p9

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->width:I

    move/from16 v4, p10

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->height:I

    move/from16 v4, p11

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->cameraX:I

    move/from16 v4, p12

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->cameraY:I

    .line 286
    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v1, v4, :cond_0

    move v4, v6

    goto :goto_0

    :cond_0
    move v4, v5

    :goto_0
    iput-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->field:Z

    const/16 v4, 0xa

    if-ne v1, v4, :cond_1

    move v4, v6

    goto :goto_1

    :cond_1
    move v4, v5

    :goto_1
    iput-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->menu:Z

    const/4 v4, 0x7

    if-eq v1, v4, :cond_3

    const/16 v4, 0x8

    if-ne v1, v4, :cond_2

    goto :goto_2

    :cond_2
    move v4, v5

    goto :goto_3

    :cond_3
    :goto_2
    move v4, v6

    :goto_3
    iput-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->battle:Z

    if-eqz v1, :cond_5

    if-ne v1, v6, :cond_4

    goto :goto_4

    :cond_4
    move v1, v5

    goto :goto_5

    :cond_5
    :goto_4
    move v1, v6

    :goto_5
    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->title:Z

    if-eqz v2, :cond_7

    if-eq v2, v6, :cond_7

    const/4 v1, 0x2

    if-eq v2, v1, :cond_7

    const/16 v1, 0x15e

    if-ne v2, v1, :cond_6

    goto :goto_6

    :cond_6
    move v1, v5

    goto :goto_7

    :cond_7
    :goto_6
    move v1, v6

    :goto_7
    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->world:Z

    .line 287
    if-eq v2, v3, :cond_8

    move v5, v6

    :cond_8
    iput-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->transitioning:Z

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->transitioning:Z

    if-eqz v1, :cond_9

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->field:Z

    if-eqz v1, :cond_9

    const-string v1, "Entering area"

    goto :goto_8

    :cond_9
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->battle:Z

    if-eqz v1, :cond_a

    const-string v1, "Battle"

    goto :goto_8

    :cond_a
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->menu:Z

    if-eqz v1, :cond_b

    const-string v1, "Menu"

    goto :goto_8

    :cond_b
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->title:Z

    if-eqz v1, :cond_c

    const-string v1, "Title"

    goto :goto_8

    :cond_c
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->field:Z

    if-eqz v1, :cond_d

    const-string v1, "Live"

    goto :goto_8

    :cond_d
    const-string v1, "Waiting for gameplay"

    :goto_8
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->statusString:Ljava/lang/String;

    .line 288
    move-object/from16 v1, p13

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->actors:Ljava/util/List;

    invoke-interface/range {p13 .. p13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_e
    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;

    iget-boolean v4, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->player:Z

    if-eqz v4, :cond_e

    move-object v2, v3

    goto :goto_9

    :cond_f
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;

    move-object/from16 v1, p14

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->party:Ljava/util/List;

    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->partySlots:[I

    .line 289
    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->eventFlags:[B

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->extendedEventFlags:[B

    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->palette:[B

    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->oam:[B

    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->io:[B

    .line 290
    return-void
.end method


# virtual methods
.method public eventSwitch(I)Z
    .locals 4

    .line 292
    const/4 v0, 0x0

    if-gez p1, :cond_0

    return v0

    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->eventFlags:[B

    const/16 v2, 0x960

    if-lt p1, v2, :cond_1

    add-int/lit16 p1, p1, -0x960

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->extendedEventFlags:[B

    .line 293
    :cond_1
    if-eqz v1, :cond_2

    ushr-int/lit8 v2, p1, 0x3

    array-length v3, v1

    if-ge v2, v3, :cond_2

    aget-byte v1, v1, v2

    and-int/lit8 p1, p1, 0x7

    const/4 v2, 0x1

    shl-int p1, v2, p1

    and-int/2addr p1, v1

    if-eqz p1, :cond_2

    move v0, v2

    :cond_2
    return v0
.end method
