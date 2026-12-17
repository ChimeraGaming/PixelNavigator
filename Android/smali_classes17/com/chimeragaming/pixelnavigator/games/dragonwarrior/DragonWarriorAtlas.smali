.class final Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;
.super Ljava/lang/Object;
.source "DragonWarriorAtlas.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;
    }
.end annotation


# static fields
.field static final ROOT:Ljava/lang/String; = "games/dragon_warrior_i_ii/"


# instance fields
.field final context:Landroid/content/Context;

.field current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;

.field final glyphs:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field final header:[B

.field final maps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field final spriteData:[B

.field final sprites:[[Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->maps:Ljava/util/Map;

    .line 16
    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x1

    const/4 v2, 0x4

    aput v2, v0, v1

    const/4 v2, 0x0

    const/16 v3, 0x49

    aput v3, v0, v2

    const-class v3, Lorg/json/JSONObject;

    invoke-static {v3, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->sprites:[[Lorg/json/JSONObject;

    .line 17
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$1;

    const/16 v3, 0x80

    const/high16 v4, 0x3f400000    # 0.75f

    invoke-direct {v0, p0, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->glyphs:Ljava/util/LinkedHashMap;

    .line 22
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->context:Landroid/content/Context;

    .line 23
    new-instance p1, Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/String;

    const-string v1, "maps/catalog.json"

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v1

    const-string v3, "UTF-8"

    invoke-direct {v0, v1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 24
    const-string v0, "romHeader"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->header:[B

    move v1, v2

    :goto_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->header:[B

    array-length v3, v3

    if-ge v1, v3, :cond_0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->header:[B

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getInt(I)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 25
    :cond_0
    const-string v0, "maps"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    move v1, v2

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->maps:Ljava/util/Map;

    const-string v5, "key"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 26
    :cond_1
    const-string v0, "sprites"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    :goto_2
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v2, v0, :cond_2

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->sprites:[[Lorg/json/JSONObject;

    const-string v3, "character"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    aget-object v1, v1, v3

    const-string v3, "direction"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    aput-object v0, v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 27
    :cond_2
    const-string p1, "sprites/characters.2bpp"

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->spriteData:[B

    .line 28
    return-void
.end method

.method static brightness(I)Landroid/graphics/ColorFilter;
    .locals 6

    .line 64
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 65
    :cond_0
    const/16 v0, 0x8

    mul-int/2addr p0, v0

    int-to-float p0, p0

    const v1, 0x3f839ce7

    mul-float/2addr p0, v1

    .line 66
    new-instance v2, Landroid/graphics/ColorMatrixColorFilter;

    const/16 v3, 0x14

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput v1, v3, v4

    const/4 v4, 0x1

    const/4 v5, 0x0

    aput v5, v3, v4

    const/4 v4, 0x2

    aput v5, v3, v4

    const/4 v4, 0x3

    aput v5, v3, v4

    const/4 v4, 0x4

    aput p0, v3, v4

    const/4 v4, 0x5

    aput v5, v3, v4

    const/4 v4, 0x6

    aput v1, v3, v4

    const/4 v4, 0x7

    aput v5, v3, v4

    aput v5, v3, v0

    const/16 v0, 0x9

    aput p0, v3, v0

    const/16 v0, 0xa

    aput v5, v3, v0

    const/16 v0, 0xb

    aput v5, v3, v0

    const/16 v0, 0xc

    aput v1, v3, v0

    const/16 v0, 0xd

    aput v5, v3, v0

    const/16 v0, 0xe

    aput p0, v3, v0

    const/16 p0, 0xf

    aput v5, v3, p0

    const/16 p0, 0x10

    aput v5, v3, p0

    const/16 p0, 0x11

    aput v5, v3, p0

    const/high16 p0, 0x3f800000    # 1.0f

    const/16 v0, 0x12

    aput p0, v3, v0

    const/16 p0, 0x13

    aput v5, v3, p0

    invoke-direct {v2, v3}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    .line 67
    return-object v2
.end method

.method static brightnessClamp()Landroid/graphics/ColorFilter;
    .locals 2

    .line 70
    nop

    .line 71
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    const/16 v1, 0x14

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    return-object v0

    :array_0
    .array-data 4
        0x3f78f8f9
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f78f8f9
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f78f8f9
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method static quad([BII[BZ)[I
    .locals 9

    .line 74
    const/16 v0, 0x40

    new-array v0, v0, [I

    .line 75
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x8

    if-ge v2, v3, :cond_4

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_3

    .line 76
    and-int/lit8 v5, p2, 0x40

    if-eqz v5, :cond_0

    rsub-int/lit8 v5, v2, 0x7

    goto :goto_2

    :cond_0
    move v5, v2

    :goto_2
    and-int/lit8 v6, p2, 0x20

    if-eqz v6, :cond_1

    move v6, v4

    goto :goto_3

    :cond_1
    rsub-int/lit8 v6, v4, 0x7

    .line 77
    :goto_3
    mul-int/lit8 v5, v5, 0x2

    add-int/2addr v5, p1

    aget-byte v7, p0, v5

    and-int/lit16 v7, v7, 0xff

    shr-int/2addr v7, v6

    and-int/lit8 v7, v7, 0x1

    add-int/lit8 v5, v5, 0x1

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    shr-int/2addr v5, v6

    and-int/lit8 v5, v5, 0x1

    shl-int/lit8 v5, v5, 0x1

    or-int/2addr v5, v7

    .line 78
    and-int/lit8 v6, p2, 0x7

    mul-int/lit8 v6, v6, 0x4

    add-int/2addr v6, v5

    mul-int/lit8 v6, v6, 0x2

    aget-byte v7, p3, v6

    and-int/lit16 v7, v7, 0xff

    add-int/lit8 v6, v6, 0x1

    aget-byte v6, p3, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/2addr v6, v3

    or-int/2addr v6, v7

    .line 79
    mul-int/lit8 v7, v2, 0x8

    add-int/2addr v7, v4

    if-eqz p4, :cond_2

    if-nez v5, :cond_2

    move v5, v1

    goto :goto_4

    :cond_2
    and-int/lit8 v5, v6, 0x1f

    mul-int/2addr v5, v3

    shr-int/lit8 v8, v6, 0x5

    and-int/lit8 v8, v8, 0x1f

    mul-int/2addr v8, v3

    shr-int/lit8 v6, v6, 0xa

    and-int/lit8 v6, v6, 0x1f

    mul-int/2addr v6, v3

    invoke-static {v5, v8, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    :goto_4
    aput v5, v0, v7

    .line 75
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 81
    :cond_4
    return-object v0
.end method


# virtual methods
.method actor(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;)Landroid/graphics/Bitmap;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 84
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->character:I

    if-ltz v3, :cond_d

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->character:I

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->sprites:[[Lorg/json/JSONObject;

    array-length v5, v5

    if-lt v3, v5, :cond_0

    const/4 v1, 0x0

    goto/16 :goto_9

    .line 85
    :cond_0
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->sprites:[[Lorg/json/JSONObject;

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->character:I

    aget-object v3, v3, v5

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->direction:I

    aget-object v3, v3, v5

    if-eqz v3, :cond_c

    const-string v5, "normal"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    goto/16 :goto_8

    .line 86
    :cond_1
    nop

    .line 87
    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->tile:I

    const/16 v7, 0x10

    mul-int/2addr v6, v7

    .line 88
    const-string v8, "offset"

    const/4 v9, 0x4

    const/4 v11, 0x1

    const/16 v12, 0x8

    if-ltz v6, :cond_6

    add-int/lit16 v13, v6, 0x80

    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->sprites:[B

    array-length v14, v14

    if-gt v13, v14, :cond_6

    iget v14, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->palette:I

    if-ltz v14, :cond_6

    iget v14, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->palette:I

    if-ge v14, v12, :cond_6

    .line 89
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->sprites:[B

    invoke-static {v14, v6, v13}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    .line 90
    const/4 v13, 0x0

    :goto_0
    if-ge v13, v9, :cond_6

    .line 91
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->sprites:[[Lorg/json/JSONObject;

    iget v15, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->character:I

    aget-object v14, v14, v15

    aget-object v14, v14, v13

    if-eqz v14, :cond_5

    invoke-virtual {v14, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_2

    goto :goto_3

    .line 92
    :cond_2
    invoke-virtual {v14, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    .line 93
    const/4 v15, 0x0

    :goto_1
    const/16 v4, 0x80

    if-ge v15, v4, :cond_4

    aget-byte v4, v6, v15

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->spriteData:[B

    add-int v17, v14, v15

    aget-byte v10, v10, v17

    if-eq v4, v10, :cond_3

    const/4 v4, 0x0

    goto :goto_2

    :cond_3
    add-int/lit8 v15, v15, 0x1

    goto :goto_1

    :cond_4
    move v4, v11

    .line 94
    :goto_2
    if-eqz v4, :cond_5

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->ram:[B

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->palette:I

    mul-int/2addr v4, v12

    add-int/lit16 v4, v4, 0xb8

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->palette:I

    mul-int/2addr v5, v12

    add-int/lit16 v5, v5, 0xc0

    invoke-static {v1, v4, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    move-object/from16 v16, v4

    move-object v4, v6

    goto :goto_4

    .line 90
    :cond_5
    :goto_3
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 97
    :cond_6
    const/4 v4, 0x0

    const/16 v16, 0x0

    :goto_4
    if-nez v4, :cond_7

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->spriteData:[B

    add-int/lit16 v5, v1, 0x80

    invoke-static {v4, v1, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 98
    const-string v1, "palette"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    new-array v3, v12, [B

    const/4 v5, 0x0

    :goto_5
    if-ge v5, v12, :cond_8

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->getInt(I)I

    move-result v6

    int-to-byte v6, v6

    aput-byte v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 97
    :cond_7
    move-object/from16 v3, v16

    .line 99
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v3}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->frame:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 100
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->glyphs:Ljava/util/LinkedHashMap;

    invoke-virtual {v5, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    if-eqz v5, :cond_9

    return-object v5

    .line 101
    :cond_9
    const/16 v5, 0x100

    new-array v5, v5, [I

    .line 102
    const/4 v6, 0x0

    :goto_6
    if-ge v6, v9, :cond_b

    .line 103
    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->frame:I

    mul-int/2addr v8, v9

    add-int/2addr v8, v6

    mul-int/2addr v8, v7

    const/4 v10, 0x0

    invoke-static {v4, v8, v10, v3, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->quad([BII[BZ)[I

    move-result-object v8

    .line 104
    move v13, v10

    :goto_7
    if-ge v13, v12, :cond_a

    mul-int/lit8 v14, v13, 0x8

    shr-int/lit8 v15, v6, 0x1

    mul-int/2addr v15, v12

    add-int/2addr v15, v13

    mul-int/2addr v15, v7

    and-int/lit8 v16, v6, 0x1

    mul-int/lit8 v16, v16, 0x8

    add-int v15, v15, v16

    invoke-static {v8, v14, v5, v15, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_7

    .line 102
    :cond_a
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 106
    :cond_b
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v7, v7, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->glyphs:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v2

    .line 85
    :cond_c
    :goto_8
    const/4 v1, 0x0

    return-object v1

    .line 84
    :cond_d
    const/4 v1, 0x0

    :goto_9
    return-object v1
.end method

.method bytes(Ljava/lang/String;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/dragon_warrior_i_ii/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 31
    const/16 v1, 0x4000

    :try_start_1
    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 32
    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 31
    :cond_1
    return-object v1

    .line 30
    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p1, :cond_2

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw v0
.end method

.method image(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/dragon_warrior_i_ii/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 36
    :try_start_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 37
    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 38
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 37
    :cond_0
    return-object v0

    :cond_1
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native image"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 35
    :catchall_0
    move-exception v0

    if-eqz p1, :cond_2

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw v0
.end method

.method map(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 41
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->maps:Ljava/util/Map;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->mapKey()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return-object v3

    .line 42
    :cond_0
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->group:I

    const-string v5, "attributes"

    if-eqz v4, :cond_2

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->ram:[B

    .line 43
    const/16 v6, 0x1d3

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v6

    mul-int/lit8 v6, v6, 0x10

    const-string v7, "width"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    if-ne v6, v7, :cond_1

    const/16 v6, 0x1d4

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v6

    mul-int/lit8 v6, v6, 0x10

    const-string v7, "height"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    if-ne v6, v7, :cond_1

    .line 44
    const/16 v6, 0x1d5

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->word([BI)I

    move-result v6

    const-string v7, "metatiles"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    if-ne v6, v7, :cond_1

    const/16 v6, 0x1d7

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->word([BI)I

    move-result v6

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    if-ne v6, v7, :cond_1

    .line 45
    const/16 v6, 0x1db

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v6

    const-string v7, "bank"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    if-ne v6, v7, :cond_1

    const/16 v6, 0x1dd

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->word([BI)I

    move-result v4

    const-string v6, "graphicsPointer"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    if-eq v4, v6, :cond_2

    :cond_1
    return-object v3

    .line 47
    :cond_2
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;

    if-eqz v4, :cond_3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->key:Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->mapKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;

    return-object v1

    .line 48
    :cond_3
    const-string v4, "image"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->image(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    const-string v6, "tileSheet"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->image(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 49
    const-string v6, "dynamicQuads"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 50
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/16 v8, 0x8

    const/4 v9, 0x1

    if-lez v7, :cond_8

    .line 51
    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v4, v7, v9}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 52
    const/4 v4, 0x0

    move v10, v4

    :goto_0
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v10, v12, :cond_7

    .line 53
    invoke-virtual {v6, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    const-string v13, "tile"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    invoke-virtual {v12, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    .line 54
    const/16 v15, 0x8a

    if-ne v13, v15, :cond_4

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->tile138:[B

    goto :goto_1

    :cond_4
    const/16 v15, 0xff

    if-ne v13, v15, :cond_5

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->tile255:[B

    goto :goto_1

    :cond_5
    move-object v13, v3

    .line 55
    :goto_1
    if-eqz v13, :cond_6

    .line 56
    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->ram:[B

    const/16 v3, 0x78

    const/16 v9, 0xb8

    invoke-static {v15, v3, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    invoke-static {v13, v4, v14, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->quad([BII[BZ)[I

    move-result-object v13

    .line 57
    const-string v3, "quadrant"

    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v9, "x"

    invoke-virtual {v12, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    mul-int/lit8 v9, v9, 0x10

    and-int/lit8 v14, v3, 0x1

    mul-int/2addr v14, v8

    add-int v16, v9, v14

    const-string v9, "y"

    invoke-virtual {v12, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    mul-int/lit8 v9, v9, 0x10

    const/4 v12, 0x1

    shr-int/2addr v3, v12

    mul-int/2addr v3, v8

    add-int v17, v9, v3

    const/16 v18, 0x8

    const/16 v19, 0x8

    const/4 v14, 0x0

    const/16 v15, 0x8

    move-object v12, v7

    invoke-virtual/range {v12 .. v19}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 52
    add-int/lit8 v10, v10, 0x1

    const/4 v3, 0x0

    const/4 v9, 0x1

    goto :goto_0

    .line 55
    :cond_6
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Unresolved native background tile"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 52
    :cond_7
    move-object v10, v7

    goto :goto_2

    .line 50
    :cond_8
    move-object v10, v4

    .line 60
    :goto_2
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->group:I

    if-ne v3, v8, :cond_9

    const-string v3, "Lorasia Castle"

    goto :goto_3

    :cond_9
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->group:I

    const/16 v4, 0x31

    if-ne v3, v4, :cond_a

    const-string v3, "Moonbrooke Castle"

    goto :goto_3

    :cond_a
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->group:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_b

    const-string v3, "Castle"

    goto :goto_3

    :cond_b
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->group:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->variant:I

    add-int/2addr v6, v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v5, v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "Area %02X - %d"

    invoke-static {v3, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    :goto_3
    const-string v4, "name"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 61
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->mapKey()Ljava/lang/String;

    move-result-object v8

    const-string v1, "regions"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    move-object v7, v3

    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Lorg/json/JSONArray;)V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;

    return-object v1
.end method
