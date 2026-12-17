.class public final Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;
.super Ljava/lang/Object;
.source "DsvEntities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Entity"
.end annotation


# instance fields
.field public final candle:Z

.field public final dead:Z

.field public final drawing:Z

.field public final enemy:Z

.field public final flipX:Z

.field public final flipY:Z

.field public final gate:Z

.field public final hidden:Z

.field public final hp:I

.field public final index:I

.field public final motion:I

.field public final platform:Z

.field public final spriteFrame:I

.field public final state:I

.field public final subtype:I

.field public final uniqueId:I

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(ZZZZIIFFIIIZIZIZI)V
    .locals 5

    .line 96
    move-object v0, p0

    move/from16 v1, p17

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    move v2, p1

    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->enemy:Z

    move v2, p2

    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->candle:Z

    move v2, p3

    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->platform:Z

    move v2, p4

    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->gate:Z

    .line 98
    move v2, p5

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->subtype:I

    move v2, p6

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->index:I

    move v2, p7

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->x:F

    move v2, p8

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->y:F

    .line 99
    move v2, p9

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->uniqueId:I

    move v2, p10

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->state:I

    move/from16 v2, p11

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->spriteFrame:I

    move/from16 v2, p12

    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->drawing:Z

    .line 100
    move/from16 v2, p13

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->motion:I

    move/from16 v2, p14

    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->hidden:Z

    .line 101
    move/from16 v2, p15

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->hp:I

    .line 102
    move/from16 v2, p16

    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->dead:Z

    .line 103
    and-int/lit8 v2, v1, 0x40

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->flipX:Z

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->flipY:Z

    .line 104
    return-void
.end method
