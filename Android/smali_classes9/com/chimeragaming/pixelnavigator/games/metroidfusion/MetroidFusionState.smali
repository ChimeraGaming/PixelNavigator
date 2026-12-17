.class public final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;
.super Ljava/lang/Object;
.source "MetroidFusionMemoryReader.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u0007\n\u0002\u0008\u0006\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u001d\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001Be\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0006\u0010\t\u001a\u00020\u0008\u0012\u0006\u0010\n\u001a\u00020\u0003\u0012\u0006\u0010\u000b\u001a\u00020\u0003\u0012\u0006\u0010\u000c\u001a\u00020\u0003\u0012\u0006\u0010\r\u001a\u00020\u0003\u0012\u000c\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u000f\u00a2\u0006\u0004\u0008\u0011\u0010\u0012J\t\u0010!\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\"\u001a\u00020\u0003H\u00c6\u0003J\t\u0010#\u001a\u00020\u0003H\u00c6\u0003J\t\u0010$\u001a\u00020\u0003H\u00c6\u0003J\t\u0010%\u001a\u00020\u0008H\u00c6\u0003J\t\u0010&\u001a\u00020\u0008H\u00c6\u0003J\t\u0010\'\u001a\u00020\u0003H\u00c6\u0003J\t\u0010(\u001a\u00020\u0003H\u00c6\u0003J\t\u0010)\u001a\u00020\u0003H\u00c6\u0003J\t\u0010*\u001a\u00020\u0003H\u00c6\u0003J\u000f\u0010+\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u000fH\u00c6\u0003J}\u0010,\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\u00082\u0008\u0008\u0002\u0010\n\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00032\u0008\u0008\u0002\u0010\r\u001a\u00020\u00032\u000e\u0008\u0002\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u000fH\u00c6\u0001J\u0013\u0010-\u001a\u00020.2\u0008\u0010/\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u00100\u001a\u00020\u0003H\u00d6\u0001J\t\u00101\u001a\u000202H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0014R\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0014R\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0014R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019R\u0011\u0010\t\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0019R\u0011\u0010\n\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0014R\u0011\u0010\u000b\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u0014R\u0011\u0010\u000c\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0014R\u0011\u0010\r\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u0014R\u0017\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010 \u00a8\u00063"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;",
        "",
        "area",
        "",
        "room",
        "mapX",
        "mapY",
        "playerX",
        "",
        "playerY",
        "pose",
        "direction",
        "roomWidth",
        "roomHeight",
        "backgroundLayers",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;",
        "<init>",
        "(IIIIFFIIIILjava/util/List;)V",
        "getArea",
        "()I",
        "getRoom",
        "getMapX",
        "getMapY",
        "getPlayerX",
        "()F",
        "getPlayerY",
        "getPose",
        "getDirection",
        "getRoomWidth",
        "getRoomHeight",
        "getBackgroundLayers",
        "()Ljava/util/List;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "component10",
        "component11",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final area:I

.field private final backgroundLayers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;",
            ">;"
        }
    .end annotation
.end field

.field private final direction:I

.field private final mapX:I

.field private final mapY:I

.field private final playerX:F

.field private final playerY:F

.field private final pose:I

.field private final room:I

.field private final roomHeight:I

.field private final roomWidth:I


# direct methods
.method public constructor <init>(IIIIFFIIIILjava/util/List;)V
    .locals 1
    .param p1, "area"    # I
    .param p2, "room"    # I
    .param p3, "mapX"    # I
    .param p4, "mapY"    # I
    .param p5, "playerX"    # F
    .param p6, "playerY"    # F
    .param p7, "pose"    # I
    .param p8, "direction"    # I
    .param p9, "roomWidth"    # I
    .param p10, "roomHeight"    # I
    .param p11, "backgroundLayers"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIFFIIII",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;",
            ">;)V"
        }
    .end annotation

    const-string v0, "backgroundLayers"

    invoke-static {p11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->area:I

    .line 7
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->room:I

    .line 8
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->mapX:I

    .line 9
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->mapY:I

    .line 10
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->playerX:F

    .line 11
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->playerY:F

    .line 12
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->pose:I

    .line 13
    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->direction:I

    .line 14
    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->roomWidth:I

    .line 15
    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->roomHeight:I

    .line 16
    iput-object p11, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->backgroundLayers:Ljava/util/List;

    .line 5
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;IIIIFFIIIILjava/util/List;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;
    .locals 12

    move-object v0, p0

    move/from16 v1, p12

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->area:I

    goto :goto_0

    :cond_0
    move v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->room:I

    goto :goto_1

    :cond_1
    move v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->mapX:I

    goto :goto_2

    :cond_2
    move v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->mapY:I

    goto :goto_3

    :cond_3
    move/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->playerX:F

    goto :goto_4

    :cond_4
    move/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->playerY:F

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->pose:I

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->direction:I

    goto :goto_7

    :cond_7
    move/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->roomWidth:I

    goto :goto_8

    :cond_8
    move/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->roomHeight:I

    goto :goto_9

    :cond_9
    move/from16 v11, p10

    :goto_9
    and-int/lit16 v1, v1, 0x400

    if-eqz v1, :cond_a

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->backgroundLayers:Ljava/util/List;

    goto :goto_a

    :cond_a
    move-object/from16 v1, p11

    :goto_a
    move p1, v2

    move p2, v3

    move p3, v4

    move/from16 p4, v5

    move/from16 p5, v6

    move/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move/from16 p9, v10

    move/from16 p10, v11

    move-object/from16 p11, v1

    invoke-virtual/range {p0 .. p11}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->copy(IIIIFFIIIILjava/util/List;)Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->area:I

    return v0
.end method

.method public final component10()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->roomHeight:I

    return v0
.end method

.method public final component11()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->backgroundLayers:Ljava/util/List;

    return-object v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->room:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->mapX:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->mapY:I

    return v0
.end method

.method public final component5()F
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->playerX:F

    return v0
.end method

.method public final component6()F
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->playerY:F

    return v0
.end method

.method public final component7()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->pose:I

    return v0
.end method

.method public final component8()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->direction:I

    return v0
.end method

.method public final component9()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->roomWidth:I

    return v0
.end method

.method public final copy(IIIIFFIIIILjava/util/List;)Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIFFIIII",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;"
        }
    .end annotation

    const-string v0, "backgroundLayers"

    move-object/from16 v13, p11

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;

    move-object v1, v0

    move v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move-object/from16 v12, p11

    invoke-direct/range {v1 .. v12}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;-><init>(IIIIFFIIIILjava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->area:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->area:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->room:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->room:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->mapX:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->mapX:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->mapY:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->mapY:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->playerX:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->playerX:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->playerY:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->playerY:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_7

    return v2

    :cond_7
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->pose:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->pose:I

    if-eq v3, v4, :cond_8

    return v2

    :cond_8
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->direction:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->direction:I

    if-eq v3, v4, :cond_9

    return v2

    :cond_9
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->roomWidth:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->roomWidth:I

    if-eq v3, v4, :cond_a

    return v2

    :cond_a
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->roomHeight:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->roomHeight:I

    if-eq v3, v4, :cond_b

    return v2

    :cond_b
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->backgroundLayers:Ljava/util/List;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->backgroundLayers:Ljava/util/List;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    return v2

    :cond_c
    return v0
.end method

.method public final getArea()I
    .locals 1

    .line 6
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->area:I

    return v0
.end method

.method public final getBackgroundLayers()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;",
            ">;"
        }
    .end annotation

    .line 16
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->backgroundLayers:Ljava/util/List;

    return-object v0
.end method

.method public final getDirection()I
    .locals 1

    .line 13
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->direction:I

    return v0
.end method

.method public final getMapX()I
    .locals 1

    .line 8
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->mapX:I

    return v0
.end method

.method public final getMapY()I
    .locals 1

    .line 9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->mapY:I

    return v0
.end method

.method public final getPlayerX()F
    .locals 1

    .line 10
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->playerX:F

    return v0
.end method

.method public final getPlayerY()F
    .locals 1

    .line 11
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->playerY:F

    return v0
.end method

.method public final getPose()I
    .locals 1

    .line 12
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->pose:I

    return v0
.end method

.method public final getRoom()I
    .locals 1

    .line 7
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->room:I

    return v0
.end method

.method public final getRoomHeight()I
    .locals 1

    .line 15
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->roomHeight:I

    return v0
.end method

.method public final getRoomWidth()I
    .locals 1

    .line 14
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->roomWidth:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->area:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->room:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->mapX:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->mapY:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->playerX:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->playerY:F

    invoke-static {v2}, Ljava/lang/Float;->hashCode(F)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->pose:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->direction:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->roomWidth:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->roomHeight:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->backgroundLayers:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 13

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->area:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->room:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->mapX:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->mapY:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->playerX:F

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->playerY:F

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->pose:I

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->direction:I

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->roomWidth:I

    iget v9, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->roomHeight:I

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->backgroundLayers:Ljava/util/List;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "MetroidFusionState(area="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, ", room="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mapX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mapY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", playerX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", playerY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", pose="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", direction="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", roomWidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", roomHeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", backgroundLayers="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
