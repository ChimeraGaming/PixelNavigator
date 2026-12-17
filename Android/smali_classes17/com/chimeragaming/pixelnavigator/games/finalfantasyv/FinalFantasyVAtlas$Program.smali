.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;
.super Ljava/lang/Object;
.source "FinalFantasyVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Program"
.end annotation


# instance fields
.field final mask:I

.field final operations:[[I

.field final sources:[I


# direct methods
.method constructor <init>(I[I[[I)V
    .locals 0

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->mask:I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->sources:[I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->operations:[[I

    return-void
.end method

.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 180
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 181
    const-string v2, "bgMask"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->mask:I

    const-string v2, "sources"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x4

    new-array v4, v3, [I

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->sources:[I

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_0

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->sources:[I

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->getInt(I)I

    move-result v7

    aput v7, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 182
    :cond_0
    const-string v2, "operations"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    new-array v2, v2, [[I

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->operations:[[I

    .line 183
    move v2, v4

    :goto_1
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->operations:[[I

    array-length v3, v3

    if-ge v2, v3, :cond_c

    .line 184
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 185
    const-string v16, "replaceList"

    const-string v17, "moveList"

    const-string v6, "copy"

    const-string v7, "priority"

    const-string v8, "combine"

    const-string v9, "filter"

    const-string v10, "replace"

    const-string v11, "fillRange"

    const-string v12, "sourceRange"

    const-string v13, "bufferCopy"

    const-string v14, "fill"

    const-string v15, "copyList"

    filled-new-array/range {v6 .. v17}, [Ljava/lang/String;

    move-result-object v6

    move v7, v4

    :goto_2
    const/16 v8, 0xc

    if-ge v7, v8, :cond_2

    aget-object v8, v6, v7

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_3

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_2
    const/4 v7, -0x1

    :goto_3
    if-ltz v7, :cond_b

    const/16 v5, 0xb

    if-ne v7, v5, :cond_3

    const/16 v7, 0xa

    .line 186
    :cond_3
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    instance-of v5, v5, Lorg/json/JSONArray;

    if-eqz v5, :cond_4

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v8

    sub-int/2addr v8, v6

    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v8

    goto :goto_4

    :cond_4
    const/4 v8, 0x0

    :goto_4
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-eqz v5, :cond_5

    sub-int/2addr v9, v6

    :cond_5
    if-eqz v5, :cond_6

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v10

    goto :goto_5

    :cond_6
    move v10, v4

    :goto_5
    add-int/2addr v10, v9

    new-array v10, v10, [I

    aput v7, v10, v4

    .line 187
    move v7, v6

    :goto_6
    if-ge v7, v9, :cond_9

    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v11

    instance-of v11, v11, Ljava/lang/Boolean;

    if-eqz v11, :cond_8

    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->getBoolean(I)Z

    move-result v11

    if-eqz v11, :cond_7

    move v11, v6

    goto :goto_7

    :cond_7
    move v11, v4

    goto :goto_7

    :cond_8
    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->getInt(I)I

    move-result v11

    :goto_7
    aput v11, v10, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    .line 188
    :cond_9
    if-eqz v5, :cond_a

    move v3, v4

    :goto_8
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v3, v5, :cond_a

    add-int v5, v9, v3

    invoke-virtual {v8, v3}, Lorg/json/JSONArray;->getInt(I)I

    move-result v6

    aput v6, v10, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_a
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->operations:[[I

    aput-object v10, v3, v2

    .line 183
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    .line 185
    :cond_b
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Invalid native drawing operation"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 190
    :cond_c
    return-void
.end method

.method private static contains([III)Z
    .locals 1

    .line 205
    nop

    :goto_0
    array-length v0, p0

    if-ge p1, v0, :cond_1

    aget v0, p0, p1

    if-ne p2, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static range(IIII)Z
    .locals 2

    .line 206
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-lt p0, p1, :cond_0

    if-gt p0, p2, :cond_0

    move p0, v0

    goto :goto_0

    :cond_0
    move p0, v1

    :goto_0
    and-int/lit8 p1, p3, 0x4

    if-eqz p1, :cond_2

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    move v0, p0

    :goto_1
    return v0
.end method


# virtual methods
.method apply([I[I)V
    .locals 16

    .line 192
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->operations:[[I

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1e

    aget-object v5, v1, v4

    .line 193
    aget v6, v5, v3

    const v7, 0xffff

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-nez v6, :cond_0

    aget v6, v5, v8

    aget v5, v5, v9

    aget v5, p1, v5

    and-int/2addr v5, v7

    aput v5, p2, v6

    goto/16 :goto_a

    .line 194
    :cond_0
    aget v6, v5, v3

    const/4 v10, 0x4

    const/4 v11, 0x3

    if-ne v6, v9, :cond_3

    aget v6, v5, v9

    aget v6, p1, v6

    and-int/2addr v7, v6

    aget v10, v5, v10

    if-eqz v10, :cond_1

    ushr-int/lit8 v6, v6, 0x10

    and-int/2addr v6, v9

    aget v8, v5, v8

    if-ne v6, v8, :cond_1d

    and-int/lit16 v6, v7, 0x3ff

    if-eqz v6, :cond_1d

    aget v5, v5, v11

    aput v7, p2, v5

    goto/16 :goto_a

    :cond_1
    aget v10, v5, v11

    ushr-int/lit8 v6, v6, 0x10

    and-int/2addr v6, v9

    aget v5, v5, v8

    if-ne v6, v5, :cond_2

    goto :goto_1

    :cond_2
    move v7, v3

    :goto_1
    aput v7, p2, v10

    goto/16 :goto_a

    .line 195
    :cond_3
    aget v6, v5, v3

    const/4 v12, 0x6

    const/4 v13, 0x5

    if-ne v6, v8, :cond_6

    aget v6, v5, v13

    aget v10, v5, v12

    aput v3, p2, v10

    aput v3, p2, v6

    :goto_2
    if-lt v8, v9, :cond_1d

    aget v6, v5, v8

    aget v6, p1, v6

    and-int v10, v6, v7

    and-int/lit16 v11, v10, 0x3ff

    if-eqz v11, :cond_5

    ushr-int/lit8 v6, v6, 0x10

    and-int/2addr v6, v9

    add-int/lit8 v11, v8, 0x2

    aget v11, v5, v11

    if-ne v6, v11, :cond_4

    aget v6, v5, v13

    goto :goto_3

    :cond_4
    aget v6, v5, v12

    :goto_3
    aput v10, p2, v6

    :cond_5
    add-int/lit8 v8, v8, -0x1

    goto :goto_2

    .line 196
    :cond_6
    aget v6, v5, v3

    const/16 v14, 0x3ff

    if-ne v6, v11, :cond_a

    aget v6, v5, v10

    aget v10, v5, v8

    aget v10, p2, v10

    and-int/lit8 v12, v6, 0x3

    if-ne v12, v8, :cond_7

    move v7, v14

    :cond_7
    and-int/2addr v7, v10

    invoke-static {v5, v13, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->contains([III)Z

    move-result v7

    and-int/lit8 v8, v6, 0x4

    if-eqz v8, :cond_8

    xor-int/lit8 v7, v7, 0x1

    :cond_8
    if-eqz v7, :cond_9

    aget v6, v5, v11

    aget v5, v5, v9

    aget v5, p2, v5

    aput v5, p2, v6

    goto/16 :goto_a

    :cond_9
    and-int/lit8 v6, v6, 0x8

    if-nez v6, :cond_1d

    aget v5, v5, v11

    aput v3, p2, v5

    goto/16 :goto_a

    .line 197
    :cond_a
    aget v6, v5, v3

    if-ne v6, v10, :cond_d

    aget v6, v5, v9

    aget v6, p2, v6

    aget v10, v5, v8

    and-int/2addr v10, v11

    if-ne v10, v8, :cond_b

    move v7, v14

    :cond_b
    and-int/2addr v6, v7

    :goto_4
    add-int/lit8 v7, v11, 0x1

    array-length v8, v5

    if-ge v7, v8, :cond_1d

    aget v8, v5, v11

    if-ne v6, v8, :cond_c

    aget v6, v5, v9

    aget v5, v5, v7

    aput v5, p2, v6

    goto/16 :goto_a

    :cond_c
    add-int/lit8 v11, v11, 0x2

    goto :goto_4

    .line 198
    :cond_d
    aget v6, v5, v3

    if-ne v6, v13, :cond_11

    aget v6, v5, v13

    and-int/2addr v6, v11

    aget v12, v5, v9

    aget v12, p2, v12

    if-ne v6, v8, :cond_e

    move v7, v14

    :cond_e
    and-int/2addr v7, v12

    if-lt v6, v8, :cond_10

    aget v6, v5, v11

    aget v10, v5, v10

    aget v11, v5, v13

    invoke-static {v7, v6, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->range(IIII)Z

    move-result v6

    if-eqz v6, :cond_f

    goto :goto_5

    :cond_f
    move v6, v3

    goto :goto_6

    :cond_10
    :goto_5
    move v6, v9

    :goto_6
    if-eqz v6, :cond_1d

    aget v6, v5, v9

    aget v5, v5, v8

    aput v5, p2, v6

    goto/16 :goto_a

    .line 199
    :cond_11
    aget v6, v5, v3

    if-ne v6, v12, :cond_18

    aget v6, v5, v13

    and-int/lit8 v12, v6, 0x3

    aget v13, v5, v9

    aget v13, p1, v13

    and-int v15, v13, v7

    if-ne v12, v9, :cond_12

    ushr-int/lit8 v7, v13, 0x11

    and-int/lit16 v7, v7, 0xff

    goto :goto_7

    :cond_12
    if-ne v12, v8, :cond_13

    move v7, v14

    :cond_13
    and-int/2addr v7, v15

    :goto_7
    if-eqz v12, :cond_15

    aget v11, v5, v11

    aget v10, v5, v10

    invoke-static {v7, v11, v10, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->range(IIII)Z

    move-result v7

    if-eqz v7, :cond_14

    goto :goto_8

    :cond_14
    move v9, v3

    :cond_15
    :goto_8
    if-eqz v9, :cond_17

    and-int/lit8 v7, v6, 0x8

    if-eqz v7, :cond_16

    and-int/lit16 v7, v15, 0x3ff

    if-eqz v7, :cond_17

    :cond_16
    aget v5, v5, v8

    aput v15, p2, v5

    goto :goto_a

    :cond_17
    and-int/lit8 v6, v6, 0x8

    if-nez v6, :cond_1d

    aget v5, v5, v8

    aput v3, p2, v5

    goto :goto_a

    .line 200
    :cond_18
    aget v6, v5, v3

    const/4 v12, 0x7

    if-ne v6, v12, :cond_19

    aget v6, v5, v9

    aget v5, v5, v8

    aget v5, p2, v5

    aput v5, p2, v6

    goto :goto_a

    .line 201
    :cond_19
    aget v6, v5, v3

    const/16 v12, 0x8

    if-ne v6, v12, :cond_1a

    aget v6, v5, v9

    aget v5, v5, v8

    aput v5, p2, v6

    goto :goto_a

    .line 202
    :cond_1a
    aget v6, v5, v3

    const/16 v12, 0x9

    if-ne v6, v12, :cond_1b

    aget v6, v5, v9

    goto :goto_9

    :cond_1b
    aget v6, v5, v8

    :goto_9
    aget v6, p2, v6

    aget v12, v5, v11

    and-int/2addr v11, v12

    if-ne v11, v8, :cond_1c

    move v7, v14

    :cond_1c
    and-int/2addr v6, v7

    invoke-static {v5, v10, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Program;->contains([III)Z

    move-result v6

    if-eqz v6, :cond_1d

    aget v6, v5, v9

    aget v5, v5, v8

    aget v5, p2, v5

    aput v5, p2, v6

    .line 192
    :cond_1d
    :goto_a
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 204
    :cond_1e
    return-void
.end method
