.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;
.super Ljava/lang/Object;
.source "DragonQuestIVState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SpriteSource"
.end annotation


# instance fields
.field public final directions:I

.field public final frameFingerprintSha256:Ljava/lang/String;

.field public nativeFrames:[[S

.field public final paletteSha256:Ljava/lang/String;


# direct methods
.method private constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;->directions:I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;->paletteSha256:Ljava/lang/String;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;->frameFingerprintSha256:Ljava/lang/String;

    return-void
.end method

.method public static decode([B[BI)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;
    .locals 16

    .line 191
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const/4 v3, 0x0

    if-eqz v0, :cond_7

    array-length v4, v0

    const/16 v5, 0x20

    if-ne v4, v5, :cond_7

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 192
    :cond_0
    mul-int/lit8 v4, v2, 0x4

    .line 193
    const/16 v5, 0x8

    const/4 v6, 0x4

    const/4 v7, 0x1

    if-eq v2, v7, :cond_1

    if-eq v2, v6, :cond_1

    if-ne v2, v5, :cond_2

    :cond_1
    array-length v8, v1

    mul-int/lit8 v9, v4, 0x14

    if-eq v8, v9, :cond_3

    :cond_2
    return-object v3

    .line 194
    :cond_3
    mul-int/lit8 v3, v4, 0x10

    new-array v3, v3, [B

    .line 195
    const/4 v8, 0x0

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v9

    const/4 v10, 0x2

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v11

    .line 197
    move v12, v8

    :goto_0
    if-ge v12, v4, :cond_4

    .line 198
    mul-int/lit8 v13, v12, 0x10

    mul-int/lit8 v14, v12, 0x14

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v15

    sub-int/2addr v15, v9

    and-int/lit16 v15, v15, 0xff

    int-to-byte v15, v15

    aput-byte v15, v3, v13

    add-int/lit8 v15, v13, 0x1

    aput-byte v8, v3, v15

    .line 199
    add-int/lit8 v15, v13, 0x2

    add-int/lit8 v7, v14, 0x2

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v7

    sub-int/2addr v7, v11

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    aput-byte v7, v3, v15

    add-int/lit8 v7, v13, 0x3

    aput-byte v8, v3, v7

    .line 200
    add-int/lit8 v7, v14, 0x4

    add-int/lit8 v15, v13, 0x4

    invoke-static {v1, v7, v3, v15, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v14, v14, 0xc

    add-int/2addr v13, v5

    invoke-static {v1, v14, v3, v13, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 197
    add-int/lit8 v12, v12, 0x1

    const/4 v7, 0x1

    goto :goto_0

    .line 202
    :cond_4
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->digest([B)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->digest([B)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v2, v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    new-array v0, v10, [I

    const/16 v2, 0xa

    const/4 v3, 0x1

    aput v2, v0, v3

    aput v4, v0, v8

    sget-object v3, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[S

    iput-object v0, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;->nativeFrames:[[S

    move v0, v8

    :goto_1
    if-ge v0, v4, :cond_6

    move v3, v8

    :goto_2
    if-ge v3, v2, :cond_5

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;->nativeFrames:[[S

    aget-object v6, v6, v0

    mul-int/lit8 v7, v0, 0x14

    mul-int/lit8 v9, v3, 0x2

    add-int/2addr v7, v9

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v7

    int-to-short v7, v7

    aput-short v7, v6, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_6
    return-object v5

    .line 191
    :cond_7
    :goto_3
    return-object v3
.end method
