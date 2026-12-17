.class public final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;
.super Ljava/lang/Object;
.source "FusionSprites.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;,
        Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;,
        Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;,
        Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Cached;
    }
.end annotation


# static fields
.field private static final HEIGHT:[[I

.field private static final WIDTH:[[I


# instance fields
.field private final animations:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[J>;"
        }
    .end annotation
.end field

.field private final cache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Cached;",
            ">;"
        }
    .end annotation
.end field

.field private final frames:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[I>;"
        }
    .end annotation
.end field

.field private final particles:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[J>;"
        }
    .end annotation
.end field

.field private final primary:[Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;

.field private final roomPalettes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation
.end field

.field private final samusGraphics:Ljava/util/NavigableMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/NavigableMap<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation
.end field

.field private final secondary:[Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 73
    const/16 v0, 0x8

    const/16 v1, 0x10

    const/16 v2, 0x20

    const/16 v3, 0x40

    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v4

    filled-new-array {v1, v2, v2, v3}, [I

    move-result-object v5

    filled-new-array {v0, v0, v1, v2}, [I

    move-result-object v6

    filled-new-array {v4, v5, v6}, [[I

    move-result-object v4

    sput-object v4, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->WIDTH:[[I

    .line 74
    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v4

    filled-new-array {v0, v0, v1, v2}, [I

    move-result-object v0

    filled-new-array {v1, v2, v2, v3}, [I

    move-result-object v1

    filled-new-array {v4, v0, v1}, [[I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->HEIGHT:[[I

    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->frames:Ljava/util/Map;

    .line 10
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->animations:Ljava/util/Map;

    .line 11
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->samusGraphics:Ljava/util/NavigableMap;

    .line 12
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->particles:Ljava/util/Map;

    .line 13
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->roomPalettes:Ljava/util/Map;

    .line 15
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x40

    invoke-direct {v0, p0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->cache:Ljava/util/Map;

    .line 19
    const-string v0, "frames"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 20
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v6, 0x3

    mul-int/2addr v5, v6

    new-array v5, v5, [I

    .line 21
    move v7, v3

    :goto_1
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_1

    move v8, v3

    :goto_2
    if-ge v8, v6, :cond_0

    mul-int/lit8 v9, v7, 0x3

    add-int/2addr v9, v8

    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v10

    invoke-virtual {v10, v8}, Lorg/json/JSONArray;->getInt(I)I

    move-result v10

    aput v10, v5, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 22
    :cond_1
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->frames:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v3, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 23
    :cond_2
    const-string v0, "animations"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 24
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    new-array v6, v5, [J

    .line 25
    move v7, v3

    :goto_4
    if-ge v7, v5, :cond_3

    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v8

    aput-wide v8, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_3
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->animations:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v4, v2, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 26
    :cond_4
    const-string v0, "primary"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->definitions(Lorg/json/JSONArray;)[Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->primary:[Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;

    const-string v0, "secondary"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->definitions(Lorg/json/JSONArray;)[Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->secondary:[Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;

    .line 27
    const-string v0, "samusGraphics"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 28
    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->samusGraphics:Ljava/util/NavigableMap;

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    invoke-interface {v4, v5, v2}, Ljava/util/NavigableMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 29
    :cond_5
    const-string v0, "particles"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 30
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    new-array v6, v5, [J

    move v7, v3

    :goto_7
    if-ge v7, v5, :cond_6

    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v8

    aput-wide v8, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    :cond_6
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->particles:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    .line 31
    :cond_7
    const-string v0, "roomPalettes"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    .line 32
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->roomPalettes:Ljava/util/Map;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v4

    invoke-interface {v2, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 33
    :cond_8
    return-void
.end method

.method private static add(Ljava/util/List;[IIIIIZZ)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;",
            ">;[IIIIIZZ)V"
        }
    .end annotation

    .line 76
    const/16 v9, 0x100

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    invoke-static/range {v0 .. v10}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->add(Ljava/util/List;[IIIIIZZIII)V

    .line 77
    return-void
.end method

.method private static add(Ljava/util/List;[IIIIIZZIII)V
    .locals 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;",
            ">;[IIIIIZZIII)V"
        }
    .end annotation

    .line 79
    move-object/from16 v0, p1

    move/from16 v1, p8

    move/from16 v2, p9

    if-nez v0, :cond_0

    return-void

    .line 80
    :cond_0
    and-int/lit8 v3, v1, 0x8

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-nez v3, :cond_3

    and-int/lit16 v6, v1, 0x80

    if-eqz v6, :cond_2

    goto :goto_1

    :cond_2
    const/4 v6, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v6, 0x1

    :goto_2
    if-eqz v6, :cond_4

    and-int/lit16 v1, v1, 0x4000

    if-eqz v1, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    .line 81
    :goto_3
    move/from16 v7, p10

    int-to-double v7, v7

    const-wide v9, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v7, v9

    const-wide/high16 v9, 0x4060000000000000L    # 128.0

    div-double/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v24

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v26

    int-to-double v7, v2

    const-wide/high16 v9, 0x4070000000000000L    # 256.0

    div-double v28, v7, v9

    .line 82
    if-eqz v6, :cond_5

    if-nez v2, :cond_5

    return-void

    .line 83
    :cond_5
    const/4 v2, 0x0

    :goto_4
    array-length v7, v0

    if-ge v2, v7, :cond_f

    .line 84
    aget v7, v0, v2

    add-int/lit8 v8, v2, 0x1

    aget v8, v0, v8

    add-int/lit8 v9, v2, 0x2

    aget v10, v0, v9

    ushr-int/lit8 v9, v7, 0xe

    ushr-int/lit8 v11, v8, 0xe

    .line 85
    const/4 v12, 0x2

    if-le v9, v12, :cond_6

    move-object/from16 v5, p0

    goto/16 :goto_9

    .line 86
    :cond_6
    sget-object v12, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->WIDTH:[[I

    aget-object v12, v12, v9

    aget v14, v12, v11

    sget-object v12, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->HEIGHT:[[I

    aget-object v9, v12, v9

    aget v11, v9, v11

    and-int/lit16 v9, v8, 0x1ff

    and-int/lit16 v7, v7, 0xff

    .line 87
    const/16 v12, 0x100

    if-lt v9, v12, :cond_7

    add-int/lit16 v9, v9, -0x200

    :cond_7
    const/16 v12, 0x80

    if-lt v7, v12, :cond_8

    add-int/lit16 v7, v7, -0x100

    .line 88
    :cond_8
    and-int/lit16 v12, v8, 0x1000

    if-eqz v12, :cond_9

    const/4 v12, 0x1

    goto :goto_5

    :cond_9
    const/4 v12, 0x0

    :goto_5
    and-int/lit16 v8, v8, 0x2000

    if-eqz v8, :cond_a

    const/4 v8, 0x1

    goto :goto_6

    :cond_a
    const/4 v8, 0x0

    .line 89
    :goto_6
    if-nez v3, :cond_c

    if-eqz p6, :cond_b

    neg-int v9, v9

    sub-int/2addr v9, v14

    xor-int/lit8 v12, v12, 0x1

    :cond_b
    if-eqz p7, :cond_c

    neg-int v7, v7

    sub-int/2addr v7, v11

    xor-int/lit8 v8, v8, 0x1

    .line 90
    :cond_c
    if-eqz v3, :cond_d

    .line 91
    int-to-double v8, v9

    int-to-double v4, v14

    const-wide/high16 v15, 0x4000000000000000L    # 2.0

    div-double/2addr v4, v15

    add-double/2addr v8, v4

    mul-double v8, v8, v28

    int-to-double v4, v7

    move/from16 p8, v12

    int-to-double v12, v11

    div-double/2addr v12, v15

    add-double/2addr v4, v12

    mul-double v4, v4, v28

    .line 92
    mul-double v12, v8, v24

    mul-double v15, v4, v26

    sub-double/2addr v12, v15

    invoke-static {v12, v13}, Ljava/lang/Math;->floor(D)D

    move-result-wide v12

    double-to-int v7, v12

    mul-int v12, v14, v1

    sub-int/2addr v7, v12

    div-int/lit8 v12, v14, 0x2

    xor-int/lit8 v13, v1, 0x1

    mul-int/2addr v12, v13

    sub-int/2addr v7, v12

    .line 93
    mul-double v8, v8, v26

    mul-double v4, v4, v24

    add-double/2addr v8, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    mul-int v5, v11, v1

    sub-int/2addr v4, v5

    div-int/lit8 v5, v11, 0x2

    xor-int/lit8 v8, v1, 0x1

    mul-int/2addr v5, v8

    sub-int/2addr v4, v5

    .line 95
    nop

    .line 96
    move/from16 v5, p8

    move v9, v7

    goto :goto_7

    :cond_d
    move/from16 p8, v12

    if-eqz v6, :cond_e

    move/from16 v5, p6

    move v4, v7

    :goto_7
    const/4 v15, 0x0

    goto :goto_8

    :cond_e
    move/from16 v5, p8

    move v4, v7

    move v15, v8

    .line 97
    :goto_8
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;

    move-object v7, v13

    add-int v8, v9, p2

    add-int v9, v4, p3

    and-int/lit16 v4, v10, 0x3ff

    add-int v12, v4, p4

    ushr-int/lit8 v4, v10, 0xc

    add-int v4, v4, p5

    and-int/lit8 v4, v4, 0xf

    move-object v10, v13

    move v13, v4

    move-object v4, v10

    move v10, v14

    move v14, v5

    move/from16 v16, v6

    move/from16 v17, v1

    move-wide/from16 v18, v24

    move-wide/from16 v20, v26

    move-wide/from16 v22, v28

    invoke-direct/range {v7 .. v23}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;-><init>(IIIIIIZZZZDDD)V

    move-object/from16 v5, p0

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    :goto_9
    add-int/lit8 v2, v2, 0x3

    goto/16 :goto_4

    .line 100
    :cond_f
    return-void
.end method

.method private static definitions(Lorg/json/JSONArray;)[Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v1, v0, [Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 37
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;

    const-string v5, "name"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "maxHp"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string v7, "damage"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    const-string v8, "weakness"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-direct {v4, v5, v6, v7, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;-><init>(Ljava/lang/String;III)V

    aput-object v4, v1, v2

    .line 36
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 37
    :cond_0
    return-object v1
.end method

.method private image(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;Ljava/util/List;FFIIIZZLjava/lang/String;III)Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;
    .locals 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;",
            ">;FFIIIZZ",
            "Ljava/lang/String;",
            "III)",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;"
        }
    .end annotation

    .line 103
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    return-object v3

    .line 104
    :cond_0
    nop

    .line 105
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/16 v4, -0x200

    const/16 v5, 0x200

    move v6, v4

    move v11, v5

    move v12, v11

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;

    iget v8, v7, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->x:I

    invoke-static {v11, v8}, Ljava/lang/Math;->min(II)I

    move-result v11

    iget v8, v7, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->y:I

    invoke-static {v12, v8}, Ljava/lang/Math;->min(II)I

    move-result v12

    iget v8, v7, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->x:I

    iget v9, v7, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->outputWidth:I

    add-int/2addr v8, v9

    invoke-static {v4, v8}, Ljava/lang/Math;->max(II)I

    move-result v4

    iget v8, v7, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->y:I

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->outputHeight:I

    add-int/2addr v8, v7

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    goto :goto_0

    .line 106
    :cond_1
    sub-int/2addr v4, v11

    sub-int/2addr v6, v12

    const/4 v2, 0x1

    if-lt v4, v2, :cond_17

    if-lt v6, v2, :cond_17

    if-gt v4, v5, :cond_17

    if-le v6, v5, :cond_2

    goto/16 :goto_d

    .line 107
    :cond_2
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->graphics:[B

    .line 108
    if-eqz p9, :cond_6

    .line 109
    invoke-virtual {v5}, [B->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    const/4 v8, 0x6

    new-array v9, v8, [I

    fill-array-data v9, :array_0

    new-array v10, v8, [I

    fill-array-data v10, :array_1

    .line 112
    const/4 v13, 0x0

    :goto_1
    if-ge v13, v8, :cond_6

    .line 113
    aget v14, v9, v13

    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->samusInfo:[B

    add-int/lit8 v7, v14, 0x4

    invoke-static {v15, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v7

    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->samusInfo:[B

    invoke-static {v15, v14}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->word([BI)J

    move-result-wide v14

    .line 114
    if-nez v7, :cond_3

    goto :goto_2

    :cond_3
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->samusGraphics:Ljava/util/NavigableMap;

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v8, v3}, Ljava/util/NavigableMap;->floorEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    .line 115
    if-nez v3, :cond_4

    goto :goto_2

    :cond_4
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v19

    sub-long v14, v14, v19

    long-to-int v8, v14

    .line 116
    if-ltz v8, :cond_5

    add-int v14, v8, v7

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [B

    array-length v15, v15

    if-gt v14, v15, :cond_5

    aget v14, v10, v13

    mul-int/lit8 v14, v14, 0x20

    add-int/2addr v14, v7

    array-length v15, v5

    if-gt v14, v15, :cond_5

    .line 117
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    aget v14, v10, v13

    mul-int/lit8 v14, v14, 0x20

    invoke-static {v3, v8, v5, v14, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 112
    :cond_5
    :goto_2
    add-int/lit8 v13, v13, 0x1

    const/4 v3, 0x0

    const/4 v8, 0x6

    goto :goto_1

    .line 120
    :cond_6
    mul-int v3, v4, v6

    new-array v3, v3, [I

    .line 122
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v2

    :goto_3
    if-ltz v7, :cond_10

    .line 123
    move-object/from16 v8, p2

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;

    .line 124
    const/4 v10, 0x0

    :goto_4
    iget v13, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->outputHeight:I

    if-ge v10, v13, :cond_f

    const/4 v13, 0x0

    :goto_5
    iget v14, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->outputWidth:I

    if-ge v13, v14, :cond_e

    .line 125
    nop

    .line 126
    iget-boolean v14, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->affine:Z

    if-eqz v14, :cond_9

    .line 127
    int-to-double v14, v13

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->outputWidth:I

    move/from16 v19, v6

    move/from16 v20, v7

    int-to-double v6, v2

    const-wide/high16 v21, 0x4000000000000000L    # 2.0

    div-double v6, v6, v21

    sub-double/2addr v14, v6

    int-to-double v6, v10

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->outputHeight:I

    move-object/from16 v23, v3

    int-to-double v2, v2

    div-double v2, v2, v21

    sub-double/2addr v6, v2

    .line 128
    iget-wide v2, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->cos:D

    mul-double/2addr v2, v14

    move/from16 v24, v11

    move/from16 v25, v12

    iget-wide v11, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->sin:D

    mul-double/2addr v11, v6

    add-double/2addr v2, v11

    iget-wide v11, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->factor:D

    div-double/2addr v2, v11

    iget-wide v11, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->sin:D

    neg-double v11, v11

    mul-double/2addr v11, v14

    iget-wide v14, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->cos:D

    mul-double/2addr v14, v6

    add-double/2addr v11, v14

    iget-wide v6, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->factor:D

    div-double/2addr v11, v6

    .line 129
    iget-boolean v6, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->flipX:Z

    if-eqz v6, :cond_7

    neg-double v2, v2

    .line 130
    :cond_7
    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->width:I

    int-to-double v6, v6

    div-double v6, v6, v21

    add-double/2addr v2, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->height:I

    int-to-double v6, v3

    div-double v6, v6, v21

    add-double/2addr v11, v6

    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v3, v6

    .line 131
    if-ltz v2, :cond_8

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->width:I

    if-ge v2, v6, :cond_8

    if-ltz v3, :cond_8

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->height:I

    if-lt v3, v6, :cond_c

    :cond_8
    const/4 v6, 0x1

    goto/16 :goto_8

    .line 132
    :cond_9
    move-object/from16 v23, v3

    move/from16 v19, v6

    move/from16 v20, v7

    move/from16 v24, v11

    move/from16 v25, v12

    iget-boolean v2, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->flipX:Z

    if-eqz v2, :cond_a

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->width:I

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    sub-int/2addr v2, v13

    goto :goto_6

    :cond_a
    const/4 v3, 0x1

    move v2, v13

    :goto_6
    iget-boolean v6, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->flipY:Z

    if-eqz v6, :cond_b

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->height:I

    sub-int/2addr v6, v3

    sub-int/2addr v6, v10

    move v3, v6

    goto :goto_7

    :cond_b
    move v3, v10

    :cond_c
    :goto_7
    nop

    .line 133
    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->tile:I

    div-int/lit8 v7, v3, 0x8

    mul-int/lit8 v7, v7, 0x20

    add-int/2addr v6, v7

    div-int/lit8 v7, v2, 0x8

    add-int/2addr v6, v7

    and-int/lit16 v6, v6, 0x3ff

    mul-int/lit8 v6, v6, 0x20

    and-int/lit8 v3, v3, 0x7

    mul-int/lit8 v3, v3, 0x4

    add-int/2addr v6, v3

    and-int/lit8 v3, v2, 0x7

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v6, v3

    .line 134
    aget-byte v3, v5, v6

    const/4 v6, 0x1

    and-int/2addr v2, v6

    mul-int/lit8 v2, v2, 0x4

    shr-int v2, v3, v2

    and-int/lit8 v2, v2, 0xf

    if-nez v2, :cond_d

    goto :goto_8

    .line 135
    :cond_d
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->palette:[B

    iget v7, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->palette:I

    mul-int/lit8 v7, v7, 0x10

    add-int/2addr v7, v2

    mul-int/lit8 v7, v7, 0x2

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v2

    .line 136
    iget v3, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->y:I

    sub-int v3, v3, v25

    add-int/2addr v3, v10

    mul-int/2addr v3, v4

    iget v7, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Piece;->x:I

    add-int/2addr v3, v7

    sub-int v3, v3, v24

    add-int/2addr v3, v13

    and-int/lit8 v7, v2, 0x1f

    mul-int/lit16 v7, v7, 0xff

    div-int/lit8 v7, v7, 0x1f

    shr-int/lit8 v11, v2, 0x5

    and-int/lit8 v11, v11, 0x1f

    mul-int/lit16 v11, v11, 0xff

    div-int/lit8 v11, v11, 0x1f

    shr-int/lit8 v2, v2, 0xa

    and-int/lit8 v2, v2, 0x1f

    mul-int/lit16 v2, v2, 0xff

    div-int/lit8 v2, v2, 0x1f

    invoke-static {v7, v11, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    aput v2, v23, v3

    .line 124
    :goto_8
    add-int/lit8 v13, v13, 0x1

    move v2, v6

    move/from16 v6, v19

    move/from16 v7, v20

    move-object/from16 v3, v23

    move/from16 v11, v24

    move/from16 v12, v25

    goto/16 :goto_5

    :cond_e
    move-object/from16 v23, v3

    move/from16 v19, v6

    move/from16 v20, v7

    move/from16 v24, v11

    move/from16 v25, v12

    move v6, v2

    add-int/lit8 v10, v10, 0x1

    move/from16 v6, v19

    goto/16 :goto_4

    .line 122
    :cond_f
    move-object/from16 v23, v3

    move/from16 v19, v6

    move/from16 v20, v7

    move/from16 v24, v11

    move/from16 v25, v12

    move v6, v2

    add-int/lit8 v7, v20, -0x1

    move/from16 v6, v19

    goto/16 :goto_3

    .line 139
    :cond_10
    move-object/from16 v23, v3

    move/from16 v19, v6

    move/from16 v24, v11

    move/from16 v25, v12

    .line 140
    const/4 v1, 0x0

    :goto_9
    move/from16 v6, v19

    if-ge v1, v6, :cond_13

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v4, :cond_12

    mul-int v3, v1, v4

    add-int/2addr v3, v2

    aget v3, v23, v3

    ushr-int/lit8 v3, v3, 0x18

    if-eqz v3, :cond_11

    move v13, v1

    goto :goto_b

    :cond_11
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_12
    add-int/lit8 v1, v1, 0x1

    move/from16 v19, v6

    goto :goto_9

    :cond_13
    move v13, v6

    .line 141
    :goto_b
    if-ne v13, v6, :cond_14

    const/4 v1, 0x0

    return-object v1

    .line 142
    :cond_14
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static/range {v23 .. v23}, Ljava/util/Arrays;->hashCode([I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->cache:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Cached;

    .line 143
    if-eqz v2, :cond_15

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Cached;->pixels:[I

    move-object/from16 v5, v23

    invoke-static {v3, v5}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v3

    if-nez v3, :cond_16

    goto :goto_c

    :cond_15
    move-object/from16 v5, v23

    .line 144
    :goto_c
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Cached;

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v4, v6, v3}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-direct {v2, v5, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Cached;-><init>([ILandroid/graphics/Bitmap;)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->cache:Ljava/util/Map;

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    :cond_16
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Cached;->image:Landroid/graphics/Bitmap;

    move-object v7, v1

    move/from16 v9, p3

    move/from16 v10, p4

    move/from16 v11, v24

    move/from16 v12, v25

    move/from16 v14, p5

    move/from16 v15, p6

    move/from16 v16, p7

    move/from16 v17, p8

    move/from16 v18, p9

    move-object/from16 v19, p10

    move/from16 v20, p11

    move/from16 v21, p12

    move/from16 v22, p13

    invoke-direct/range {v7 .. v22}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;-><init>(Landroid/graphics/Bitmap;FFIIIIIIZZLjava/lang/String;III)V

    return-object v1

    .line 106
    :cond_17
    :goto_d
    const/4 v1, 0x0

    return-object v1

    nop

    :array_0
    .array-data 4
        0x4
        0xc
        0x14
        0x1c
        0x2c
        0x34
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x20
        0x14
        0x34
        0x40
        0x60
    .end array-data
.end method


# virtual methods
.method public backgroundPalette(II)[B
    .locals 2

    .line 34
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->roomPalettes:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public compose(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;)Ljava/util/List;
    .locals 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;",
            ">;"
        }
    .end annotation

    .line 40
    move-object/from16 v14, p0

    move-object/from16 v15, p1

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 41
    iget-object v0, v15, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v12, 0x1

    const/16 v17, 0x0

    if-eqz v0, :cond_e

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;

    .line 42
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->status:I

    and-int/lit16 v1, v1, 0x2004

    if-eqz v1, :cond_0

    goto :goto_0

    .line 43
    :cond_0
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->animations:Ljava/util/Map;

    iget-wide v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->table:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    if-eqz v1, :cond_d

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->frame:I

    array-length v3, v1

    if-lt v2, v3, :cond_1

    goto :goto_0

    .line 44
    :cond_1
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->properties:I

    and-int/lit16 v2, v2, 0x80

    if-eqz v2, :cond_2

    iget-object v2, v14, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->secondary:[Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;

    goto :goto_1

    :cond_2
    iget-object v2, v14, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->primary:[Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;

    .line 45
    :goto_1
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->id:I

    array-length v4, v2

    if-lt v3, v4, :cond_3

    goto :goto_0

    :cond_3
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->id:I

    aget-object v2, v2, v3

    .line 46
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->spritesetProperties:I

    and-int/lit16 v3, v3, 0xf0

    const/16 v4, 0x20

    if-eq v3, v4, :cond_6

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->hp:I

    if-nez v3, :cond_4

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;->name:Ljava/lang/String;

    const-string v4, "X Parasite"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    :cond_4
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->properties:I

    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_5

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;->name:Ljava/lang/String;

    .line 47
    const-string v4, "Ability"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;->name:Ljava/lang/String;

    const-string v4, "Core X"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_5

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;->maxHp:I

    if-ne v3, v12, :cond_5

    goto :goto_2

    :cond_5
    move/from16 v8, v17

    goto :goto_3

    :cond_6
    :goto_2
    move v8, v12

    .line 48
    :goto_3
    if-nez v8, :cond_7

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->hp:I

    if-lez v3, :cond_7

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;->maxHp:I

    if-lez v3, :cond_7

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;->weakness:I

    if-lez v3, :cond_7

    move v3, v12

    goto :goto_4

    :cond_7
    move/from16 v3, v17

    .line 49
    :goto_4
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, v14, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->frames:Ljava/util/Map;

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->frame:I

    aget-wide v6, v1, v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v19, v1

    check-cast v19, [I

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->gfxSlot:I

    mul-int/lit8 v22, v1, 0x40

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->gfxSlot:I

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->paletteRow:I

    add-int v23, v1, v5

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->status:I

    and-int/lit8 v1, v1, 0x40

    if-eqz v1, :cond_8

    move/from16 v24, v12

    goto :goto_5

    :cond_8
    move/from16 v24, v17

    :goto_5
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->status:I

    and-int/lit16 v1, v1, 0x100

    if-eqz v1, :cond_9

    move/from16 v25, v12

    goto :goto_6

    :cond_9
    move/from16 v25, v17

    :goto_6
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->status:I

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->scaling:I

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->rotation:I

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v18, v4

    move/from16 v26, v1

    move/from16 v27, v5

    move/from16 v28, v6

    invoke-static/range {v18 .. v28}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->add(Ljava/util/List;[IIIIIZZIII)V

    .line 51
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->x:F

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->y:F

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->slot:I

    if-eqz v3, :cond_a

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->hp:I

    move v9, v1

    goto :goto_7

    :cond_a
    move/from16 v9, v17

    .line 52
    :goto_7
    if-eqz v3, :cond_b

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;->maxHp:I

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->hp:I

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    move/from16 v17, v1

    :cond_b
    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;->name:Ljava/lang/String;

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->status:I

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->scaling:I

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->rotation:I

    .line 51
    const/16 v18, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v4

    move/from16 v19, v3

    move v3, v5

    move v4, v6

    move v5, v7

    move v6, v9

    move/from16 v7, v17

    move/from16 v9, v18

    move-object v14, v13

    move/from16 v13, v19

    invoke-direct/range {v0 .. v13}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->image(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;Ljava/util/List;FFIIIZZLjava/lang/String;III)Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;

    move-result-object v0

    .line 53
    if-eqz v0, :cond_c

    invoke-interface {v14, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    :cond_c
    move-object v13, v14

    move-object/from16 v14, p0

    goto/16 :goto_0

    .line 43
    :cond_d
    move-object v14, v13

    move-object/from16 v14, p0

    goto/16 :goto_0

    .line 55
    :cond_e
    move-object v14, v13

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 56
    nop

    .line 57
    iget v0, v15, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->pose:I

    const/16 v1, 0xc

    const/4 v13, 0x2

    if-lt v0, v1, :cond_f

    iget v0, v15, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->pose:I

    const/16 v1, 0xf

    if-gt v0, v1, :cond_f

    iget v0, v15, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->slope:I

    if-eqz v0, :cond_11

    const/4 v0, 0x4

    move v10, v0

    move/from16 v0, v17

    goto :goto_9

    .line 58
    :cond_f
    iget v0, v15, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->slope:I

    and-int/lit8 v0, v0, 0x30

    if-eqz v0, :cond_11

    iget v0, v15, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->slope:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_10

    move v0, v13

    goto :goto_8

    :cond_10
    const/4 v0, -0x2

    :goto_8
    const/4 v1, 0x3

    move v10, v1

    goto :goto_9

    .line 59
    :cond_11
    move v10, v13

    move/from16 v0, v17

    :goto_9
    iget v1, v15, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->armFlags:I

    and-int/lit16 v1, v1, 0x2000

    if-eqz v1, :cond_12

    move-object v11, v14

    move-object/from16 v14, p0

    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->frames:Ljava/util/Map;

    iget-wide v2, v15, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->arm:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, [I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v9

    move v3, v0

    move v4, v10

    invoke-static/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->add(Ljava/util/List;[IIIIIZZ)V

    goto :goto_a

    :cond_12
    move-object v11, v14

    move-object/from16 v14, p0

    .line 60
    :goto_a
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->frames:Ljava/util/Map;

    iget-wide v2, v15, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->body:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, [I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v9

    move v3, v0

    move v4, v10

    invoke-static/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->add(Ljava/util/List;[IIIIIZZ)V

    .line 61
    iget v1, v15, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->armFlags:I

    and-int/lit16 v1, v1, 0x1000

    if-eqz v1, :cond_13

    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->frames:Ljava/util/Map;

    iget-wide v2, v15, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->arm:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, [I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v9

    move v3, v0

    move v4, v10

    invoke-static/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->add(Ljava/util/List;[IIIIIZZ)V

    .line 62
    :cond_13
    iget v3, v15, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->x:F

    iget v4, v15, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->y:F

    const/16 v16, 0x100

    const/16 v18, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x1

    const-string v19, "Samus"

    const/16 v20, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v9

    move v9, v10

    move-object/from16 v10, v19

    move-object/from16 v29, v11

    move/from16 v11, v20

    move/from16 v19, v12

    move/from16 v12, v16

    move/from16 v13, v18

    invoke-direct/range {v0 .. v13}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->image(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;Ljava/util/List;FFIIIZZLjava/lang/String;III)Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;

    move-result-object v0

    .line 63
    if-eqz v0, :cond_14

    move-object/from16 v13, v29

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_14
    move-object/from16 v13, v29

    .line 64
    :goto_b
    iget-object v0, v15, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->effects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :cond_15
    :goto_c
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;

    .line 65
    iget-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->table:J

    .line 66
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->name:Ljava/lang/String;

    const-string v4, "Particle"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->particles:Ljava/util/Map;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->type:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    if-eqz v1, :cond_18

    array-length v2, v1

    if-nez v2, :cond_16

    goto :goto_c

    :cond_16
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->stage:I

    const/4 v12, 0x2

    if-lt v2, v12, :cond_17

    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    goto :goto_d

    :cond_17
    move/from16 v2, v17

    :goto_d
    aget-wide v2, v1, v2

    move-wide v1, v2

    goto :goto_e

    :cond_18
    const/4 v12, 0x2

    goto :goto_c

    :cond_19
    const/4 v12, 0x2

    .line 67
    :goto_e
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->frame:I

    if-ltz v3, :cond_1b

    iget-object v3, v14, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->animations:Ljava/util/Map;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    if-eqz v1, :cond_15

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->frame:I

    array-length v3, v1

    if-lt v2, v3, :cond_1a

    goto :goto_c

    :cond_1a
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->frame:I

    aget-wide v2, v1, v2

    move-wide v1, v2

    .line 68
    :cond_1b
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, v14, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->frames:Ljava/util/Map;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, [I

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->palette:I

    iget-boolean v9, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->flipX:Z

    iget-boolean v10, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->flipY:Z

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, v11

    invoke-static/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->add(Ljava/util/List;[IIIIIZZ)V

    .line 69
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->x:F

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->y:F

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->name:Ljava/lang/String;

    const/16 v18, 0x100

    const/16 v20, 0x0

    const/4 v5, -0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v21, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v11

    move/from16 v11, v21

    move/from16 v21, v12

    move/from16 v12, v18

    move-object v14, v13

    move/from16 v13, v20

    invoke-direct/range {v0 .. v13}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->image(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;Ljava/util/List;FFIIIZZLjava/lang/String;III)Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;

    move-result-object v0

    if-eqz v0, :cond_1c

    invoke-interface {v14, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 70
    :cond_1c
    move-object v13, v14

    move-object/from16 v14, p0

    goto/16 :goto_c

    .line 71
    :cond_1d
    move-object v14, v13

    return-object v14
.end method
