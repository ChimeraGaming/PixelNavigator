.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;
.super Ljava/lang/Object;
.source "TreJohtoNpcMotion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Tracker"
.end annotation


# instance fields
.field private graphicsId:I

.field private lastScreenX:I

.field private lastScreenY:I

.field private lastScrollX:I

.field private lastScrollY:I

.field private lastTileX:I

.field private lastTileY:I

.field private slot:I

.field private stationarySamples:I

.field private valid:Z

.field private worldX:F

.field private worldY:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->slot:I

    .line 11
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->graphicsId:I

    return-void
.end method

.method private static clamp(FF)F
    .locals 1

    .line 111
    neg-float v0, p1

    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private update([B[BIIII)[F
    .locals 17

    .line 41
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    const/4 v8, 0x0

    if-eqz v1, :cond_b

    array-length v9, v1

    const/16 v10, 0x400

    if-lt v9, v10, :cond_b

    if-eqz v2, :cond_b

    array-length v9, v2

    const/4 v10, 0x4

    if-lt v9, v10, :cond_b

    if-ltz v3, :cond_b

    const/16 v9, 0x80

    if-lt v3, v9, :cond_0

    goto/16 :goto_7

    .line 46
    :cond_0
    mul-int/lit8 v9, v3, 0x8

    .line 47
    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->access$000([BI)I

    move-result v10

    .line 48
    const/4 v11, 0x2

    add-int/2addr v9, v11

    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->access$000([BI)I

    move-result v12

    invoke-static {v10, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->access$100(II)[I

    move-result-object v12

    .line 49
    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->access$200(I)Z

    move-result v13

    if-nez v13, :cond_a

    if-eqz v12, :cond_a

    aget v13, v12, v8

    const/16 v14, 0x10

    if-lt v13, v14, :cond_a

    const/4 v13, 0x1

    aget v15, v12, v13

    if-ge v15, v14, :cond_1

    goto/16 :goto_6

    .line 54
    :cond_1
    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->access$000([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0x1ff

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->access$300(I)I

    move-result v1

    aget v9, v12, v8

    div-int/2addr v9, v11

    add-int/2addr v1, v9

    .line 55
    and-int/lit16 v9, v10, 0xff

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->access$400(I)I

    move-result v9

    aget v10, v12, v13

    add-int/2addr v9, v10

    .line 56
    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->access$000([BI)I

    move-result v10

    and-int/lit16 v10, v10, 0x1ff

    .line 57
    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->access$000([BI)I

    move-result v2

    and-int/lit16 v2, v2, 0x1ff

    .line 58
    iget-boolean v12, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->valid:Z

    if-eqz v12, :cond_2

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->slot:I

    if-ne v3, v12, :cond_2

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->graphicsId:I

    if-ne v4, v12, :cond_2

    move v12, v13

    goto :goto_0

    :cond_2
    move v12, v8

    .line 59
    :goto_0
    if-eqz v12, :cond_8

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastTileX:I

    sub-int v12, v5, v12

    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v12

    if-gt v12, v11, :cond_8

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastTileY:I

    sub-int v12, v6, v12

    .line 60
    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v12

    if-le v12, v11, :cond_3

    goto/16 :goto_4

    .line 65
    :cond_3
    iget v12, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastScrollX:I

    invoke-static {v10, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->access$500(II)I

    move-result v12

    add-int/2addr v12, v1

    iget v14, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastScreenX:I

    sub-int/2addr v12, v14

    .line 66
    iget v14, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastScrollY:I

    invoke-static {v2, v14}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->access$500(II)I

    move-result v14

    add-int/2addr v14, v9

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastScreenY:I

    sub-int/2addr v14, v15

    .line 67
    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v15

    const/16 v7, 0x20

    if-gt v15, v7, :cond_7

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v15

    if-le v15, v7, :cond_4

    goto :goto_3

    .line 73
    :cond_4
    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->worldX:F

    int-to-float v15, v12

    const/high16 v16, 0x41800000    # 16.0f

    div-float v15, v15, v16

    add-float/2addr v7, v15

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->worldX:F

    .line 74
    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->worldY:F

    int-to-float v15, v14

    div-float v15, v15, v16

    add-float/2addr v7, v15

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->worldY:F

    .line 75
    if-nez v12, :cond_5

    if-nez v14, :cond_5

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastScrollX:I

    if-ne v10, v7, :cond_5

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastScrollY:I

    if-ne v2, v7, :cond_5

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastScreenX:I

    if-ne v1, v7, :cond_5

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastScreenY:I

    if-ne v9, v7, :cond_5

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastTileX:I

    if-ne v5, v7, :cond_5

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastTileY:I

    if-ne v6, v7, :cond_5

    move v7, v13

    goto :goto_1

    :cond_5
    move v7, v8

    .line 79
    :goto_1
    if-eqz v7, :cond_6

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->stationarySamples:I

    add-int/2addr v7, v13

    const/4 v12, 0x3

    invoke-static {v7, v12}, Ljava/lang/Math;->min(II)I

    move-result v7

    goto :goto_2

    :cond_6
    move v7, v8

    :goto_2
    iput v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->stationarySamples:I

    .line 80
    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->stationarySamples:I

    if-lt v7, v11, :cond_9

    .line 81
    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->worldX:F

    int-to-float v12, v5

    iget v14, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->worldX:F

    sub-float/2addr v12, v14

    const/high16 v14, 0x3e800000    # 0.25f

    invoke-static {v12, v14}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->clamp(FF)F

    move-result v12

    add-float/2addr v7, v12

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->worldX:F

    .line 82
    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->worldY:F

    int-to-float v12, v6

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->worldY:F

    sub-float/2addr v12, v15

    invoke-static {v12, v14}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->clamp(FF)F

    move-result v12

    add-float/2addr v7, v12

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->worldY:F

    goto :goto_5

    .line 70
    :cond_7
    :goto_3
    iput-boolean v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->valid:Z

    .line 71
    const/4 v1, 0x0

    return-object v1

    .line 61
    :cond_8
    :goto_4
    int-to-float v7, v5

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->worldX:F

    .line 62
    int-to-float v7, v6

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->worldY:F

    .line 63
    iput v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->stationarySamples:I

    .line 86
    :cond_9
    :goto_5
    iput-boolean v13, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->valid:Z

    .line 87
    iput v3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->slot:I

    .line 88
    iput v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->graphicsId:I

    .line 89
    iput v10, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastScrollX:I

    .line 90
    iput v2, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastScrollY:I

    .line 91
    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastScreenX:I

    .line 92
    iput v9, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastScreenY:I

    .line 93
    iput v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastTileX:I

    .line 94
    iput v6, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastTileY:I

    .line 95
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->worldX:F

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->worldY:F

    new-array v3, v11, [F

    aput v1, v3, v8

    aput v2, v3, v13

    return-object v3

    .line 52
    :cond_a
    :goto_6
    const/4 v1, 0x0

    return-object v1

    .line 43
    :cond_b
    :goto_7
    iput-boolean v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->valid:Z

    .line 44
    const/4 v1, 0x0

    return-object v1
.end method


# virtual methods
.method public matches(IIII)Z
    .locals 1

    .line 100
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->slot:I

    if-ne p1, v0, :cond_0

    .line 101
    invoke-virtual {p0, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->matchesRaw(III)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 100
    :goto_0
    return p1
.end method

.method public matchesRaw(III)Z
    .locals 1

    .line 105
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->valid:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->graphicsId:I

    if-ne p1, v0, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastTileX:I

    sub-int/2addr p2, p1

    .line 106
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const/4 p2, 0x2

    if-gt p1, p2, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastTileY:I

    sub-int/2addr p3, p1

    .line 107
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-gt p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 105
    :goto_0
    return p1
.end method

.method public updateIfPlausible([B[BIIFFIII)[F
    .locals 15

    .line 26
    move-object v7, p0

    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->valid:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastTileX:I

    sub-int v0, p8, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v3, 0x2

    if-gt v0, v3, :cond_0

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->lastTileY:I

    sub-int v0, p9, v0

    .line 27
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-le v0, v3, :cond_1

    :cond_0
    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 28
    :goto_0
    iget-boolean v3, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->valid:Z

    if-eqz v3, :cond_3

    iget v3, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->slot:I

    move/from16 v4, p3

    if-ne v4, v3, :cond_4

    iget v3, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->graphicsId:I

    move/from16 v5, p7

    if-ne v5, v3, :cond_5

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    goto :goto_1

    :cond_3
    move/from16 v4, p3

    :cond_4
    move/from16 v5, p7

    .line 31
    :cond_5
    :goto_1
    if-eqz v1, :cond_6

    move-object/from16 v8, p1

    move/from16 v9, p3

    move/from16 v10, p4

    move/from16 v11, p5

    move/from16 v12, p6

    move/from16 v13, p8

    move/from16 v14, p9

    invoke-static/range {v8 .. v14}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->position([BIIFFII)[F

    move-result-object v0

    if-nez v0, :cond_6

    .line 33
    iput-boolean v2, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->valid:Z

    .line 34
    const/4 v0, 0x0

    return-object v0

    .line 36
    :cond_6
    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p7

    move/from16 v5, p8

    move/from16 v6, p9

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->update([B[BIIII)[F

    move-result-object v0

    return-object v0
.end method
