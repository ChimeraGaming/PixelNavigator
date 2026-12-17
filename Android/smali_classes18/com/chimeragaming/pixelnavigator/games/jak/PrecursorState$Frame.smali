.class public final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;
.super Ljava/lang/Object;
.source "PrecursorState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Frame"
.end annotation


# instance fields
.field final actorTable:I

.field public final cameraYaw:F

.field public final facingYaw:F

.field final level:I

.field final light:I

.field private final orbs:[I

.field final particleTicks:I

.field final pose:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;

.field public final scene:Ljava/lang/String;

.field private final taskFlags:[B

.field final totalOrbs:I

.field public final x:F

.field public final y:F

.field public final z:F


# direct methods
.method constructor <init>(Ljava/lang/String;FFF[I[BIII)V
    .locals 11

    .line 697
    const/high16 v10, 0x7fc00000    # Float.NaN

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    invoke-direct/range {v0 .. v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;-><init>(Ljava/lang/String;FFF[I[BIIIF)V

    .line 698
    return-void
.end method

.method constructor <init>(Ljava/lang/String;FFF[I[BIIIF)V
    .locals 12

    .line 702
    const/4 v11, -0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {v0 .. v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;-><init>(Ljava/lang/String;FFF[I[BIIIFI)V

    .line 703
    return-void
.end method

.method constructor <init>(Ljava/lang/String;FFF[I[BIIIFI)V
    .locals 14

    .line 707
    const/4 v12, 0x0

    const v13, 0xffffff

    move-object v0, p0

    move-object v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    invoke-direct/range {v0 .. v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;-><init>(Ljava/lang/String;FFF[I[BIIIFILcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;I)V

    .line 708
    return-void
.end method

.method constructor <init>(Ljava/lang/String;FFF[I[BIIIFILcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;I)V
    .locals 15

    .line 712
    const/high16 v14, 0x7fc00000    # Float.NaN

    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move-object/from16 v12, p12

    move/from16 v13, p13

    invoke-direct/range {v0 .. v14}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;-><init>(Ljava/lang/String;FFF[I[BIIIFILcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;IF)V

    .line 713
    return-void
.end method

.method constructor <init>(Ljava/lang/String;FFF[I[BIIIFILcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;IF)V
    .locals 0

    .line 716
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 717
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->scene:Ljava/lang/String;

    .line 718
    iput p14, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->facingYaw:F

    .line 719
    iput-object p12, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->pose:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;

    .line 720
    iput p13, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->light:I

    .line 721
    iput p11, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->particleTicks:I

    .line 722
    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->cameraYaw:F

    .line 723
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->x:F

    .line 724
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->y:F

    .line 725
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->z:F

    .line 726
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->orbs:[I

    .line 727
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->taskFlags:[B

    .line 728
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->totalOrbs:I

    .line 729
    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->level:I

    .line 730
    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->actorTable:I

    .line 731
    return-void
.end method


# virtual methods
.method public cell(I)I
    .locals 1

    .line 738
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->taskFlags:[B

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    if-lt p1, v0, :cond_1

    const/16 v0, 0x74

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 739
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->taskFlags:[B

    mul-int/lit8 p1, p1, 0x10

    add-int/lit8 p1, p1, 0x10

    add-int/lit8 p1, p1, 0x9

    aget-byte p1, v0, p1

    and-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 738
    :cond_1
    :goto_0
    const/4 p1, -0x1

    :goto_1
    return p1
.end method

.method public flies(I)I
    .locals 1

    .line 743
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->taskFlags:[B

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    if-lt p1, v0, :cond_1

    const/16 v0, 0x74

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 744
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->taskFlags:[B

    mul-int/lit8 p1, p1, 0x10

    add-int/lit8 p1, p1, 0x10

    add-int/lit8 p1, p1, 0x1

    aget-byte p1, v0, p1

    and-int/lit8 p1, p1, 0x7f

    goto :goto_1

    .line 743
    :cond_1
    :goto_0
    const/4 p1, -0x1

    :goto_1
    return p1
.end method

.method public orbCount(I)I
    .locals 1

    .line 734
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->orbs:[I

    aget p1, v0, p1

    return p1
.end method
