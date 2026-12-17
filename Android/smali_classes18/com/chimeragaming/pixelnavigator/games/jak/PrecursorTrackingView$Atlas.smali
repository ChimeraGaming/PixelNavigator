.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;
.super Ljava/lang/Object;
.source "PrecursorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Atlas"
.end annotation


# instance fields
.field final animations:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;",
            ">;"
        }
    .end annotation
.end field

.field final clips:Lorg/json/JSONObject;

.field final context:Landroid/content/Context;

.field final ecoSprite:Landroid/graphics/Bitmap;

.field final scenes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;",
            ">;"
        }
    .end annotation
.end field

.field final sprites:[Landroid/graphics/Bitmap;

.field final ventSprites:[Landroid/graphics/Bitmap;

.field final worldArt:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;",
            ">;"
        }
    .end annotation
.end field

.field final worldEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 58
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1611
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 1602
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->scenes:Ljava/util/Map;

    .line 1603
    const/16 v2, 0xa

    new-array v3, v2, [Landroid/graphics/Bitmap;

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->sprites:[Landroid/graphics/Bitmap;

    .line 1608
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->worldArt:Ljava/util/List;

    .line 1609
    new-instance v3, Ljava/util/LinkedHashMap;

    const/4 v4, 0x4

    const/high16 v5, 0x3f400000    # 0.75f

    const/4 v6, 0x1

    invoke-direct {v3, v4, v5, v6}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->animations:Ljava/util/LinkedHashMap;

    .line 1612
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->context:Landroid/content/Context;

    .line 1613
    const-string v3, "jak_precursor_actors/animations/clips.json"

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->clips:Lorg/json/JSONObject;

    .line 1614
    const-string v3, "games/jak_precursor_legacy_ps2/maps/atlas.json"

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 1615
    const-string v4, "jak_precursor_liquids/index.json"

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 1616
    const-string v5, "overlays"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 1617
    const-string v7, "oceans"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 1618
    const-string v7, "precursor-orb-sources.json"

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 1619
    const-string v8, "precursor-actor-catalog.json"

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    .line 1620
    const-string v9, "precursor-crates-catalog.json"

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    .line 1621
    const-string v10, "precursor-eco-catalog.json"

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 1622
    const-string v11, "precursor-door-catalog.json"

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    .line 1623
    const-string v12, "precursor-warp-gates.json"

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 1624
    const-string v13, "precursor-lights.json"

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    .line 1625
    const-string v14, "precursor-rewards.json"

    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    .line 1626
    const-string v15, "jak_precursor_structures/index.json"

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v15

    .line 1627
    const-string v2, "jak_precursor_transitions/index.json"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 1628
    const-string v6, "jak_precursor_transitions/routes.json"

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 1629
    move-object/from16 v17, v14

    const-string v14, "precursor-waterfalls.json"

    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    .line 1630
    move-object/from16 v18, v12

    const-string v12, "eco-hotdot.png"

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v12

    iput-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->ecoSprite:Landroid/graphics/Bitmap;

    .line 1631
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->ecoSprite:Landroid/graphics/Bitmap;

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->ventParticle(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v12

    .line 1632
    move-object/from16 v26, v12

    const-string v12, "warp-portal-puff.png"

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v12

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->ventParticle(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v12

    .line 1633
    const-string v24, "blue-eco"

    const-string v25, "green-eco"

    const-string v19, "orb"

    const-string v20, "cell"

    const-string v21, "fly"

    const-string v22, "yellow-eco"

    const-string v23, "red-eco"

    filled-new-array/range {v19 .. v25}, [Ljava/lang/String;

    move-result-object v19

    .line 1634
    move-object/from16 v27, v12

    const/4 v12, 0x0

    :goto_0
    move-object/from16 v28, v11

    const-string v11, ".png"

    move-object/from16 v29, v10

    const/4 v10, 0x7

    if-ge v12, v10, :cond_1

    .line 1635
    const/4 v10, 0x3

    if-ge v12, v10, :cond_0

    move/from16 v20, v12

    goto :goto_1

    :cond_0
    add-int/lit8 v20, v12, 0x6

    add-int/lit8 v20, v20, -0x3

    .line 1636
    :goto_1
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->sprites:[Landroid/graphics/Bitmap;

    move-object/from16 v30, v9

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v31, v8

    const-string v8, "pickup-"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    aget-object v9, v19, v12

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v8

    aput-object v8, v10, v20

    .line 1634
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v11, v28

    move-object/from16 v10, v29

    move-object/from16 v9, v30

    move-object/from16 v8, v31

    goto :goto_0

    .line 1638
    :cond_1
    move-object/from16 v31, v8

    move-object/from16 v30, v9

    const-string v8, "jak-player.png"

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 1639
    if-eqz v8, :cond_32

    .line 1640
    const-string v9, "eco-vent-flare.png"

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 1641
    const-string v10, "eco-vent-blue.png"

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 1642
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->ecoSprite:Landroid/graphics/Bitmap;

    filled-new-array {v9, v9, v10, v12}, [Landroid/graphics/Bitmap;

    move-result-object v9

    iput-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->ventSprites:[Landroid/graphics/Bitmap;

    .line 1643
    nop

    .line 1644
    const-string v9, "eco-vent-starflash.png"

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->ventParticle(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 1645
    const-string v12, "eco-vent-middot.png"

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v12

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->ventParticle(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v12

    .line 1646
    move-object/from16 v32, v11

    const-string v11, "eco-vent-lightning.png"

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v11

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->ventParticle(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 1647
    move-object/from16 v33, v6

    const-string v6, "eco-vent-lightning2.png"

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->ventParticle(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->ventParticle(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v10

    filled-new-array {v9, v12, v11, v6, v10}, [Landroid/graphics/Bitmap;

    move-result-object v6

    .line 1649
    nop

    .line 1650
    const-string v9, "eco-vent-green-dot.png"

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->ventParticle(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 1651
    const-string v10, "eco-vent-green-puff.png"

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v10

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->ventParticle(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v10

    filled-new-array {v9, v10}, [Landroid/graphics/Bitmap;

    move-result-object v9

    .line 1653
    const-string v10, "waterfall-stream.png"

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v10

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->ventParticle(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 1654
    const-string v11, "waterfall-mist.png"

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v11

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->ventParticle(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 1655
    new-instance v12, Ljava/util/LinkedHashMap;

    invoke-direct {v12}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1656
    move-object/from16 v34, v12

    new-instance v12, Ljava/util/LinkedHashMap;

    invoke-direct {v12}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1657
    move-object/from16 v35, v9

    const-string v9, "regions"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 1658
    move-object/from16 v36, v6

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v6

    move-object/from16 v37, v12

    new-array v12, v6, [Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;

    .line 1659
    move-object/from16 v38, v2

    const/4 v2, 0x0

    :goto_2
    if-ge v2, v6, :cond_2

    move/from16 v19, v6

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;

    move-object/from16 v39, v15

    invoke-virtual {v9, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    invoke-direct {v6, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;-><init>(Lorg/json/JSONObject;)V

    aput-object v6, v12, v2

    add-int/lit8 v2, v2, 0x1

    move/from16 v6, v19

    move-object/from16 v15, v39

    goto :goto_2

    .line 1660
    :cond_2
    move-object/from16 v39, v15

    const-string v2, "scenes"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 1661
    const-string v3, "games/jak_precursor_legacy_ps2/maps/"

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldLayout;->entries(Lorg/json/JSONArray;Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->worldEntries:Ljava/util/List;

    .line 1662
    const/4 v3, 0x0

    :goto_3
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v3, v6, :cond_2a

    .line 1663
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 1664
    const-string v15, "id"

    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1665
    move-object/from16 v40, v2

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    move/from16 v41, v3

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-direct {v2, v6, v12, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;-><init>(Lorg/json/JSONObject;[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;Lorg/json/JSONObject;)V

    .line 1666
    iput-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->playerSprite:Landroid/graphics/Bitmap;

    .line 1667
    invoke-virtual {v13, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 1668
    if-eqz v3, :cond_5

    .line 1669
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/16 v20, 0x3

    mul-int/lit8 v6, v6, 0x3

    new-array v6, v6, [F

    iput-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->lamps:[F

    .line 1670
    const/4 v6, 0x0

    :goto_4
    move-object/from16 v42, v7

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_4

    .line 1671
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v7

    .line 1672
    move-object/from16 v20, v3

    const/4 v3, 0x0

    :goto_5
    move-object/from16 v43, v8

    const/4 v8, 0x3

    if-ge v3, v8, :cond_3

    .line 1673
    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->lamps:[F

    mul-int/lit8 v21, v6, 0x3

    add-int v21, v21, v3

    move-object/from16 v45, v12

    move-object/from16 v44, v13

    invoke-virtual {v7, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v12

    double-to-float v12, v12

    aput v12, v8, v21

    .line 1672
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v8, v43

    move-object/from16 v13, v44

    move-object/from16 v12, v45

    goto :goto_5

    .line 1670
    :cond_3
    move-object/from16 v45, v12

    move-object/from16 v44, v13

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v3, v20

    move-object/from16 v7, v42

    move-object/from16 v8, v43

    goto :goto_4

    :cond_4
    move-object/from16 v43, v8

    move-object/from16 v45, v12

    move-object/from16 v44, v13

    goto :goto_6

    .line 1668
    :cond_5
    move-object/from16 v42, v7

    move-object/from16 v43, v8

    move-object/from16 v45, v12

    move-object/from16 v44, v13

    .line 1676
    :goto_6
    invoke-virtual {v14, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 1677
    if-eqz v3, :cond_6

    .line 1678
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    new-array v6, v6, [Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;

    iput-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->waterfalls:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;

    .line 1679
    const/4 v6, 0x0

    :goto_7
    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->waterfalls:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;

    array-length v7, v7

    if-ge v6, v7, :cond_6

    .line 1680
    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->waterfalls:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;

    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    invoke-direct {v8, v12, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;-><init>(Lorg/json/JSONObject;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    aput-object v8, v7, v6

    .line 1679
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    .line 1682
    :cond_6
    const-string v3, "training"

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    const-string v3, "geyser-water.png"

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->geyserSprite:Landroid/graphics/Bitmap;

    .line 1683
    :cond_7
    const/4 v3, 0x0

    invoke-virtual {v4, v9, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    iput v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->oceanColor:I

    .line 1684
    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->mapLayerBounds(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;Lorg/json/JSONArray;)Landroid/graphics/Rect;

    move-result-object v3

    iput-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->liquidOverlay:Landroid/graphics/Rect;

    .line 1685
    move-object/from16 v3, v39

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->mapLayerBounds(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;Lorg/json/JSONArray;)Landroid/graphics/Rect;

    move-result-object v6

    iput-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->structureOverlay:Landroid/graphics/Rect;

    .line 1686
    move-object/from16 v6, v38

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->layerRect(Lorg/json/JSONArray;)Landroid/graphics/Rect;

    move-result-object v7

    iput-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->transitionOverlay:Landroid/graphics/Rect;

    .line 1687
    move-object/from16 v7, v33

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 1688
    if-eqz v8, :cond_9

    .line 1689
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v12

    new-array v12, v12, [Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    iput-object v12, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->transitionRoutes:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    .line 1690
    const/4 v12, 0x0

    :goto_8
    iget-object v13, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->transitionRoutes:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    array-length v13, v13

    if-ge v12, v13, :cond_8

    .line 1691
    iget-object v13, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->transitionRoutes:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    move-object/from16 v39, v3

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    move-object/from16 v33, v4

    invoke-virtual {v8, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;-><init>(Lorg/json/JSONObject;)V

    aput-object v3, v13, v12

    .line 1690
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v4, v33

    move-object/from16 v3, v39

    goto :goto_8

    :cond_8
    move-object/from16 v39, v3

    move-object/from16 v33, v4

    goto :goto_9

    .line 1688
    :cond_9
    move-object/from16 v39, v3

    move-object/from16 v33, v4

    .line 1693
    :goto_9
    move-object/from16 v3, v31

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 1694
    const-string v8, "height"

    const-string v12, "kind"

    if-eqz v4, :cond_13

    .line 1695
    const/4 v13, 0x0

    :goto_a
    move-object/from16 v31, v3

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v13, v3, :cond_12

    .line 1696
    invoke-virtual {v4, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 1697
    move-object/from16 v20, v4

    invoke-virtual {v3, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1698
    move-object/from16 v38, v5

    const-string v5, "[a-z0-9-]+"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_a

    move-object/from16 v56, v7

    move-object/from16 v46, v11

    move-object/from16 v47, v14

    move-object/from16 v14, v32

    move-object/from16 v5, v37

    move-object/from16 v32, v6

    move-object/from16 v37, v10

    goto/16 :goto_f

    .line 1699
    :cond_a
    move-object/from16 v5, v37

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Landroid/graphics/Bitmap;

    .line 1700
    if-nez v21, :cond_e

    .line 1701
    move-object/from16 v37, v10

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v10

    move-object/from16 v46, v11

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v47, v14

    const-string v14, "jak_precursor_actors/"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    move-object/from16 v14, v32

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v10

    .line 1702
    :try_start_0
    invoke-static {v10}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1703
    if-eqz v10, :cond_b

    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    .line 1704
    :cond_b
    if-eqz v11, :cond_c

    invoke-interface {v5, v4, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1706
    :cond_c
    move-object/from16 v49, v11

    goto :goto_c

    .line 1701
    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz v10, :cond_d

    :try_start_1
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_b

    :catchall_1
    move-exception v0

    move-object v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d
    :goto_b
    throw v2

    .line 1700
    :cond_e
    move-object/from16 v37, v10

    move-object/from16 v46, v11

    move-object/from16 v47, v14

    move-object/from16 v14, v32

    move-object/from16 v49, v21

    .line 1706
    :goto_c
    if-eqz v49, :cond_11

    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->actorArt:Ljava/util/Map;

    invoke-virtual {v3, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    move-object/from16 v32, v6

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;

    .line 1707
    move-object/from16 v56, v7

    const-string v7, "enemy"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v50

    const-wide/16 v0, 0x0

    invoke-virtual {v3, v8, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 1708
    const-string v1, "scarecrow-a"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    const-string v1, "scarecrow-b"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_d

    :cond_f
    const/16 v52, 0x0

    goto :goto_e

    :cond_10
    :goto_d
    const/16 v52, 0x1

    .line 1709
    :goto_e
    const-string v1, "boss"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v53

    const-string v1, "hideWhenComplete"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v54

    const/16 v55, 0x0

    move-object/from16 v48, v6

    move/from16 v51, v0

    invoke-direct/range {v48 .. v55}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;-><init>(Landroid/graphics/Bitmap;ZFZZZZ)V

    .line 1706
    invoke-interface {v10, v11, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    :cond_11
    move-object/from16 v32, v6

    move-object/from16 v56, v7

    .line 1695
    :goto_f
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v4, v20

    move-object/from16 v3, v31

    move-object/from16 v6, v32

    move-object/from16 v10, v37

    move-object/from16 v11, v46

    move-object/from16 v7, v56

    move-object/from16 v37, v5

    move-object/from16 v32, v14

    move-object/from16 v5, v38

    move-object/from16 v14, v47

    goto/16 :goto_a

    .line 1711
    :cond_12
    move-object/from16 v38, v5

    move-object/from16 v56, v7

    move-object/from16 v46, v11

    move-object/from16 v47, v14

    move-object/from16 v14, v32

    move-object/from16 v5, v37

    move-object/from16 v32, v6

    move-object/from16 v37, v10

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->actorArt:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->actorIds:[I

    .line 1712
    nop

    .line 1713
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->actorArt:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->actorIds:[I

    add-int/lit8 v6, v1, 0x1

    aput v3, v4, v1

    move v1, v6

    goto :goto_10

    .line 1694
    :cond_13
    move-object/from16 v31, v3

    move-object/from16 v38, v5

    move-object/from16 v56, v7

    move-object/from16 v46, v11

    move-object/from16 v47, v14

    move-object/from16 v14, v32

    move-object/from16 v5, v37

    move-object/from16 v32, v6

    move-object/from16 v37, v10

    .line 1715
    :cond_14
    move-object/from16 v0, v30

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 1716
    if-eqz v1, :cond_19

    .line 1717
    const/4 v3, 0x0

    :goto_11
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_18

    .line 1718
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 1719
    invoke-virtual {v4, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1720
    const-string v7, "crate-(wood|iron|steel|darkeco)"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_15

    move-object/from16 v10, p1

    move-object/from16 v30, v0

    move-object/from16 v16, v1

    move-object/from16 v57, v14

    move-object/from16 v20, v15

    const/4 v13, 0x1

    goto/16 :goto_13

    .line 1721
    :cond_15
    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Bitmap;

    .line 1722
    if-nez v7, :cond_17

    .line 1723
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v10, p1

    invoke-static {v10, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 1724
    if-nez v7, :cond_16

    move-object/from16 v30, v0

    move-object/from16 v16, v1

    move-object/from16 v57, v14

    move-object/from16 v20, v15

    const/4 v13, 0x1

    goto :goto_13

    .line 1725
    :cond_16
    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v49, v7

    goto :goto_12

    .line 1722
    :cond_17
    move-object/from16 v10, p1

    move-object/from16 v49, v7

    .line 1727
    :goto_12
    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 1728
    iget-object v11, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->actorArt:Ljava/util/Map;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    move-object/from16 v30, v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;

    move-object/from16 v57, v14

    move-object/from16 v20, v15

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v14

    double-to-float v14, v14

    const-string v15, "crate-steel"

    invoke-virtual {v15, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v55

    const/16 v50, 0x0

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    move-object/from16 v48, v0

    move/from16 v51, v14

    invoke-direct/range {v48 .. v55}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;-><init>(Landroid/graphics/Bitmap;ZFZZZZ)V

    invoke-interface {v11, v13, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1729
    const-string v0, "spawn"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 1730
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->crates:Ljava/util/List;

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;

    const/4 v11, 0x0

    invoke-virtual {v0, v11}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v13

    double-to-float v11, v13

    .line 1731
    const/4 v13, 0x1

    invoke-virtual {v0, v13}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v14

    double-to-float v14, v14

    move-object/from16 v16, v1

    const/4 v15, 0x2

    invoke-virtual {v0, v15}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v0

    double-to-float v0, v0

    invoke-direct {v6, v7, v11, v14, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;-><init>(IFFF)V

    .line 1730
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1717
    :goto_13
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v1, v16

    move-object/from16 v15, v20

    move-object/from16 v0, v30

    move-object/from16 v14, v57

    goto/16 :goto_11

    :cond_18
    move-object/from16 v10, p1

    move-object/from16 v30, v0

    move-object/from16 v57, v14

    const/4 v13, 0x1

    goto :goto_14

    .line 1716
    :cond_19
    move-object/from16 v10, p1

    move-object/from16 v30, v0

    move-object/from16 v57, v14

    const/4 v13, 0x1

    .line 1734
    :goto_14
    move-object/from16 v0, v29

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 1735
    if-eqz v1, :cond_21

    .line 1736
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    new-array v3, v3, [I

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    new-array v4, v4, [I

    .line 1737
    nop

    .line 1738
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_15
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v6, v11, :cond_1f

    .line 1739
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;

    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    invoke-direct {v11, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;-><init>(Lorg/json/JSONObject;)V

    .line 1740
    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->tint:I

    const/4 v14, 0x6

    if-lt v12, v14, :cond_1d

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->tint:I

    const/16 v14, 0xa

    if-lt v12, v14, :cond_1a

    const/16 v14, 0xa

    goto :goto_16

    .line 1741
    :cond_1a
    iget-object v12, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->points:Ljava/util/ArrayList;

    invoke-virtual {v12, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1742
    const-string v12, "eco"

    iget-object v14, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->kind:Ljava/lang/String;

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1b

    add-int/lit8 v12, v7, 0x1

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->id:I

    aput v11, v3, v7

    move v7, v12

    const/16 v14, 0xa

    goto :goto_16

    .line 1743
    :cond_1b
    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    const/16 v14, 0xa

    if-ne v12, v14, :cond_1e

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->tint:I

    const/16 v15, 0x8

    if-eq v12, v15, :cond_1c

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->tint:I

    const/16 v15, 0x9

    if-ne v12, v15, :cond_1e

    .line 1744
    :cond_1c
    add-int/lit8 v12, v8, 0x1

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->id:I

    aput v11, v4, v8

    move v8, v12

    goto :goto_16

    .line 1740
    :cond_1d
    const/16 v14, 0xa

    .line 1738
    :cond_1e
    :goto_16
    add-int/lit8 v6, v6, 0x1

    goto :goto_15

    .line 1746
    :cond_1f
    const/16 v14, 0xa

    invoke-static {v3, v7}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    iput-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->ecoIds:[I

    .line 1747
    invoke-static {v4, v8}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    iput-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->blueVentIds:[I

    .line 1748
    if-lez v8, :cond_20

    .line 1749
    move-object/from16 v1, v36

    iput-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->blueVentArt:[Landroid/graphics/Bitmap;

    .line 1750
    move-object/from16 v3, v35

    iput-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->greenVentArt:[Landroid/graphics/Bitmap;

    goto :goto_17

    .line 1748
    :cond_20
    move-object/from16 v3, v35

    move-object/from16 v1, v36

    goto :goto_17

    .line 1735
    :cond_21
    move-object/from16 v3, v35

    move-object/from16 v1, v36

    const/16 v14, 0xa

    .line 1753
    :goto_17
    move-object/from16 v4, v28

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 1754
    if-eqz v6, :cond_24

    .line 1755
    const/4 v7, 0x0

    :goto_18
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_23

    .line 1756
    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 1757
    const-string v11, "artwork"

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1758
    move-object/from16 v12, v34

    invoke-interface {v12, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/graphics/Bitmap;

    .line 1759
    if-nez v15, :cond_22

    .line 1760
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "door-"

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    move-object/from16 v15, v57

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v10, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v13

    .line 1761
    invoke-interface {v12, v11, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v11, v15

    move-object v15, v13

    goto :goto_19

    .line 1759
    :cond_22
    move-object/from16 v11, v57

    .line 1763
    :goto_19
    iget-object v13, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->points:Ljava/util/ArrayList;

    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;

    invoke-direct {v14, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;-><init>(Lorg/json/JSONObject;Landroid/graphics/Bitmap;)V

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1755
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v57, v11

    move-object/from16 v34, v12

    const/4 v13, 0x1

    const/16 v14, 0xa

    goto :goto_18

    :cond_23
    move-object/from16 v12, v34

    move-object/from16 v11, v57

    goto :goto_1a

    .line 1754
    :cond_24
    move-object/from16 v12, v34

    move-object/from16 v11, v57

    .line 1766
    :goto_1a
    move-object/from16 v6, v18

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v20

    .line 1767
    if-eqz v20, :cond_25

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "warp-ring-"

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v10, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v21

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "warp-switch-"

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v14, "-closed.png"

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1768
    invoke-static {v10, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v22

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v13, "-open.png"

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1769
    invoke-static {v10, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v23

    move-object/from16 v19, v7

    move-object/from16 v24, v26

    move-object/from16 v25, v27

    invoke-direct/range {v19 .. v25}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;-><init>(Lorg/json/JSONObject;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    iput-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->warpGate:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;

    .line 1770
    :cond_25
    move-object/from16 v7, v17

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 1771
    if-eqz v8, :cond_29

    .line 1772
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 1773
    const/4 v13, 0x0

    :goto_1b
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v13, v14, :cond_28

    .line 1774
    invoke-virtual {v8, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 1775
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;

    invoke-direct {v15, v14}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;-><init>(Lorg/json/JSONObject;)V

    .line 1776
    move-object/from16 v29, v0

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->points:Ljava/util/ArrayList;

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1777
    const-string v0, "rewardActors"

    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 1778
    if-eqz v0, :cond_26

    .line 1779
    const/4 v14, 0x0

    :goto_1c
    move-object/from16 v36, v1

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v14, v1, :cond_27

    .line 1780
    invoke-virtual {v0, v14}, Lorg/json/JSONArray;->getInt(I)I

    move-result v1

    move-object/from16 v17, v0

    iget v0, v15, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->task:I

    filled-new-array {v1, v0}, [I

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1779
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, v17

    move-object/from16 v1, v36

    goto :goto_1c

    .line 1778
    :cond_26
    move-object/from16 v36, v1

    .line 1773
    :cond_27
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, v29

    move-object/from16 v1, v36

    goto :goto_1b

    .line 1782
    :cond_28
    move-object/from16 v29, v0

    move-object/from16 v36, v1

    const/4 v0, 0x0

    new-array v1, v0, [[I

    invoke-interface {v9, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->rewardActors:[[I

    goto :goto_1d

    .line 1771
    :cond_29
    move-object/from16 v29, v0

    move-object/from16 v36, v1

    .line 1784
    :goto_1d
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->points:Ljava/util/ArrayList;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 1785
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->scenes:Ljava/util/Map;

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->id:Ljava/lang/String;

    invoke-interface {v0, v8, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1662
    add-int/lit8 v0, v41, 0x1

    move-object/from16 v35, v3

    move-object/from16 v28, v4

    move-object/from16 v18, v6

    move-object/from16 v17, v7

    move-object/from16 v34, v12

    move-object/from16 v4, v33

    move-object/from16 v2, v40

    move-object/from16 v7, v42

    move-object/from16 v8, v43

    move-object/from16 v13, v44

    move-object/from16 v12, v45

    move-object/from16 v14, v47

    move-object/from16 v33, v56

    move v3, v0

    move-object v0, v10

    move-object/from16 v10, v37

    move-object/from16 v37, v5

    move-object/from16 v5, v38

    move-object/from16 v38, v32

    move-object/from16 v32, v11

    move-object/from16 v11, v46

    goto/16 :goto_3

    .line 1787
    :cond_2a
    move-object v10, v0

    move-object/from16 v40, v2

    move-object/from16 v56, v33

    move-object/from16 v32, v38

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldLayout$Surface;

    .line 1788
    const-string v2, "jak_precursor_world/index.json"

    invoke-static {v10, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldLayout$Surface;-><init>(Lorg/json/JSONObject;)V

    .line 1789
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->worldArt:Ljava/util/List;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldLayout$Surface;->water:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1790
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->worldEntries:Ljava/util/List;

    const-string v3, "jak_precursor_transitions/"

    move-object/from16 v4, v32

    move-object/from16 v6, v40

    move-object/from16 v5, v56

    invoke-static {v2, v6, v5, v4, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSeams;->entries(Ljava/util/List;Lorg/json/JSONArray;Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    .line 1792
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->id:Ljava/lang/String;

    const-string v5, "seam:"

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "--"

    const/4 v6, 0x2

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aget-object v4, v4, v5

    .line 1793
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldLayout$Surface;->covered:Ljava/util/Set;

    invoke-interface {v7, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2b

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->worldArt:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1794
    :cond_2b
    goto :goto_1e

    .line 1795
    :cond_2c
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->worldArt:Ljava/util/List;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldLayout$Surface;->tiles:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1796
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->worldEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    .line 1797
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldLayout$Surface;->covered:Ljava/util/Set;

    iget-object v5, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->id:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2d

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->worldArt:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1798
    :cond_2d
    goto :goto_1f

    .line 1799
    :cond_2e
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->worldEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    .line 1800
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->scenes:Ljava/util/Map;

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->id:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    .line 1801
    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->liquidOverlay:Landroid/graphics/Rect;

    if-eqz v3, :cond_2f

    .line 1802
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->worldArt:Ljava/util/List;

    iget-object v5, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->liquidOverlay:Landroid/graphics/Rect;

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->scaleX:F

    iget v7, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->scaleZ:F

    iget v8, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->oceanColor:I

    const-string v4, "jak_precursor_liquids/"

    move-object v3, v2

    invoke-static/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldLayout;->layer(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;Ljava/lang/String;Landroid/graphics/Rect;FFI)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    move-result-object v3

    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1805
    :cond_2f
    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->structureOverlay:Landroid/graphics/Rect;

    if-eqz v3, :cond_30

    .line 1806
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->worldArt:Ljava/util/List;

    iget-object v5, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->structureOverlay:Landroid/graphics/Rect;

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->scaleX:F

    iget v7, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->scaleZ:F

    const/4 v8, 0x0

    const-string v4, "jak_precursor_structures/"

    move-object v3, v2

    invoke-static/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldLayout;->layer(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;Ljava/lang/String;Landroid/graphics/Rect;FFI)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    move-result-object v2

    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1809
    :cond_30
    goto :goto_20

    .line 1810
    :cond_31
    return-void

    .line 1639
    :cond_32
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Could not decode Jak\'s map sprite"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private drawMapLayer(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Rect;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1901
    if-nez p3, :cond_0

    return-void

    .line 1902
    :cond_0
    invoke-direct {p0, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->loadMapLayer(Ljava/lang/String;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 1904
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1, p2, v0, p3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1906
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1907
    nop

    .line 1908
    return-void

    .line 1906
    :catchall_0
    move-exception p1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1907
    throw p1
.end method

.method private static json(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1852
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 1853
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1854
    const/16 v0, 0x2000

    :try_start_1
    new-array v0, v0, [B

    .line 1855
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-ltz v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1856
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1857
    :try_start_2
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 1856
    :cond_1
    return-object v0

    .line 1852
    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p1
.end method

.method static synthetic lambda$new$0(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)Ljava/lang/Boolean;
    .locals 1

    .line 1784
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static layerRect(Lorg/json/JSONArray;)Landroid/graphics/Rect;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1888
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getInt(I)I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getInt(I)I

    move-result v2

    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->getInt(I)I

    move-result v3

    const/4 v4, 0x3

    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->getInt(I)I

    move-result p0

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object p0, v0

    :goto_0
    return-object p0
.end method

.method private loadMapLayer(Ljava/lang/String;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1911
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 1912
    :try_start_0
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1913
    if-eqz v1, :cond_2

    .line 1914
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-ne v2, v3, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v2, p2, :cond_1

    .line 1918
    nop

    .line 1919
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 1918
    :cond_0
    return-object v1

    .line 1915
    :cond_1
    :try_start_1
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1916
    new-instance p2, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid map layer dimensions for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1913
    :cond_2
    new-instance p2, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not decode map layer "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1911
    :catchall_0
    move-exception p1

    if-eqz v0, :cond_3

    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    throw p1
.end method

.method private static mapLayerBounds(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;Lorg/json/JSONArray;)Landroid/graphics/Rect;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1892
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->layerRect(Lorg/json/JSONArray;)Landroid/graphics/Rect;

    move-result-object p1

    .line 1893
    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1894
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p1, Landroid/graphics/Rect;->left:I

    if-ltz v0, :cond_1

    iget v0, p1, Landroid/graphics/Rect;->top:I

    if-ltz v0, :cond_1

    iget v0, p1, Landroid/graphics/Rect;->right:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->width:I

    if-gt v0, v1, :cond_1

    iget v0, p1, Landroid/graphics/Rect;->bottom:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->height:I

    if-gt v0, v1, :cond_1

    .line 1897
    return-object p1

    .line 1896
    :cond_1
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid map layer bounds for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->id:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static markerSprite(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1846
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "jak_precursor_actors/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 1847
    :try_start_0
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1848
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 1847
    :cond_0
    return-object p1

    .line 1846
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_1

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1
.end method

.method private static ventParticle(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 12

    .line 1834
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 1835
    mul-int v10, v8, v9

    new-array v11, v10, [I

    .line 1836
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, v11

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 1838
    const/4 p0, 0x0

    :goto_0
    if-ge p0, v10, :cond_0

    .line 1839
    aget v0, v11, p0

    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    const/16 v1, 0xff

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1840
    aget v1, v11, p0

    const v2, 0xffffff

    and-int/2addr v1, v2

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, v1

    aput v0, v11, p0

    .line 1838
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 1842
    :cond_0
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v11, v8, v9, p0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method animation(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;
    .locals 13

    .line 1813
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->clips:Lorg/json/JSONObject;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;->name:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p1, "eichar-stance-loop"

    .line 1814
    :goto_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->animations:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;

    .line 1815
    if-eqz v0, :cond_1

    return-object v0

    .line 1816
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->clips:Lorg/json/JSONObject;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 1817
    const/4 v9, 0x0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x6

    if-eq v1, v2, :cond_2

    goto/16 :goto_4

    .line 1818
    :cond_2
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optInt(I)I

    move-result v3

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optInt(I)I

    move-result v4

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optInt(I)I

    move-result v5

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optInt(I)I

    move-result v6

    .line 1819
    if-lt v3, v1, :cond_a

    if-lt v4, v1, :cond_a

    if-lt v5, v1, :cond_a

    if-ge v6, v1, :cond_3

    goto/16 :goto_3

    .line 1820
    :cond_3
    :try_start_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "jak_precursor_actors/animations/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ".png"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v10
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1821
    :try_start_1
    invoke-static {v10}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 1822
    mul-int/lit8 v7, v3, 0x8

    add-int/2addr v7, v4

    sub-int/2addr v7, v1

    div-int/2addr v7, v4

    .line 1823
    if-eqz v2, :cond_7

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    mul-int v8, v4, v5

    if-ne v1, v8, :cond_7

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    mul-int/2addr v7, v6

    if-eq v1, v7, :cond_4

    goto :goto_1

    .line 1824
    :cond_4
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;

    const/4 v12, 0x4

    invoke-virtual {v0, v12}, Lorg/json/JSONArray;->optInt(I)I

    move-result v7

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optInt(I)I

    move-result v8

    move-object v0, v11

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;-><init>(Ljava/lang/String;Landroid/graphics/Bitmap;IIIIII)V

    .line 1825
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->animations:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1, v11}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1826
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->animations:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->size()I

    move-result p1

    if-le p1, v12, :cond_5

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->animations:Ljava/util/LinkedHashMap;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->animations:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1827
    :cond_5
    nop

    .line 1828
    if-eqz v10, :cond_6

    :try_start_2
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    .line 1827
    :cond_6
    return-object v11

    .line 1828
    :cond_7
    :goto_1
    if-eqz v10, :cond_8

    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 1823
    :cond_8
    return-object v9

    .line 1820
    :catchall_0
    move-exception p1

    if-eqz v10, :cond_9

    :try_start_3
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_2
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 1828
    :catch_0
    move-exception p1

    .line 1829
    return-object v9

    .line 1819
    :cond_a
    :goto_3
    return-object v9

    .line 1817
    :cond_b
    :goto_4
    return-object v9
.end method

.method baseBitmap(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;)Landroid/graphics/Bitmap;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1861
    const-string v0, ".png"

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "games/jak_precursor_legacy_ps2/maps/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->image:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 1862
    :try_start_0
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1863
    const/4 v3, 0x0

    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 1864
    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->liquidOverlay:Landroid/graphics/Rect;

    if-nez v4, :cond_0

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->structureOverlay:Landroid/graphics/Rect;

    if-eqz v4, :cond_1

    :cond_0
    const/4 v3, 0x1

    :cond_1
    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    .line 1865
    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1866
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->width:I

    if-ne v4, v5, :cond_4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->height:I

    if-ne v4, v5, :cond_4

    .line 1868
    iget-boolean v2, v2, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    if-eqz v2, :cond_2

    .line 1869
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1870
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "jak_precursor_liquids/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->liquidOverlay:Landroid/graphics/Rect;

    invoke-direct {p0, v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->drawMapLayer(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Rect;)V

    .line 1871
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "jak_precursor_structures/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->structureOverlay:Landroid/graphics/Rect;

    invoke-direct {p0, v2, v0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->drawMapLayer(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Rect;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1873
    :cond_2
    nop

    .line 1874
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 1873
    :cond_3
    return-object v3

    .line 1867
    :cond_4
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Map dimensions do not match the atlas"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1861
    :catchall_0
    move-exception p1

    if-eqz v1, :cond_5

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_0
    throw p1
.end method

.method bitmap(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;)Landroid/graphics/Bitmap;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1878
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->baseBitmap(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1879
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->transitionOverlay:Landroid/graphics/Rect;

    const-string v2, ".png"

    const-string v3, "jak_precursor_transitions/"

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->transitionArt:Landroid/graphics/Bitmap;

    if-nez v1, :cond_0

    .line 1880
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->id:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->transitionOverlay:Landroid/graphics/Rect;

    invoke-direct {p0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->loadMapLayer(Ljava/lang/String;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->transitionArt:Landroid/graphics/Bitmap;

    .line 1881
    :cond_0
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->transitionRoutes:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    array-length v1, p1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_2

    aget-object v5, p1, v4

    .line 1882
    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->art:Landroid/graphics/Bitmap;

    if-nez v6, :cond_1

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->placement:Landroid/graphics/Rect;

    if-eqz v6, :cond_1

    .line 1883
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->placement:Landroid/graphics/Rect;

    invoke-direct {p0, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->loadMapLayer(Ljava/lang/String;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->art:Landroid/graphics/Bitmap;

    .line 1881
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1884
    :cond_2
    return-object v0
.end method
