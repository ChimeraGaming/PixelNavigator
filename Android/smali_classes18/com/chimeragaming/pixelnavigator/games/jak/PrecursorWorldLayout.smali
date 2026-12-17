.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldLayout;
.super Ljava/lang/Object;
.source "PrecursorWorldLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldLayout$Surface;
    }
.end annotation


# static fields
.field static final SURFACE_ROOT:Ljava/lang/String; = "jak_precursor_world/"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static entries(Lorg/json/JSONArray;Ljava/lang/String;)Ljava/util/List;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual/range {p0 .. p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 64
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 65
    const/4 v2, 0x0

    :goto_0
    invoke-virtual/range {p0 .. p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 66
    move-object/from16 v3, p0

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 67
    const-string v5, "id"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 68
    invoke-interface {v1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 69
    const-string v5, "worldToPixel"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 70
    const-string v6, "originX"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v8

    double-to-float v14, v8

    .line 71
    const-string v6, "originZ"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v8

    double-to-float v15, v8

    .line 72
    const-string v6, "width"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    int-to-float v6, v6

    const-string v8, "pixelsPerX"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v8

    double-to-float v8, v8

    div-float/2addr v6, v8

    .line 73
    const-string v8, "height"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    int-to-float v8, v8

    const-string v9, "pixelsPerZ"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v9

    double-to-float v5, v9

    div-float/2addr v8, v5

    .line 74
    invoke-static {v14}, Ljava/lang/Float;->isFinite(F)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-static {v15}, Ljava/lang/Float;->isFinite(F)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-static {v6}, Ljava/lang/Float;->isFinite(F)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 75
    invoke-static {v8}, Ljava/lang/Float;->isFinite(F)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x0

    cmpg-float v9, v6, v5

    if-lez v9, :cond_0

    cmpg-float v5, v8, v5

    if-lez v5, :cond_0

    .line 79
    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldLayout;->insetOffsetX(Ljava/lang/String;)F

    move-result v5

    add-float v10, v14, v5

    .line 80
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldLayout;->name(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v13, p1

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "image"

    invoke-virtual {v4, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    add-float v12, v10, v6

    add-float v16, v15, v8

    const/high16 v17, 0x3f800000    # 1.0f

    const/high16 v18, 0x3f800000    # 1.0f

    move-object v6, v5

    move-object v8, v9

    move-object v9, v4

    move v11, v15

    move/from16 v13, v16

    move/from16 v16, v17

    move/from16 v17, v18

    invoke-direct/range {v6 .. v17}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFFFFFFF)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 76
    :cond_0
    new-instance v0, Lorg/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid world bounds for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 68
    :cond_1
    new-instance v0, Lorg/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Duplicate world scene "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 83
    :cond_2
    return-object v0
.end method

.method private static insetOffsetX(Ljava/lang/String;)F
    .locals 1

    .line 88
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "finalboss"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :sswitch_1
    const-string v0, "sunken"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_2
    const-string v0, "jungleb"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_3
    const-string v0, "sunkenb"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_1

    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 93
    const/4 p0, 0x0

    return p0

    .line 92
    :pswitch_0
    const p0, -0x3af68000    # -2200.0f

    return p0

    .line 91
    :pswitch_1
    const p0, 0x448fc000    # 1150.0f

    return p0

    .line 90
    :pswitch_2
    const p0, 0x44228000    # 650.0f

    return p0

    .line 89
    :pswitch_3
    const p0, 0x43d98000    # 435.0f

    return p0

    :sswitch_data_0
    .sparse-switch
        -0x6eac1b26 -> :sswitch_3
        -0x4ac5e8bb -> :sswitch_2
        -0x351e5378 -> :sswitch_1
        0x153351e3 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static layer(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;Ljava/lang/String;Landroid/graphics/Rect;FFI)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;
    .locals 18

    .line 54
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget v4, v2, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    div-float v4, v4, p3

    add-float v13, v3, v4

    .line 55
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget v4, v2, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    div-float v4, v4, p4

    add-float v14, v3, v4

    .line 56
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget v4, v2, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    div-float v4, v4, p3

    add-float v11, v3, v4

    .line 57
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v2, v2

    div-float v2, v2, p4

    add-float v12, v3, v2

    .line 58
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "layer:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->id:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v16, 0x3f800000    # 1.0f

    const-string v7, ""

    move-object v5, v2

    move v9, v13

    move v10, v14

    move/from16 v17, p5

    invoke-direct/range {v5 .. v17}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFFFFFFFI)V

    return-object v2
.end method

.method private static name(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 98
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "darkcave"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "village3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x14

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "village2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x13

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "village1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x12

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "rolling"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "training"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x11

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "citadel"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "finalboss"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "swamp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x10

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "misty"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "beach"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "snow"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    goto :goto_1

    :sswitch_c
    const-string v0, "ogre"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto :goto_1

    :sswitch_d
    const-string v0, "maincave"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_1

    :sswitch_e
    const-string v0, "firecanyon"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_f
    const-string v0, "robocave"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xb

    goto :goto_1

    :sswitch_10
    const-string v0, "sunken"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xe

    goto :goto_1

    :sswitch_11
    const-string v0, "jungle"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_12
    const-string v0, "jungleb"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto :goto_1

    :sswitch_13
    const-string v0, "lavatube"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto :goto_1

    :sswitch_14
    const-string v0, "sunkenb"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xf

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 120
    return-object p0

    .line 119
    :pswitch_0
    const-string p0, "Volcanic Crater"

    return-object p0

    .line 118
    :pswitch_1
    const-string p0, "Rock Village"

    return-object p0

    .line 117
    :pswitch_2
    const-string p0, "Sandover Village"

    return-object p0

    .line 116
    :pswitch_3
    const-string p0, "Geyser Rock"

    return-object p0

    .line 115
    :pswitch_4
    const-string p0, "Boggy Swamp"

    return-object p0

    .line 114
    :pswitch_5
    const-string p0, "Lost Precursor City Lower Level"

    return-object p0

    .line 113
    :pswitch_6
    const-string p0, "Lost Precursor City"

    return-object p0

    .line 112
    :pswitch_7
    const-string p0, "Snowy Mountain"

    return-object p0

    .line 111
    :pswitch_8
    const-string p0, "Precursor Basin"

    return-object p0

    .line 110
    :pswitch_9
    const-string p0, "Precursor Robot Cave"

    return-object p0

    .line 109
    :pswitch_a
    const-string p0, "Mountain Pass"

    return-object p0

    .line 108
    :pswitch_b
    const-string p0, "Misty Island"

    return-object p0

    .line 107
    :pswitch_c
    const-string p0, "Spider Cave"

    return-object p0

    .line 106
    :pswitch_d
    const-string p0, "Lava Tube"

    return-object p0

    .line 105
    :pswitch_e
    const-string p0, "Jungle Temple"

    return-object p0

    .line 104
    :pswitch_f
    const-string p0, "Forbidden Jungle"

    return-object p0

    .line 103
    :pswitch_10
    const-string p0, "Fire Canyon"

    return-object p0

    .line 102
    :pswitch_11
    const-string p0, "Final Battle"

    return-object p0

    .line 101
    :pswitch_12
    const-string p0, "Dark Eco Cave"

    return-object p0

    .line 100
    :pswitch_13
    const-string p0, "Gol and Maia\'s Citadel"

    return-object p0

    .line 99
    :pswitch_14
    const-string p0, "Sentinel Beach"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6eac1b26 -> :sswitch_14
        -0x52db5e9c -> :sswitch_13
        -0x4ac5e8bb -> :sswitch_12
        -0x4479ff43 -> :sswitch_11
        -0x351e5378 -> :sswitch_10
        -0x2060ba29 -> :sswitch_f
        -0xb158802 -> :sswitch_e
        -0x7a033a -> :sswitch_d
        0x34060b -> :sswitch_c
        0x35f183 -> :sswitch_b
        0x5946163 -> :sswitch_a
        0x6317b1c -> :sswitch_9
        0x68c20e0 -> :sswitch_8
        0x153351e3 -> :sswitch_7
        0x2ec605d8 -> :sswitch_6
        0x4c1008da -> :sswitch_5
        0x5214ea45 -> :sswitch_4
        0x52a3f105 -> :sswitch_3
        0x52a3f106 -> :sswitch_2
        0x52a3f107 -> :sswitch_1
        0x67ccc003 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
