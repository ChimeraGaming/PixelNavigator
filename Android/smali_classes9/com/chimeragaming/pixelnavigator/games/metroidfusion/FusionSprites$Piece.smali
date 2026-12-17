.class final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;
.super Ljava/lang/Object;
.source "FusionSprites.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Piece"
.end annotation


# instance fields
.field final affine:Z

.field final cos:D

.field final factor:D

.field final flipX:Z

.field final flipY:Z

.field final height:I

.field final outputHeight:I

.field final outputWidth:I

.field final palette:I

.field final sin:D

.field final tile:I

.field final width:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIIIIIZZZZDDD)V
    .locals 6

    .line 154
    move-object v0, p0

    move v1, p3

    move v2, p4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 155
    move v3, p1

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->x:I

    move v3, p2

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->y:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->width:I

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->height:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz p10, :cond_0

    move v5, v3

    goto :goto_0

    :cond_0
    move v5, v4

    :goto_0
    mul-int/2addr v1, v5

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->outputWidth:I

    if-eqz p10, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    mul-int v1, v2, v3

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->outputHeight:I

    .line 156
    move v1, p5

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->tile:I

    move v1, p6

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->palette:I

    move v1, p7

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->flipX:Z

    move v1, p8

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->flipY:Z

    move v1, p9

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->affine:Z

    move-wide/from16 v1, p11

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->cos:D

    move-wide/from16 v1, p13

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->sin:D

    move-wide/from16 v1, p15

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->factor:D

    .line 157
    return-void
.end method
