.class final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;
.super Ljava/lang/Object;
.source "DawnOfSoulsAtlas.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;,
        Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "games/final_fantasy_i_ii_dawn_of_souls_mob22/"

.field static final GAME:Ljava/lang/String; = "final_fantasy_i_ii_dawn_of_souls_mob22"


# instance fields
.field final context:Landroid/content/Context;

.field final frames:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final indices:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field final maps:Lorg/json/JSONObject;

.field private maps2:Lorg/json/JSONObject;

.field private retainedMap:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;

.field private retainedMapFile:Ljava/lang/String;

.field private retainedMapKey:Ljava/lang/String;

.field final sprites:Lorg/json/JSONObject;

.field private sprites2:Lorg/json/JSONObject;

.field final terrain:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$1;

    const/4 v1, 0x4

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->terrain:Ljava/util/Map;

    .line 34
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$2;

    const/16 v1, 0x80

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->frames:Ljava/util/Map;

    .line 37
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$3;

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$3;-><init>(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->indices:Ljava/util/Map;

    .line 41
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->context:Landroid/content/Context;

    .line 42
    const-string p1, "maps/catalog.json"

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "maps"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->maps:Lorg/json/JSONObject;

    .line 43
    const-string p1, "sprites/catalog.json"

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "sprites"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->sprites:Lorg/json/JSONObject;

    .line 44
    return-void
.end method


# virtual methods
.method actor(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 113
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->actor(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    move-result-object p1

    return-object p1
.end method

.method actor(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 115
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x2

    if-eqz v2, :cond_0

    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->gamePart:I

    if-ne v6, v5, :cond_0

    move v6, v3

    goto :goto_0

    :cond_0
    move v6, v4

    .line 116
    :goto_0
    if-eqz v6, :cond_1

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->sprites2:Lorg/json/JSONObject;

    if-nez v7, :cond_1

    const-string v7, "sprites/ff2/catalog.json"

    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "sprites"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    iput-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->sprites2:Lorg/json/JSONObject;

    .line 117
    :cond_1
    if-eqz v6, :cond_2

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->sprites2:Lorg/json/JSONObject;

    goto :goto_1

    :cond_2
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->sprites:Lorg/json/JSONObject;

    :goto_1
    iget v8, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->spriteId:I

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 118
    const/4 v8, 0x0

    if-nez v7, :cond_3

    return-object v8

    .line 119
    :cond_3
    const-string v9, "frames"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-wide v10, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->frameAddress:J

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    const-string v11, "%08x"

    invoke-static {v9, v11, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 120
    if-nez v7, :cond_4

    return-object v8

    .line 121
    :cond_4
    const-string v9, "file"

    const-string v10, ""

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 122
    const-string v10, "variantFiles"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 123
    if-eqz v6, :cond_5

    if-eqz v10, :cond_5

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->worldVariant:I

    and-int/lit8 v9, v9, 0x3

    invoke-static {v9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 124
    :cond_5
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_6

    return-object v8

    .line 125
    :cond_6
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v6, :cond_7

    const-string v11, "sprites/ff2/"

    goto :goto_2

    :cond_7
    const-string v11, "sprites/"

    :goto_2
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 126
    if-eqz v6, :cond_8

    const-string v10, "indexed"

    invoke-virtual {v7, v10, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_8

    move v10, v3

    goto :goto_3

    :cond_8
    move v10, v4

    .line 127
    :goto_3
    if-eqz v10, :cond_9

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->indices:Ljava/util/Map;

    goto :goto_4

    :cond_9
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->frames:Ljava/util/Map;

    :goto_4
    invoke-virtual {v0, v9, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->bitmap(Ljava/lang/String;Ljava/util/Map;)Landroid/graphics/Bitmap;

    move-result-object v12

    .line 128
    const-string v11, ":"

    if-eqz v10, :cond_10

    .line 129
    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->objectPalette:[B

    array-length v10, v10

    const/16 v13, 0x200

    if-ne v10, v13, :cond_f

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->paletteBank:I

    if-ltz v10, :cond_f

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->paletteBank:I

    const/16 v15, 0xf

    if-le v10, v15, :cond_a

    goto/16 :goto_9

    .line 130
    :cond_a
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, "#"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->paletteBank:I

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->objectPalette:[B

    invoke-static {v10}, Ljava/util/Arrays;->hashCode([B)I

    move-result v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 131
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->frames:Ljava/util/Map;

    invoke-interface {v10, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/graphics/Bitmap;

    .line 132
    if-nez v10, :cond_e

    .line 133
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    mul-int v13, v10, v14

    new-array v4, v13, [I

    .line 134
    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move v5, v13

    move-object v13, v4

    move/from16 v21, v14

    move/from16 v14, v18

    move/from16 v22, v15

    move v15, v10

    move/from16 v18, v10

    move/from16 v19, v21

    invoke-virtual/range {v12 .. v19}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 135
    const/4 v12, 0x0

    :goto_5
    if-ge v12, v5, :cond_d

    .line 136
    aget v13, v4, v12

    ushr-int/lit8 v13, v13, 0x10

    and-int/lit16 v13, v13, 0xff

    .line 137
    aget v14, v4, v12

    ushr-int/lit8 v14, v14, 0x18

    if-eqz v14, :cond_c

    and-int/lit8 v14, v13, 0xf

    if-nez v14, :cond_b

    goto :goto_6

    .line 138
    :cond_b
    iget v15, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->paletteBank:I

    ushr-int/lit8 v13, v13, 0x4

    add-int/2addr v15, v13

    and-int/lit8 v13, v15, 0xf

    .line 139
    mul-int/lit8 v13, v13, 0x20

    mul-int/lit8 v14, v14, 0x2

    add-int/2addr v13, v14

    .line 140
    iget-object v14, v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->objectPalette:[B

    aget-byte v14, v14, v13

    and-int/lit16 v14, v14, 0xff

    iget-object v15, v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->objectPalette:[B

    add-int/2addr v13, v3

    aget-byte v13, v15, v13

    and-int/lit16 v13, v13, 0xff

    shl-int/lit8 v13, v13, 0x8

    or-int/2addr v13, v14

    .line 141
    and-int/lit8 v14, v13, 0x1f

    ushr-int/lit8 v15, v13, 0x5

    and-int/lit8 v15, v15, 0x1f

    ushr-int/lit8 v13, v13, 0xa

    and-int/lit8 v13, v13, 0x1f

    .line 142
    shl-int/lit8 v16, v14, 0x3

    const/16 v17, 0x2

    ushr-int/lit8 v14, v14, 0x2

    or-int v14, v16, v14

    shl-int/lit8 v14, v14, 0x10

    const/high16 v16, -0x1000000

    or-int v14, v14, v16

    shl-int/lit8 v16, v15, 0x3

    ushr-int/lit8 v15, v15, 0x2

    or-int v15, v16, v15

    shl-int/lit8 v15, v15, 0x8

    or-int/2addr v14, v15

    shl-int/lit8 v15, v13, 0x3

    ushr-int/lit8 v13, v13, 0x2

    or-int/2addr v13, v15

    or-int/2addr v13, v14

    aput v13, v4, v12

    const/4 v13, 0x0

    goto :goto_7

    .line 137
    :cond_c
    :goto_6
    const/4 v13, 0x0

    aput v13, v4, v12

    .line 135
    :goto_7
    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    .line 144
    :cond_d
    const/4 v13, 0x0

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v5, v21

    invoke-static {v4, v10, v5, v3}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->frames:Ljava/util/Map;

    invoke-interface {v4, v8, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v12, v3

    goto :goto_8

    .line 132
    :cond_e
    move v13, v4

    move-object v12, v10

    .line 146
    :goto_8
    goto :goto_a

    .line 129
    :cond_f
    :goto_9
    return-object v8

    .line 128
    :cond_10
    move v13, v4

    .line 148
    :goto_a
    const-string v3, "offsetX"

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v4, "offsetY"

    invoke-virtual {v7, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 149
    if-eqz v6, :cond_11

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->flags:I

    ushr-int/lit8 v5, v5, 0x10

    and-int/lit8 v5, v5, 0x3

    move v13, v5

    .line 150
    :cond_11
    if-eqz v13, :cond_17

    .line 151
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "#mirror"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->paletteBank:I

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->objectPalette:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 152
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->frames:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    .line 153
    if-nez v2, :cond_14

    .line 154
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    .line 155
    and-int/lit8 v5, v13, 0x1

    const/high16 v6, -0x40800000    # -1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    if-eqz v5, :cond_12

    move v5, v6

    goto :goto_b

    :cond_12
    move v5, v7

    :goto_b
    and-int/lit8 v8, v13, 0x2

    if-eqz v8, :cond_13

    goto :goto_c

    :cond_13
    move v6, v7

    :goto_c
    invoke-virtual {v2, v5, v6}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 156
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v17

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v18

    const/16 v20, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object v14, v12

    move-object/from16 v19, v2

    invoke-static/range {v14 .. v20}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->frames:Ljava/util/Map;

    invoke-interface {v5, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    :cond_14
    and-int/lit8 v1, v13, 0x1

    if-eqz v1, :cond_15

    neg-int v1, v3

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    sub-int/2addr v1, v3

    move v3, v1

    .line 159
    :cond_15
    const/4 v1, 0x2

    and-int/2addr v1, v13

    if-eqz v1, :cond_16

    neg-int v1, v4

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    sub-int/2addr v1, v4

    move v4, v1

    .line 160
    :cond_16
    move-object v12, v2

    .line 162
    :cond_17
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    invoke-direct {v1, v12, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;-><init>(Landroid/graphics/Bitmap;II)V

    return-object v1
.end method

.method bitmap(Ljava/lang/String;Ljava/util/Map;)Landroid/graphics/Bitmap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Landroid/graphics/Bitmap;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    return-object v0

    .line 54
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/final_fantasy_i_ii_dawn_of_souls_mob22/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 55
    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 56
    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 57
    if-eqz v1, :cond_2

    .line 58
    invoke-interface {p2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 58
    :cond_1
    return-object v1

    .line 57
    :cond_2
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Missing atlas image"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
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

.method json(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/final_fantasy_i_ii_dawn_of_souls_mob22/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 47
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 48
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 49
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 49
    :cond_1
    return-object v1

    .line 46
    :catchall_0
    move-exception v0

    if-eqz p1, :cond_2

    :try_start_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v0
.end method

.method map(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 62
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->gamePart:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x2

    if-ne v2, v5, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    .line 63
    :goto_0
    if-eqz v2, :cond_1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->maps2:Lorg/json/JSONObject;

    if-nez v6, :cond_1

    const-string v6, "maps/ff2/catalog.json"

    invoke-virtual {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "maps"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->maps2:Lorg/json/JSONObject;

    .line 64
    :cond_1
    if-eqz v2, :cond_2

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->maps2:Lorg/json/JSONObject;

    goto :goto_1

    :cond_2
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->maps:Lorg/json/JSONObject;

    :goto_1
    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->mapId:I

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 65
    nop

    .line 66
    const-string v7, "bridgeBuilt"

    const-string v8, "beforeBridge"

    const-string v9, "canalOpen"

    const/16 v10, 0xb

    const-string v11, "variantFiles"

    const/4 v13, 0x3

    if-nez v2, :cond_5

    iget v14, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->mapId:I

    if-nez v14, :cond_5

    .line 67
    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    .line 68
    if-eqz v14, :cond_5

    invoke-virtual {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->eventFlag(I)Z

    move-result v15

    if-eqz v15, :cond_3

    move-object v15, v9

    goto :goto_2

    :cond_3
    invoke-virtual {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->eventFlag(I)Z

    move-result v15

    if-eqz v15, :cond_4

    move-object v15, v7

    goto :goto_2

    :cond_4
    move-object v15, v8

    :goto_2
    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    goto :goto_3

    .line 70
    :cond_5
    const/4 v14, 0x0

    :goto_3
    if-eqz v2, :cond_6

    iget v15, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->mapId:I

    if-nez v15, :cond_6

    .line 71
    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    .line 72
    iget v14, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->worldVariant:I

    invoke-static {v14}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 74
    :cond_6
    const-string v11, ""

    if-eqz v14, :cond_7

    goto :goto_4

    :cond_7
    iget-boolean v14, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->alternateTerrain:Z

    if-eqz v14, :cond_8

    const-string v14, "alternateFile"

    invoke-virtual {v6, v14, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    goto :goto_4

    :cond_8
    const-string v14, "file"

    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 75
    :goto_4
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_1b

    .line 76
    const-string v15, "foregroundFile"

    invoke-virtual {v6, v15, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 77
    if-nez v2, :cond_c

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->mapId:I

    if-nez v12, :cond_c

    .line 78
    const-string v12, "variantForegroundFiles"

    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 79
    if-eqz v12, :cond_b

    invoke-virtual {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->eventFlag(I)Z

    move-result v10

    if-eqz v10, :cond_9

    move-object v7, v9

    goto :goto_5

    :cond_9
    invoke-virtual {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->eventFlag(I)Z

    move-result v9

    if-eqz v9, :cond_a

    goto :goto_5

    :cond_a
    move-object v7, v8

    :goto_5
    invoke-virtual {v12, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 80
    :cond_b
    goto :goto_6

    :cond_c
    if-nez v2, :cond_b

    iget-boolean v7, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->alternateTerrain:Z

    if-eqz v7, :cond_b

    .line 81
    const-string v7, "alternateForegroundFile"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 83
    :goto_6
    if-nez v2, :cond_10

    .line 84
    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->objectPriority:I

    if-lt v7, v5, :cond_d

    move v7, v3

    goto :goto_7

    :cond_d
    move v7, v4

    .line 85
    :goto_7
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_e
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_f

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->flags:I

    ushr-int/lit8 v9, v9, 0x18

    and-int/2addr v9, v13

    if-lt v9, v5, :cond_e

    move v7, v3

    .line 86
    :cond_f
    if-nez v7, :cond_10

    goto :goto_8

    .line 88
    :cond_10
    move-object v11, v15

    :goto_8
    const-string v7, "maps/ff2/"

    const-string v8, "maps/"

    if-eqz v2, :cond_11

    move-object v9, v7

    goto :goto_9

    :cond_11
    move-object v9, v8

    :goto_9
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 89
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, "|"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 90
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->retainedMapKey:Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    const-string v14, "Atlas dimensions differ from native map"

    if-eqz v12, :cond_13

    .line 91
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->retainedMap:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->width:I

    if-ne v2, v3, :cond_12

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->retainedMap:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->height:I

    if-ne v2, v1, :cond_12

    .line 92
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->retainedMap:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;

    return-object v1

    .line 91
    :cond_12
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v14}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 94
    :cond_13
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->retainedMapFile:Ljava/lang/String;

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_14

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->retainedMap:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;

    iget-object v12, v12, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    goto :goto_a

    :cond_14
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->terrain:Ljava/util/Map;

    invoke-virtual {v0, v9, v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->bitmap(Ljava/lang/String;Ljava/util/Map;)Landroid/graphics/Bitmap;

    move-result-object v12

    :goto_a
    move-object/from16 v17, v12

    .line 95
    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    iget v15, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->width:I

    if-ne v12, v15, :cond_1a

    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    iget v15, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->height:I

    if-ne v12, v15, :cond_1a

    .line 96
    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    .line 97
    const-string v15, "contentBounds"

    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v15

    .line 98
    if-eqz v15, :cond_16

    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v13

    const/4 v5, 0x4

    if-ne v13, v5, :cond_16

    .line 99
    invoke-virtual {v15, v4}, Lorg/json/JSONArray;->getInt(I)I

    move-result v5

    invoke-virtual {v15, v3}, Lorg/json/JSONArray;->getInt(I)I

    move-result v3

    const/4 v13, 0x2

    invoke-virtual {v15, v13}, Lorg/json/JSONArray;->getInt(I)I

    move-result v13

    const/4 v4, 0x3

    invoke-virtual {v15, v4}, Lorg/json/JSONArray;->getInt(I)I

    move-result v4

    .line 100
    if-ltz v5, :cond_15

    if-ltz v3, :cond_15

    if-le v13, v5, :cond_15

    if-le v4, v3, :cond_15

    if-gt v13, v12, :cond_15

    if-gt v4, v14, :cond_15

    .line 101
    add-int/lit8 v5, v5, -0x10

    const/4 v15, 0x0

    invoke-static {v15, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v3, v3, -0x10

    invoke-static {v15, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/lit8 v13, v13, 0x10

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    add-int/lit8 v4, v4, 0x10

    invoke-static {v14, v4}, Ljava/lang/Math;->min(II)I

    move-result v14

    move/from16 v20, v3

    move/from16 v19, v5

    goto :goto_c

    .line 100
    :cond_15
    const/4 v15, 0x0

    goto :goto_b

    .line 98
    :cond_16
    move v15, v4

    .line 104
    :goto_b
    move/from16 v19, v15

    move/from16 v20, v19

    :goto_c
    nop

    .line 106
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_19

    .line 107
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v2, :cond_17

    goto :goto_d

    :cond_17
    move-object v7, v8

    :goto_d
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->terrain:Ljava/util/Map;

    invoke-virtual {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->bitmap(Ljava/lang/String;Ljava/util/Map;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 108
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    if-ne v3, v4, :cond_18

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    if-ne v3, v4, :cond_18

    move-object/from16 v23, v2

    goto :goto_e

    :cond_18
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Foreground dimensions differ from native map"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 106
    :cond_19
    const/16 v23, 0x0

    .line 110
    :goto_e
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Area "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->mapId:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "name"

    invoke-virtual {v6, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    sub-int v21, v12, v19

    sub-int v22, v14, v20

    move-object/from16 v16, v2

    invoke-direct/range {v16 .. v23}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;-><init>(Landroid/graphics/Bitmap;Ljava/lang/String;IIIILandroid/graphics/Bitmap;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->retainedMap:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;

    .line 111
    iput-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->retainedMapKey:Ljava/lang/String;

    iput-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->retainedMapFile:Ljava/lang/String;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;->retainedMap:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;

    return-object v1

    .line 95
    :cond_1a
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v14}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 75
    :cond_1b
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Missing alternate terrain"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
