.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;
.super Ljava/lang/Object;
.source "DragonWarriorState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;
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
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final battle:Z

.field public final brightness:I

.field public final cameraX:I

.field public final cameraY:I

.field public final field:Z

.field public final frame:I

.field public final group:I

.field public final mode:I

.field public final oam:[B

.field public final part:I

.field public final ram:[B

.field public final selection:I

.field public final sprites:[B

.field public final storyFlag:I

.field public final terrain:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;",
            ">;"
        }
    .end annotation
.end field

.field public final tile138:[B

.field public final tile255:[B

.field public final variant:I

.field public final worldPatch:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIZZIIIIIIIII[B[B[B[B[BLjava/util/List;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIZZIIIIIIIII[B[B[B[B[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;",
            ">;)V"
        }
    .end annotation

    .line 98
    move-object v0, p0

    move-object/from16 v1, p15

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    move v2, p1

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->part:I

    move v2, p2

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->mode:I

    move v2, p3

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->selection:I

    move v2, p4

    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->field:Z

    move v2, p5

    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->battle:Z

    move v2, p6

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->group:I

    move v2, p7

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->variant:I

    move v2, p8

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->x:I

    move v2, p9

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->y:I

    move v2, p10

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->cameraX:I

    move/from16 v2, p11

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->cameraY:I

    move/from16 v2, p12

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->frame:I

    move/from16 v2, p13

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->storyFlag:I

    move/from16 v2, p14

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->worldPatch:I

    const/16 v2, 0x135

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v2

    and-int/lit16 v2, v2, 0x80

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    :goto_0
    const/16 v3, 0x13a

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v3

    const/16 v4, 0x1f

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    mul-int/2addr v2, v3

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->brightness:I

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->ram:[B

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->oam:[B

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->sprites:[B

    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->tile138:[B

    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->tile255:[B

    invoke-static/range {p20 .. p20}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->actors:Ljava/util/List;

    invoke-static/range {p21 .. p21}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->terrain:Ljava/util/List;

    .line 100
    return-void
.end method


# virtual methods
.method public mapKey()Ljava/lang/String;
    .locals 3

    .line 101
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->group:I

    if-eqz v0, :cond_0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->group:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->variant:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "local-%02x-%02x"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->part:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->worldPatch:I

    if-nez v0, :cond_1

    const-string v0, "world-1"

    goto :goto_0

    :cond_1
    const-string v0, "world-1-1"

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "world-2-"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->storyFlag:I

    and-int/lit16 v2, v2, 0x80

    if-nez v2, :cond_3

    const/4 v1, 0x0

    :cond_3
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method
