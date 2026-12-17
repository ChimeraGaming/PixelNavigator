.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;
.super Ljava/lang/Object;
.source "PrecursorWorldView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field final bounds:Landroid/graphics/RectF;

.field final id:Ljava/lang/String;

.field final image:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final oceanColor:I

.field final originX:F

.field final originZ:F

.field final unitsToAtlasX:F

.field final unitsToAtlasZ:F


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFFFFFFF)V
    .locals 13

    .line 56
    const/4 v12, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    invoke-direct/range {v0 .. v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFFFFFFFI)V

    .line 57
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFFFFFFFI)V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->id:Ljava/lang/String;

    .line 62
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->name:Ljava/lang/String;

    .line 63
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->image:Ljava/lang/String;

    .line 64
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1, p4, p5, p6, p7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    .line 65
    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->originX:F

    .line 66
    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->originZ:F

    .line 67
    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->unitsToAtlasX:F

    .line 68
    iput p11, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->unitsToAtlasZ:F

    .line 69
    iput p12, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->oceanColor:I

    .line 70
    return-void
.end method
