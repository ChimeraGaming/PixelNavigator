.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;
.super Ljava/lang/Object;
.source "FinalFantasyIVState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Actor"
.end annotation


# instance fields
.field public final animationSelector:I

.field public final chunkLimit:I

.field public final chunks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;",
            ">;"
        }
    .end annotation
.end field

.field public final direction:I

.field public final drawBucket:I

.field public final drawOffsetX:I

.field public final drawOffsetY:I

.field public final flags:I

.field public final frame:I

.field public final graphicsAddress:J

.field public final hardwarePosition:Z

.field public final hidden:Z

.field public final horizontalFlip:Z

.field public final index:I

.field public final layoutAddress:J

.field public final packedAttributes:I

.field public final paletteBank:I

.field public final player:Z

.field public final renderFlags:I

.field public final spriteId:I

.field public final tiles:[B

.field public final worldX:F

.field public final worldY:F

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(IIIIIFFZZIIIIIIJJ[BLjava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIIFFZZIIIIIIJJ[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;",
            ">;)V"
        }
    .end annotation

    .line 263
    move-object v0, p0

    move v1, p6

    move v2, p7

    move/from16 v3, p13

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 260
    const/4 v4, -0x1

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->frame:I

    .line 264
    move v4, p1

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->index:I

    move v4, p2

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->spriteId:I

    move v4, p3

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->animationSelector:I

    move v4, p4

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->direction:I

    move v4, p5

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->flags:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->worldX:F

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->worldY:F

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->x:F

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->y:F

    .line 265
    move v1, p8

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->player:Z

    move v1, p9

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->hidden:Z

    const/4 v1, 0x0

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->drawOffsetX:I

    move v2, p10

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->drawOffsetY:I

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->hardwarePosition:Z

    move/from16 v2, p11

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->paletteBank:I

    move/from16 v2, p12

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->packedAttributes:I

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->renderFlags:I

    move/from16 v2, p14

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->drawBucket:I

    move/from16 v2, p15

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunkLimit:I

    const/4 v2, 0x1

    and-int/2addr v3, v2

    if-eqz v3, :cond_0

    move v1, v2

    :cond_0
    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->horizontalFlip:Z

    move-wide/from16 v1, p16

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->graphicsAddress:J

    move-wide/from16 v1, p18

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->layoutAddress:J

    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->tiles:[B

    move-object/from16 v1, p21

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunks:Ljava/util/List;

    .line 266
    return-void
.end method

.method private constructor <init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;II)V
    .locals 1

    .line 267
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 260
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->frame:I

    .line 268
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->index:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->index:I

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->spriteId:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->spriteId:I

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->animationSelector:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->animationSelector:I

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->direction:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->direction:I

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->flags:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->flags:I

    .line 269
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->worldX:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->worldX:F

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->worldY:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->worldY:F

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->x:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->x:F

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->y:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->y:F

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->player:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->player:Z

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->hidden:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->hidden:Z

    .line 270
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->drawOffsetX:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->drawOffsetY:I

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->hardwarePosition:Z

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->paletteBank:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->paletteBank:I

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->packedAttributes:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->packedAttributes:I

    .line 271
    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->renderFlags:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->renderFlags:I

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->drawBucket:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->drawBucket:I

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunkLimit:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunkLimit:I

    iget-boolean p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->horizontalFlip:Z

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->horizontalFlip:Z

    .line 272
    iget-wide p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->graphicsAddress:J

    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->graphicsAddress:J

    iget-wide p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->layoutAddress:J

    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->layoutAddress:J

    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->tiles:[B

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->tiles:[B

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunks:Ljava/util/List;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunks:Ljava/util/List;

    .line 273
    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;IILcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$1;)V
    .locals 0

    .line 259
    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;II)V

    return-void
.end method
