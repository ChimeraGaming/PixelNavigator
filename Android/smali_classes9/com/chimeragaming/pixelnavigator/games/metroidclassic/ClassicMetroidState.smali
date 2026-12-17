.class public final Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;
.super Ljava/lang/Object;
.source "ClassicMetroidState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;,
        Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;,
        Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;,
        Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;,
        Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;
    }
.end annotation


# instance fields
.field final client:Ljava/lang/Object;

.field final pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field final read:Ljava/lang/reflect/Method;

.field final regions:[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

.field public status:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/4 v0, 0x6

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->regions:[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    .line 17
    const-string v0, "Waiting for gameplay"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->status:Ljava/lang/String;

    .line 19
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->client:Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p2, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->read:Ljava/lang/reflect/Method;

    .line 20
    const-string p2, "kotlin.Pair"

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    const-class v0, Ljava/lang/Object;

    const-class v1, Ljava/lang/Object;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->pair:Ljava/lang/reflect/Constructor;

    .line 21
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 22
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "games/metroid_classic_nes/catalog.json"

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 23
    const/16 v0, 0x2000

    :try_start_0
    new-array v0, v0, [B

    :goto_0
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eq v1, v2, :cond_0

    invoke-virtual {p2, v0, v3, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 24
    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 25
    :cond_1
    new-instance p1, Lorg/json/JSONObject;

    const-string v0, "UTF-8"

    invoke-virtual {p2, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p2, "regions"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 26
    nop

    :goto_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ge v3, p2, :cond_2

    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {p2, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;-><init>(Lorg/json/JSONObject;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->regions:[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->bank:I

    aput-object p2, v0, v1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 27
    :cond_2
    return-void

    .line 22
    :catchall_0
    move-exception p2

    if-eqz p1, :cond_3

    :try_start_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p2
.end method

.method public static bounds(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;[B[B[I[I)[I
    .locals 7

    .line 116
    const/16 v0, 0x30c

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p3, p4

    :goto_0
    const/4 p4, 0x0

    aget p4, p3, p4

    const/4 v0, 0x1

    aget p3, p3, v0

    .line 117
    const/16 v1, 0x49

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result p1

    and-int/lit8 p1, p1, 0x2

    const/16 v1, 0x1f

    if-nez p1, :cond_3

    move p1, p3

    :goto_1
    if-lez p1, :cond_1

    add-int/lit8 v0, p1, -0x1

    invoke-static {p0, p2, p4, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->valid(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;[BII)Z

    move-result v0

    if-eqz v0, :cond_1

    add-int/lit8 p1, p1, -0x1

    goto :goto_1

    :cond_1
    :goto_2
    if-ge p3, v1, :cond_2

    add-int/lit8 v0, p3, 0x1

    invoke-static {p0, p2, p4, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->valid(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;[BII)Z

    move-result v2

    if-eqz v2, :cond_2

    move p3, v0

    goto :goto_2

    .line 122
    :cond_2
    move p0, p3

    move p3, p1

    move p1, p4

    goto :goto_5

    .line 117
    :cond_3
    move p1, p4

    .line 119
    :goto_3
    if-lez p1, :cond_4

    add-int/lit8 v2, p1, -0x1

    invoke-static {p0, p2, v2, p3}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->valid(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;[BII)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->doors:[I

    mul-int/lit8 v3, p3, 0x20

    add-int/lit16 v3, v3, 0x1000

    add-int/2addr v3, p1

    invoke-static {p2, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v4

    aget v2, v2, v4

    and-int/2addr v2, v0

    if-nez v2, :cond_4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->doors:[I

    add-int/lit8 v3, v3, -0x1

    invoke-static {p2, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v3

    aget v2, v2, v3

    and-int/lit8 v2, v2, 0x2

    if-nez v2, :cond_4

    add-int/lit8 p1, p1, -0x1

    goto :goto_3

    .line 120
    :cond_4
    :goto_4
    if-ge p4, v1, :cond_5

    add-int/lit8 v2, p4, 0x1

    invoke-static {p0, p2, v2, p3}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->valid(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;[BII)Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->doors:[I

    mul-int/lit8 v4, p3, 0x20

    add-int/lit16 v4, v4, 0x1000

    add-int/2addr v4, p4

    invoke-static {p2, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v5

    aget v3, v3, v5

    and-int/lit8 v3, v3, 0x2

    if-nez v3, :cond_5

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->doors:[I

    add-int/lit8 v4, v4, 0x1

    invoke-static {p2, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v4

    aget v3, v3, v4

    and-int/2addr v3, v0

    if-nez v3, :cond_5

    move p4, v2

    goto :goto_4

    .line 122
    :cond_5
    move p0, p3

    move v6, p4

    move p4, p1

    move p1, v6

    :goto_5
    filled-new-array {p4, p1, p3, p0}, [I

    move-result-object p0

    return-object p0
.end method

.method static collected([BIII)Z
    .locals 3

    .line 111
    shl-int/lit8 p3, p3, 0x2

    shr-int/lit8 v0, p1, 0x3

    or-int/2addr p3, v0

    shl-int/lit8 p1, p1, 0x5

    or-int/2addr p1, p2

    and-int/lit16 p1, p1, 0xff

    .line 112
    const/4 p2, 0x0

    move v0, p2

    :goto_0
    const/16 v1, 0x886

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v1

    const/16 v2, 0x76

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-ge v0, v1, :cond_1

    add-int/lit16 v1, v0, 0x887

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v1

    if-ne v1, p1, :cond_0

    add-int/lit16 v1, v0, 0x888

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v1

    if-ne v1, p3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    .line 113
    :cond_1
    return p2
.end method

.method static color([BI)I
    .locals 1

    .line 150
    mul-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    and-int/lit8 p1, p0, 0x1f

    mul-int/lit16 p1, p1, 0xff

    div-int/lit8 p1, p1, 0x1f

    shr-int/lit8 v0, p0, 0x5

    and-int/lit8 v0, v0, 0x1f

    mul-int/lit16 v0, v0, 0xff

    div-int/lit8 v0, v0, 0x1f

    shr-int/lit8 p0, p0, 0xa

    and-int/lit8 p0, p0, 0x1f

    mul-int/lit16 p0, p0, 0xff

    div-int/lit8 p0, p0, 0x1f

    invoke-static {p1, v0, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method static locate(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;[B[BI)[I
    .locals 17

    .line 126
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    const/16 v4, 0x49

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v4

    const/16 v5, 0x50

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v5

    const/16 v6, 0x4f

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v6

    .line 127
    const/16 v7, 0xff

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v1

    xor-int/2addr v1, v4

    const/4 v7, 0x1

    and-int/2addr v1, v7

    .line 128
    const/4 v8, 0x2

    if-eq v3, v1, :cond_3

    if-nez v4, :cond_0

    add-int/lit8 v1, v6, 0x1

    :goto_0
    move v4, v1

    move v1, v5

    goto :goto_2

    :cond_0
    if-ne v4, v7, :cond_1

    add-int/lit8 v1, v6, -0x1

    goto :goto_0

    :cond_1
    if-ne v4, v8, :cond_2

    add-int/lit8 v1, v5, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v5, -0x1

    goto :goto_1

    :cond_3
    move v1, v5

    :goto_1
    move v4, v6

    .line 129
    :goto_2
    const/16 v9, 0x3c0

    const/16 v10, 0x80

    const/4 v11, 0x0

    if-ltz v1, :cond_6

    const/16 v12, 0x20

    if-ge v1, v12, :cond_6

    if-ltz v4, :cond_6

    if-ge v4, v12, :cond_6

    .line 130
    mul-int/lit8 v12, v4, 0x20

    add-int/lit16 v12, v12, 0x1000

    add-int/2addr v12, v1

    invoke-static {v2, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v12

    .line 131
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->rooms:[[B

    array-length v13, v13

    if-ge v12, v13, :cond_6

    move v13, v11

    move v14, v13

    :goto_3
    if-ge v13, v9, :cond_5

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->rooms:[[B

    aget-object v15, v15, v12

    aget-byte v15, v15, v13

    mul-int/lit16 v8, v3, 0x400

    add-int/2addr v8, v13

    aget-byte v8, v2, v8

    if-eq v15, v8, :cond_4

    add-int/lit8 v14, v14, 0x1

    :cond_4
    add-int/lit8 v13, v13, 0x1

    const/4 v8, 0x2

    goto :goto_3

    .line 132
    :cond_5
    if-gt v14, v10, :cond_6

    filled-new-array {v1, v4, v12}, [I

    move-result-object v0

    return-object v0

    .line 134
    :cond_6
    nop

    .line 135
    const/4 v4, -0x1

    move v8, v11

    const v12, 0x186a0

    :goto_4
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->rooms:[[B

    array-length v13, v13

    if-ge v8, v13, :cond_a

    .line 136
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->rooms:[[B

    aget-object v13, v13, v8

    .line 137
    move v14, v11

    move v15, v14

    :goto_5
    if-ge v14, v9, :cond_8

    aget-byte v1, v13, v14

    mul-int/lit16 v9, v3, 0x400

    add-int/2addr v9, v14

    aget-byte v9, v2, v9

    if-eq v1, v9, :cond_7

    add-int/lit8 v15, v15, 0x1

    :cond_7
    add-int/lit8 v14, v14, 0x1

    const/16 v9, 0x3c0

    goto :goto_5

    .line 138
    :cond_8
    if-ge v15, v12, :cond_9

    move v4, v8

    move v12, v15

    .line 135
    :cond_9
    add-int/lit8 v8, v8, 0x1

    const/16 v9, 0x3c0

    goto :goto_4

    .line 140
    :cond_a
    const/4 v0, 0x0

    if-le v12, v10, :cond_b

    return-object v0

    .line 141
    :cond_b
    nop

    .line 142
    add-int/lit8 v1, v6, -0x2

    invoke-static {v11, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const v16, 0x186a0

    :goto_6
    add-int/lit8 v3, v6, 0x2

    const/16 v8, 0x1f

    invoke-static {v8, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-gt v1, v3, :cond_f

    add-int/lit8 v3, v5, -0x2

    invoke-static {v11, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    move/from16 v9, v16

    :goto_7
    add-int/lit8 v10, v5, 0x2

    invoke-static {v8, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    if-gt v3, v10, :cond_e

    .line 143
    mul-int/lit8 v10, v1, 0x20

    add-int/lit16 v10, v10, 0x1000

    add-int/2addr v10, v3

    invoke-static {v2, v10}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v10

    if-eq v10, v4, :cond_c

    const/4 v12, 0x2

    goto :goto_8

    .line 144
    :cond_c
    sub-int v10, v3, v5

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    sub-int v12, v1, v6

    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v12

    add-int/2addr v10, v12

    .line 145
    if-ge v10, v9, :cond_d

    const/4 v0, 0x3

    new-array v0, v0, [I

    aput v3, v0, v11

    aput v1, v0, v7

    const/4 v12, 0x2

    aput v4, v0, v12

    move v9, v10

    goto :goto_8

    :cond_d
    const/4 v12, 0x2

    .line 142
    :goto_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_e
    const/4 v12, 0x2

    add-int/lit8 v1, v1, 0x1

    move/from16 v16, v9

    goto :goto_6

    .line 147
    :cond_f
    return-object v0
.end method

.method static u([BI)I
    .locals 0

    .line 149
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method static valid(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;[BII)Z
    .locals 0

    .line 124
    mul-int/lit8 p3, p3, 0x20

    add-int/lit16 p3, p3, 0x1000

    add-int/2addr p3, p2

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result p1

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->rooms:[[B

    array-length p0, p0

    if-ge p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public read()Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;
    .locals 38
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 29
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 30
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v3, 0x80000a0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/16 v4, 0x1e

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 31
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v5, 0x3007200

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/16 v6, 0x800

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v5, v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 32
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v7, 0x2030000

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/16 v8, 0x1400

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v7, v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 33
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v9, 0x5000000

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/16 v10, 0x400

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v9, v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 34
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->read:Ljava/lang/reflect/Method;

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->client:Ljava/lang/Object;

    const-wide/16 v12, 0xa0

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    filled-new-array {v1, v12}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v11, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 35
    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v13, v3

    check-cast v13, [B

    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v14, v3

    check-cast v14, [B

    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v15, v1

    check-cast v15, [B

    .line 36
    const-string v1, "Waiting for gameplay"

    const/4 v3, 0x0

    if-eqz v2, :cond_39

    array-length v5, v2

    if-eq v5, v4, :cond_0

    move-object v7, v0

    goto/16 :goto_24

    .line 37
    :cond_0
    const/16 v5, 0xc

    aget-byte v5, v2, v5

    const/16 v7, 0x46

    if-ne v5, v7, :cond_38

    const/16 v5, 0xd

    aget-byte v5, v2, v5

    const/16 v7, 0x4d

    if-ne v5, v7, :cond_38

    const/16 v5, 0xe

    aget-byte v5, v2, v5

    const/16 v7, 0x52

    if-ne v5, v7, :cond_38

    const/16 v5, 0xf

    aget-byte v5, v2, v5

    const/16 v7, 0x45

    if-ne v5, v7, :cond_38

    const/16 v5, 0x1c

    aget-byte v2, v2, v5

    if-eqz v2, :cond_1

    move-object v7, v0

    goto/16 :goto_23

    .line 38
    :cond_1
    if-eqz v13, :cond_37

    array-length v2, v13

    if-ne v2, v6, :cond_37

    if-eqz v14, :cond_37

    array-length v2, v14

    if-ne v2, v8, :cond_37

    if-eqz v15, :cond_37

    array-length v2, v15

    if-eq v2, v10, :cond_2

    move-object v7, v0

    goto/16 :goto_22

    .line 39
    :cond_2
    const/16 v2, 0x31

    invoke-static {v13, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v2

    if-nez v2, :cond_36

    invoke-static {v13, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v2

    const/4 v5, 0x5

    if-ne v2, v5, :cond_3

    move-object v7, v0

    goto/16 :goto_21

    .line 40
    :cond_3
    const/16 v2, 0x23

    invoke-static {v13, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v2

    .line 41
    const/16 v6, 0x1d

    invoke-static {v13, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v6

    if-nez v6, :cond_35

    invoke-static {v13, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v4

    const/4 v6, 0x3

    if-ne v4, v6, :cond_35

    const/4 v4, 0x1

    if-lt v2, v4, :cond_35

    if-gt v2, v5, :cond_35

    const/16 v7, 0x4f

    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v7

    const/16 v8, 0x1f

    if-gt v7, v8, :cond_35

    const/16 v7, 0x50

    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v7

    const/16 v8, 0x1f

    if-le v7, v8, :cond_4

    move-object v7, v0

    goto/16 :goto_20

    .line 42
    :cond_4
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->regions:[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    aget-object v1, v1, v2

    .line 43
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->colors:[I

    if-nez v2, :cond_5

    invoke-virtual {v1, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->setColors([B)V

    .line 44
    :cond_5
    const/4 v2, 0x0

    invoke-static {v1, v13, v14, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->locate(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;[B[BI)[I

    move-result-object v12

    invoke-static {v1, v13, v14, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->locate(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;[B[BI)[I

    move-result-object v11

    .line 45
    if-eqz v12, :cond_34

    if-nez v11, :cond_6

    move-object v7, v0

    goto/16 :goto_1f

    .line 46
    :cond_6
    const/16 v3, 0x30c

    invoke-static {v13, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v3

    if-nez v3, :cond_7

    move-object v3, v12

    goto :goto_0

    :cond_7
    move-object v3, v11

    .line 47
    :goto_0
    aget v7, v3, v2

    const/16 v10, 0x100

    mul-int/2addr v7, v10

    const/16 v8, 0x30e

    invoke-static {v13, v8}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v8

    add-int v23, v7, v8

    aget v3, v3, v4

    mul-int/lit16 v3, v3, 0xf0

    const/16 v7, 0x30d

    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v7

    add-int/2addr v3, v7

    .line 48
    const/16 v7, 0x51

    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v7

    sub-int v24, v23, v7

    const/16 v7, 0x52

    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v7

    sub-int v25, v3, v7

    .line 49
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 50
    new-instance v26, Ljava/util/ArrayList;

    invoke-direct/range {v26 .. v26}, Ljava/util/ArrayList;-><init>()V

    .line 51
    move v7, v2

    :goto_1
    const/4 v8, 0x6

    if-ge v7, v8, :cond_15

    .line 52
    mul-int/lit8 v8, v7, 0x10

    add-int/lit16 v5, v8, 0xaf4

    invoke-static {v14, v5}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v5

    add-int/lit16 v4, v8, 0xaf7

    invoke-static {v14, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v4

    add-int/lit16 v10, v8, 0x40b

    invoke-static {v13, v10}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v10

    .line 53
    if-eqz v5, :cond_13

    if-ne v5, v6, :cond_8

    move-object/from16 v28, v11

    move-object/from16 v29, v12

    move-object/from16 v30, v15

    goto/16 :goto_9

    .line 54
    :cond_8
    add-int/lit16 v6, v8, 0xafb

    invoke-static {v14, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v6

    if-nez v6, :cond_9

    move-object v6, v12

    goto :goto_2

    :cond_9
    move-object v6, v11

    .line 55
    :goto_2
    move-object/from16 v28, v11

    aget v11, v6, v2

    const/16 v2, 0x100

    mul-int/2addr v11, v2

    add-int/lit16 v2, v8, 0x401

    invoke-static {v13, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v2

    add-int/2addr v2, v11

    const/4 v11, 0x1

    aget v6, v6, v11

    mul-int/lit16 v6, v6, 0xf0

    add-int/lit16 v11, v8, 0x400

    invoke-static {v13, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v11

    add-int/2addr v6, v11

    .line 56
    const/4 v11, 0x5

    if-ne v5, v11, :cond_a

    const/16 v11, 0x80

    if-lt v4, v11, :cond_a

    const/16 v11, 0x83

    if-gt v4, v11, :cond_a

    const/4 v11, 0x1

    goto :goto_3

    :cond_a
    const/4 v11, 0x0

    .line 57
    :goto_3
    move/from16 v16, v4

    add-int/lit16 v4, v8, 0xb02

    invoke-static {v14, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v4

    move-object/from16 v29, v12

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->health:[I

    array-length v12, v12

    if-ge v4, v12, :cond_b

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->health:[I

    aget v12, v12, v4

    goto :goto_4

    :cond_b
    move v12, v10

    .line 58
    :goto_4
    add-int/lit16 v8, v8, 0x40f

    move-object/from16 v30, v15

    invoke-static {v13, v8}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v15

    const/16 v0, 0x80

    and-int/2addr v15, v0

    if-eqz v15, :cond_c

    const/16 v0, 0xff

    if-eq v12, v0, :cond_c

    mul-int/lit8 v12, v12, 0x2

    invoke-static {v0, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 59
    :cond_c
    const/4 v0, 0x1

    if-ne v5, v0, :cond_d

    const/16 v0, 0x10

    if-ge v4, v0, :cond_d

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->initial:[I

    mul-int/lit8 v4, v4, 0x2

    aget v4, v0, v4

    goto :goto_5

    .line 60
    :cond_d
    move/from16 v4, v16

    :goto_5
    if-nez v11, :cond_e

    if-lez v10, :cond_14

    .line 61
    :cond_e
    if-eqz v11, :cond_f

    const/16 v0, 0x2d

    invoke-static {v13, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v0

    const/4 v5, 0x2

    and-int/2addr v0, v5

    const/4 v5, 0x1

    shr-int/2addr v0, v5

    or-int/lit16 v0, v0, 0xa0

    :goto_6
    move/from16 v22, v0

    goto :goto_7

    :cond_f
    const/4 v0, 0x4

    if-ne v5, v0, :cond_10

    const/16 v0, 0xa1

    goto :goto_6

    :cond_10
    invoke-static {v13, v8}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v0

    const/16 v5, 0x80

    and-int/2addr v0, v5

    if-eqz v0, :cond_11

    const/16 v0, 0xa3

    goto :goto_6

    :cond_11
    const/16 v22, 0x0

    .line 62
    :goto_7
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->frames:[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;

    move-object/from16 v16, v1

    move-object/from16 v17, v26

    move-object/from16 v18, v0

    move/from16 v19, v4

    move/from16 v20, v2

    move/from16 v21, v6

    invoke-virtual/range {v16 .. v22}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->compose(Ljava/util/List;[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;IIII)V

    .line 63
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;

    invoke-virtual {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->radius(I)I

    move-result v19

    if-eqz v11, :cond_12

    const/16 v20, 0x0

    goto :goto_8

    :cond_12
    move/from16 v20, v10

    :goto_8
    invoke-static {v10, v12}, Ljava/lang/Math;->max(II)I

    move-result v21

    move-object/from16 v16, v0

    move/from16 v17, v2

    move/from16 v18, v6

    move/from16 v22, v11

    invoke-direct/range {v16 .. v22}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;-><init>(IIIIIZ)V

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 53
    :cond_13
    move-object/from16 v28, v11

    move-object/from16 v29, v12

    move-object/from16 v30, v15

    .line 51
    :cond_14
    :goto_9
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p0

    move-object/from16 v11, v28

    move-object/from16 v12, v29

    move-object/from16 v15, v30

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x5

    const/4 v6, 0x3

    const/16 v10, 0x100

    goto/16 :goto_1

    .line 66
    :cond_15
    move-object/from16 v28, v11

    move-object/from16 v29, v12

    move-object/from16 v30, v15

    const/4 v0, 0x0

    :goto_a
    const/4 v2, 0x2

    if-ge v0, v2, :cond_18

    .line 67
    mul-int/lit8 v2, v0, 0x8

    add-int/lit16 v2, v2, 0x748

    invoke-static {v13, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v11

    .line 68
    const/16 v4, 0xff

    if-ne v11, v4, :cond_16

    move-object v2, v9

    move-object/from16 v5, v28

    move-object/from16 v6, v29

    const/16 v4, 0x100

    goto :goto_c

    .line 69
    :cond_16
    add-int/lit8 v4, v2, 0x3

    invoke-static {v13, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v4

    if-nez v4, :cond_17

    move-object/from16 v4, v29

    goto :goto_b

    :cond_17
    move-object/from16 v4, v28

    .line 70
    :goto_b
    const/4 v5, 0x0

    aget v6, v4, v5

    const/16 v5, 0x100

    mul-int/2addr v6, v5

    add-int/lit8 v7, v2, 0x2

    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v7

    add-int v16, v6, v7

    const/4 v6, 0x1

    aget v4, v4, v6

    mul-int/lit16 v4, v4, 0xf0

    add-int/lit8 v2, v2, 0x1

    invoke-static {v13, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v2

    add-int v17, v4, v2

    .line 71
    const/16 v2, 0x2d

    invoke-static {v13, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v12

    move-object v7, v1

    move-object/from16 v8, v26

    move-object v2, v9

    move/from16 v9, v16

    move v4, v5

    move/from16 v10, v17

    move-object/from16 v5, v28

    move-object/from16 v6, v29

    invoke-virtual/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->powerup(Ljava/util/List;IIII)V

    .line 72
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;

    const/16 v20, 0x0

    const/16 v21, 0x1

    const/16 v18, 0x8

    const/16 v19, 0x0

    move-object v15, v7

    invoke-direct/range {v15 .. v21}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;-><init>(IIIIIZ)V

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 66
    :goto_c
    add-int/lit8 v0, v0, 0x1

    move-object v9, v2

    move-object/from16 v28, v5

    move-object/from16 v29, v6

    goto :goto_a

    .line 74
    :cond_18
    move-object v2, v9

    move-object/from16 v5, v28

    move-object/from16 v6, v29

    const/16 v4, 0x100

    invoke-static {v1, v13, v14, v6, v5}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->bounds(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;[B[B[I[I)[I

    move-result-object v0

    .line 75
    const/4 v7, 0x2

    aget v8, v0, v7

    :goto_d
    const/4 v7, 0x3

    aget v9, v0, v7

    if-gt v8, v9, :cond_25

    const/4 v7, 0x0

    aget v9, v0, v7

    :goto_e
    const/4 v10, 0x1

    aget v11, v0, v10

    if-gt v9, v11, :cond_24

    .line 76
    aget v11, v6, v7

    if-ne v9, v11, :cond_1a

    aget v7, v6, v10

    if-eq v8, v7, :cond_19

    goto :goto_10

    :cond_19
    :goto_f
    const/16 v7, 0xff

    const/16 v10, 0x80

    goto/16 :goto_15

    :cond_1a
    :goto_10
    const/4 v7, 0x0

    aget v10, v5, v7

    if-ne v9, v10, :cond_1b

    const/4 v7, 0x1

    aget v10, v5, v7

    if-ne v8, v10, :cond_1b

    goto :goto_f

    .line 77
    :cond_1b
    mul-int/lit8 v7, v8, 0x20

    add-int/lit16 v7, v7, 0x1000

    add-int/2addr v7, v9

    invoke-static {v14, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v7

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->rooms:[[B

    array-length v10, v10

    if-lt v7, v10, :cond_1c

    const/16 v7, 0xff

    const/16 v10, 0x80

    goto/16 :goto_15

    .line 78
    :cond_1c
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->enemies:[[[I

    aget-object v7, v10, v7

    array-length v10, v7

    const/4 v11, 0x0

    :goto_11
    if-ge v11, v10, :cond_23

    aget-object v12, v7, v11

    .line 79
    const/4 v15, 0x1

    aget v16, v12, v15

    and-int/lit8 v4, v16, 0x3f

    const/16 v15, 0x10

    if-ge v4, v15, :cond_21

    const/16 v16, 0x1

    aget v17, v12, v16

    and-int/lit8 v17, v17, 0x40

    if-eqz v17, :cond_1d

    const/16 v15, 0x74

    invoke-static {v13, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v15

    and-int/lit8 v15, v15, 0x6

    shr-int/lit8 v15, v15, 0x1

    add-int/lit16 v15, v15, 0x87a

    invoke-static {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v15

    if-eqz v15, :cond_1d

    move-object/from16 v27, v7

    move/from16 v28, v10

    const/16 v7, 0xff

    const/16 v10, 0x80

    goto/16 :goto_14

    .line 80
    :cond_1d
    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->initial:[I

    mul-int/lit8 v16, v4, 0x2

    aget v15, v15, v16

    move-object/from16 v27, v7

    mul-int/lit16 v7, v9, 0x100

    const/16 v16, 0x2

    aget v17, v12, v16

    add-int v32, v7, v17

    mul-int/lit16 v7, v8, 0xf0

    const/16 v16, 0x3

    aget v17, v12, v16

    add-int v33, v7, v17

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->health:[I

    aget v4, v7, v4

    .line 81
    move/from16 v28, v10

    const/4 v7, 0x1

    aget v10, v12, v7

    const/16 v7, 0x80

    and-int/2addr v10, v7

    if-eqz v10, :cond_1e

    const/16 v7, 0xff

    if-eq v4, v7, :cond_1f

    mul-int/lit8 v4, v4, 0x2

    invoke-static {v7, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    move/from16 v36, v4

    goto :goto_12

    :cond_1e
    const/16 v7, 0xff

    .line 82
    :cond_1f
    move/from16 v36, v4

    :goto_12
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->frames:[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;

    const/4 v10, 0x1

    aget v12, v12, v10

    const/16 v10, 0x80

    and-int/2addr v12, v10

    if-eqz v12, :cond_20

    const/16 v12, 0xa3

    move/from16 v22, v12

    goto :goto_13

    :cond_20
    const/16 v22, 0x0

    :goto_13
    move-object/from16 v16, v1

    move-object/from16 v17, v26

    move-object/from16 v18, v4

    move/from16 v19, v15

    move/from16 v20, v32

    move/from16 v21, v33

    invoke-virtual/range {v16 .. v22}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->compose(Ljava/util/List;[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;IIII)V

    .line 83
    if-lez v36, :cond_22

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;

    invoke-virtual {v1, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->radius(I)I

    move-result v34

    const/16 v37, 0x0

    move-object/from16 v31, v4

    move/from16 v35, v36

    invoke-direct/range {v31 .. v37}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;-><init>(IIIIIZ)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14

    .line 79
    :cond_21
    move-object/from16 v27, v7

    move/from16 v28, v10

    const/16 v7, 0xff

    const/16 v10, 0x80

    .line 78
    :cond_22
    :goto_14
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v7, v27

    move/from16 v10, v28

    const/16 v4, 0x100

    goto/16 :goto_11

    :cond_23
    const/16 v7, 0xff

    const/16 v10, 0x80

    .line 75
    :goto_15
    add-int/lit8 v9, v9, 0x1

    const/16 v4, 0x100

    const/4 v7, 0x0

    goto/16 :goto_e

    :cond_24
    const/16 v7, 0xff

    const/16 v10, 0x80

    add-int/lit8 v8, v8, 0x1

    const/16 v4, 0x100

    goto/16 :goto_d

    .line 86
    :cond_25
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->pickups:[[I

    array-length v15, v4

    const/4 v12, 0x0

    :goto_16
    if-ge v12, v15, :cond_2b

    aget-object v7, v4, v12

    .line 87
    const/4 v8, 0x0

    aget v9, v7, v8

    const/4 v10, 0x1

    aget v11, v7, v10

    const/16 v16, 0x2

    aget v10, v7, v16

    .line 88
    move-object/from16 v17, v4

    aget v4, v0, v8

    if-lt v9, v4, :cond_2a

    const/4 v4, 0x1

    aget v8, v0, v4

    if-gt v9, v8, :cond_2a

    aget v4, v0, v16

    if-lt v11, v4, :cond_2a

    const/4 v4, 0x3

    aget v8, v0, v4

    if-gt v11, v8, :cond_2a

    invoke-static {v14, v9, v11, v10}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->collected([BIII)Z

    move-result v4

    if-eqz v4, :cond_26

    move/from16 v19, v12

    const/4 v4, 0x3

    const/16 v20, 0x2d

    goto :goto_19

    .line 89
    :cond_26
    const/4 v4, 0x0

    aget v8, v6, v4

    if-ne v9, v8, :cond_28

    const/4 v4, 0x1

    aget v8, v6, v4

    if-eq v11, v8, :cond_27

    goto :goto_18

    :cond_27
    :goto_17
    move/from16 v19, v12

    const/4 v4, 0x3

    const/16 v20, 0x2d

    goto :goto_19

    :cond_28
    :goto_18
    const/4 v4, 0x0

    aget v8, v5, v4

    if-ne v9, v8, :cond_29

    const/4 v8, 0x1

    aget v4, v5, v8

    if-ne v11, v4, :cond_29

    goto :goto_17

    .line 90
    :cond_29
    mul-int/lit16 v9, v9, 0x100

    const/4 v4, 0x3

    aget v8, v7, v4

    add-int v32, v9, v8

    mul-int/lit16 v11, v11, 0xf0

    const/4 v8, 0x4

    aget v7, v7, v8

    add-int v33, v11, v7

    const/16 v11, 0x2d

    invoke-static {v13, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v18

    move-object v7, v1

    move-object/from16 v8, v26

    move/from16 v9, v32

    move/from16 v19, v10

    move/from16 v10, v33

    move/from16 v20, v11

    move/from16 v11, v19

    move/from16 v19, v12

    move/from16 v12, v18

    invoke-virtual/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->powerup(Ljava/util/List;IIII)V

    .line 91
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;

    const/16 v36, 0x0

    const/16 v37, 0x1

    const/16 v34, 0x8

    const/16 v35, 0x0

    move-object/from16 v31, v7

    invoke-direct/range {v31 .. v37}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;-><init>(IIIIIZ)V

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_19

    .line 88
    :cond_2a
    move/from16 v19, v12

    const/4 v4, 0x3

    const/16 v20, 0x2d

    .line 86
    :goto_19
    add-int/lit8 v12, v19, 0x1

    move-object/from16 v4, v17

    goto/16 :goto_16

    .line 93
    :cond_2b
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 94
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 95
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 96
    invoke-interface/range {v26 .. v26}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1a
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2c

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->key()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->renderY:F

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    invoke-interface {v7, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1a

    .line 97
    :cond_2c
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 98
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->objects:[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;

    const/16 v10, 0x303

    invoke-static {v13, v10}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v19

    const/16 v10, 0x4d

    invoke-static {v13, v10}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v10

    const/4 v11, 0x4

    shl-int/lit8 v22, v10, 0x4

    move-object/from16 v16, v1

    move-object/from16 v17, v8

    move-object/from16 v18, v9

    move/from16 v20, v23

    move/from16 v21, v3

    invoke-virtual/range {v16 .. v22}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->compose(Ljava/util/List;[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;IIII)V

    .line 99
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1b
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->key()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->renderY:F

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    invoke-interface {v7, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1b

    .line 100
    :cond_2d
    const/4 v8, 0x0

    :goto_1c
    const/16 v9, 0x100

    if-ge v8, v9, :cond_31

    .line 101
    add-int/lit16 v10, v8, 0x200

    invoke-static {v13, v10}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v10

    add-int/lit16 v11, v8, 0x201

    invoke-static {v13, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v11

    add-int/lit16 v12, v8, 0x202

    invoke-static {v13, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v12

    add-int/lit16 v15, v8, 0x203

    invoke-static {v13, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v15

    .line 102
    const/16 v9, 0xef

    if-ge v10, v9, :cond_30

    const/16 v9, 0x40

    if-ge v10, v9, :cond_2e

    const/16 v9, 0x60

    if-ge v15, v9, :cond_2e

    const/16 v21, 0x1

    goto :goto_1d

    .line 103
    :cond_2e
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;

    add-int v15, v24, v15

    add-int v10, v25, v10

    const/16 v21, 0x1

    add-int/lit8 v10, v10, 0x1

    invoke-direct {v9, v15, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;-><init>(IIII)V

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->key()J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v7, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Float;

    .line 104
    if-eqz v10, :cond_2f

    new-instance v22, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;

    iget v15, v9, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->x:I

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->y:I

    invoke-virtual {v10}, Ljava/lang/Float;->floatValue()F

    move-result v20

    move v10, v15

    move-object/from16 v15, v22

    move/from16 v16, v10

    move/from16 v17, v9

    move/from16 v18, v11

    move/from16 v19, v12

    invoke-direct/range {v15 .. v20}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;-><init>(IIIIF)V

    move-object/from16 v9, v22

    .line 105
    :cond_2f
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->key()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v4, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    .line 102
    :cond_30
    const/16 v21, 0x1

    .line 100
    :goto_1d
    add-int/lit8 v8, v8, 0x4

    goto :goto_1c

    .line 107
    :cond_31
    invoke-interface/range {v26 .. v26}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_32
    :goto_1e
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_33

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->key()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v4, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_32

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    .line 108
    :cond_33
    const-string v4, "Live"

    move-object/from16 v7, p0

    iput-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->status:Ljava/lang/String;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    move-object v11, v4

    move-object v12, v1

    move-object/from16 v15, v30

    move-object/from16 v16, v6

    move-object/from16 v17, v5

    move/from16 v18, v23

    move/from16 v19, v3

    move-object/from16 v20, v0

    move-object/from16 v21, v2

    invoke-direct/range {v11 .. v21}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;[B[B[B[I[IIILjava/util/List;Ljava/util/List;)V

    return-object v4

    .line 45
    :cond_34
    move-object v7, v0

    :goto_1f
    const-string v0, "Changing rooms"

    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->status:Ljava/lang/String;

    return-object v3

    .line 41
    :cond_35
    move-object v7, v0

    :goto_20
    iput-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->status:Ljava/lang/String;

    return-object v3

    .line 39
    :cond_36
    move-object v7, v0

    :goto_21
    const-string v0, "Paused"

    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->status:Ljava/lang/String;

    return-object v3

    .line 38
    :cond_37
    move-object v7, v0

    :goto_22
    iput-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->status:Ljava/lang/String;

    return-object v3

    .line 37
    :cond_38
    move-object v7, v0

    :goto_23
    const-string v0, "Different game"

    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->status:Ljava/lang/String;

    return-object v3

    .line 36
    :cond_39
    move-object v7, v0

    :goto_24
    iput-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->status:Ljava/lang/String;

    return-object v3
.end method
