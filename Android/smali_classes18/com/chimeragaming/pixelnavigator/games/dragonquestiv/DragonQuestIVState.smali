.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;
.super Ljava/lang/Object;
.source "DragonQuestIVState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;
    }
.end annotation


# static fields
.field public static final ACTORS:J = 0xc2c38L

.field public static final ACTOR_BYTES:I = 0x34e0

.field public static final ACTOR_COUNT:I = 0x24

.field public static final ACTOR_SIZE:I = 0x178

.field public static final CAMERA:J = 0xe8c28L

.field private static final CAMERA_BYTES:I = 0xd0

.field public static final COLLISION:J = 0xf7140L

.field public static final FIELD:J = 0xffa24L

.field private static final FIELD_BYTES:I = 0xc4

.field public static final FLAGS:J = 0x10060L

.field public static final FLAG_BYTES:I = 0x3a0

.field public static final MODULE:J = 0xeb3e8L

.field private static final PICKUP_SIZE:I = 0x28

.field private static final RESIDENT:J = 0x17f00L

.field private static final RESIDENT_SHA:Ljava/lang/String; = "32733afe6cfd97d22d76e2850b5a19dae0b27f440365bc8b851cb81bdd3e2323"

.field private static final TRANSLATION:J = 0x918f4L

.field private static final TRANSLATION_SHA:Ljava/lang/String; = "7416afd066ade583b7d626d335e89199617ce77ddbcc1342f8c86602204ca09c"


# instance fields
.field cameraPointer:J

.field final client:Ljava/lang/Object;

.field collisionPointer:J

.field final effectReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;

.field fieldKey:Ljava/lang/String;

.field fieldPointer:J

.field modulePointer:J

.field final pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field pickupCount:I

.field pickupPointer:J

.field final read:Ljava/lang/reflect/Method;

.field final spriteCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;",
            ">;"
        }
    .end annotation
.end field

.field public volatile status:Ljava/lang/String;

.field final textureReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureReader;

.field final tileReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;

.field verified:Z

.field verifiedAt:J


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->effectReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;

    .line 26
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureReader;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureReader;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->textureReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureReader;

    .line 27
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->tileReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;

    .line 28
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->spriteCache:Ljava/util/Map;

    .line 31
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->fieldKey:Ljava/lang/String;

    .line 32
    const-string v0, "Waiting for Dragon Quest IV"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    .line 35
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->client:Ljava/lang/Object;

    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pair:Ljava/lang/reflect/Constructor;

    .line 36
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->read:Ljava/lang/reflect/Method;

    .line 37
    return-void
.end method

.method static collect(Ljava/util/Map;JI)[B
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JI)[B"
        }
    .end annotation

    .line 42
    new-array v0, p3, [B

    .line 43
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p3, :cond_2

    sub-int v3, p3, v2

    const/16 v4, 0x400

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-long v4, v2

    add-long/2addr v4, p1

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {p0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 44
    if-eqz v4, :cond_1

    array-length v5, v4

    if-eq v5, v3, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {v4, v1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 43
    add-int/lit16 v2, v2, 0x400

    goto :goto_0

    .line 44
    :cond_1
    :goto_1
    const/4 p0, 0x0

    return-object p0

    .line 45
    :cond_2
    return-object v0
.end method

.method public static decode([BI[BJ)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;
    .locals 6

    .line 151
    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-wide v3, p3

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->decode([BI[BJLjava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    move-result-object p0

    return-object p0
.end method

.method private static decode([BI[BJLjava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;
    .locals 27

    .line 153
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    if-eqz v0, :cond_d

    array-length v4, v0

    const/16 v5, 0x34e0

    if-ne v4, v5, :cond_d

    if-eqz v2, :cond_d

    array-length v4, v2

    const/16 v5, 0x40

    if-ne v4, v5, :cond_d

    if-ltz v1, :cond_d

    const v4, 0xffff

    if-le v1, v4, :cond_0

    goto/16 :goto_7

    .line 154
    :cond_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 155
    const/4 v6, 0x0

    const/4 v15, 0x0

    :goto_0
    const/16 v7, 0x24

    if-ge v15, v7, :cond_a

    .line 156
    mul-int/lit16 v14, v15, 0x178

    .line 157
    add-int/lit16 v7, v14, 0x174

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v7

    const/4 v13, 0x1

    if-ne v7, v13, :cond_8

    add-int/lit16 v7, v14, 0x148

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v8

    if-eqz v8, :cond_8

    add-int/lit8 v22, v14, 0x7b

    aget-byte v8, v0, v22

    and-int/lit8 v8, v8, 0x7c

    const/16 v9, 0x3c

    if-eq v8, v9, :cond_1

    move-object/from16 v23, v6

    move v5, v15

    goto/16 :goto_4

    .line 158
    :cond_1
    add-int/lit8 v8, v14, 0x34

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v9

    add-int/lit8 v8, v14, 0x38

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v10

    add-int/lit8 v8, v14, 0x3c

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v11

    .line 159
    move-object/from16 v23, v6

    int-to-long v5, v9

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    const-wide/32 v16, 0xf4240

    cmp-long v5, v5, v16

    if-gtz v5, :cond_7

    int-to-long v5, v10

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    cmp-long v5, v5, v16

    if-gtz v5, :cond_7

    int-to-long v5, v11

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    cmp-long v5, v5, v16

    if-lez v5, :cond_2

    move v5, v15

    goto/16 :goto_4

    .line 160
    :cond_2
    add-int/lit8 v5, v14, 0x73

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    if-eq v5, v13, :cond_3

    const/4 v6, 0x4

    if-eq v5, v6, :cond_3

    const/16 v6, 0x8

    if-eq v5, v6, :cond_3

    move v5, v15

    goto/16 :goto_4

    .line 161
    :cond_3
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v12

    add-int/lit8 v7, v14, 0x70

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v16

    add-int/lit16 v7, v14, 0x140

    .line 162
    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v7

    int-to-short v8, v7

    add-int/lit8 v7, v14, 0x58

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v17

    add-int/lit8 v7, v14, 0x5a

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v18

    add-int/lit8 v7, v14, 0x68

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v19

    add-int/lit8 v7, v14, 0x6c

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v24

    move-object v7, v6

    move/from16 v21, v8

    move v8, v15

    move/from16 v26, v13

    move/from16 v13, v16

    move v3, v14

    move v14, v5

    move v5, v15

    move/from16 v15, v21

    move/from16 v16, v17

    move/from16 v17, v18

    move-wide/from16 v18, v19

    move-wide/from16 v20, v24

    invoke-direct/range {v7 .. v21}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;-><init>(IIIIIIIIIIJJ)V

    .line 163
    aget-byte v7, v0, v22

    and-int/lit16 v7, v7, 0x80

    if-eqz v7, :cond_4

    move/from16 v13, v26

    goto :goto_1

    :cond_4
    const/4 v13, 0x0

    :goto_1
    iput-boolean v13, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->hidden:Z

    const/16 v7, 0x9

    new-array v8, v7, [S

    iput-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->viewRotation:[S

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v7, :cond_5

    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->viewRotation:[S

    mul-int/lit8 v10, v8, 0x2

    add-int v14, v3, v10

    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v10

    int-to-short v10, v10

    aput-short v10, v9, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_5
    add-int/lit8 v14, v3, 0x4c

    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v7

    iput v7, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->offsetX:I

    add-int/lit8 v14, v3, 0x50

    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v7

    iput v7, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->offsetY:I

    add-int/lit8 v14, v3, 0x54

    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v7

    iput v7, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->offsetZ:I

    const/16 v7, 0xc

    new-array v8, v7, [S

    iput-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->nativeQuad:[S

    const/4 v8, 0x0

    :goto_3
    if-ge v8, v7, :cond_6

    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->nativeQuad:[S

    add-int/lit8 v14, v3, 0x7c

    mul-int/lit8 v10, v8, 0x2

    add-int/2addr v14, v10

    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v10

    int-to-short v10, v10

    aput-short v10, v9, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_6
    add-int/lit16 v14, v3, 0x94

    aget-byte v7, v0, v14

    and-int/lit16 v8, v7, 0xff

    add-int/lit16 v14, v3, 0x95

    aget-byte v7, v0, v14

    and-int/lit16 v9, v7, 0xff

    add-int/lit16 v14, v3, 0x98

    aget-byte v7, v0, v14

    and-int/lit16 v10, v7, 0xff

    add-int/lit16 v14, v3, 0x99

    aget-byte v7, v0, v14

    and-int/lit16 v11, v7, 0xff

    add-int/lit16 v14, v3, 0x9c

    aget-byte v7, v0, v14

    and-int/lit16 v12, v7, 0xff

    add-int/lit16 v14, v3, 0x9d

    aget-byte v7, v0, v14

    and-int/lit16 v13, v7, 0xff

    add-int/lit16 v14, v3, 0x9e

    aget-byte v7, v0, v14

    and-int/lit16 v14, v7, 0xff

    add-int/lit16 v7, v3, 0x9f

    aget-byte v7, v0, v7

    and-int/lit16 v15, v7, 0xff

    add-int/lit16 v3, v3, 0x9a

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v16

    filled-new-array/range {v8 .. v16}, [I

    move-result-object v3

    iput-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->nativeUV:[I

    .line 164
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v5, :cond_9

    goto :goto_5

    .line 159
    :cond_7
    move v5, v15

    goto :goto_4

    .line 157
    :cond_8
    move-object/from16 v23, v6

    move v5, v15

    .line 155
    :cond_9
    :goto_4
    move-object/from16 v6, v23

    :goto_5
    add-int/lit8 v15, v5, 0x1

    goto/16 :goto_0

    .line 166
    :cond_a
    move-object/from16 v23, v6

    if-nez v23, :cond_b

    const/4 v0, 0x0

    return-object v0

    .line 167
    :cond_b
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    if-nez p5, :cond_c

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->digest([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    goto :goto_6

    :cond_c
    move-object/from16 v2, p5

    :goto_6
    move-object v0, v7

    move/from16 v1, p1

    move-object/from16 v3, v23

    move-wide/from16 v5, p3

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;-><init>(ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;Ljava/util/List;J)V

    return-object v7

    .line 153
    :cond_d
    :goto_7
    const/4 v0, 0x0

    return-object v0
.end method

.method static decodePickups([BI)Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;",
            ">;"
        }
    .end annotation

    .line 170
    if-nez p1, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 171
    if-eqz p0, :cond_9

    array-length v1, p0

    mul-int/lit8 v2, p1, 0x28

    if-eq v1, v2, :cond_1

    goto/16 :goto_3

    .line 172
    :cond_1
    const/4 v1, 0x0

    move v11, v1

    :goto_0
    if-ge v11, p1, :cond_8

    .line 173
    mul-int/lit8 v2, v11, 0x28

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v4

    add-int/lit8 v3, v2, 0x4

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v5

    add-int/lit8 v3, v2, 0x8

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v3

    ushr-int/lit8 v6, v3, 0x12

    and-int/lit16 v7, v6, 0xff

    ushr-int/lit8 v6, v3, 0x7

    const/4 v8, 0x3

    and-int/2addr v6, v8

    .line 174
    and-int/lit8 v3, v3, 0x10

    if-eqz v3, :cond_7

    if-eqz v4, :cond_7

    if-ltz v5, :cond_7

    const/16 v3, 0xa1

    if-eq v5, v3, :cond_7

    if-eq v7, v8, :cond_2

    const/4 v3, 0x5

    if-eq v7, v3, :cond_2

    const/16 v3, 0xa

    if-lt v7, v3, :cond_7

    const/16 v3, 0xe

    if-le v7, v3, :cond_2

    goto :goto_2

    .line 175
    :cond_2
    ushr-int/lit8 v3, v4, 0x1d

    and-int/2addr v3, v8

    const v8, 0xffff

    and-int/2addr v8, v4

    if-nez v3, :cond_3

    const/16 v3, 0x1800

    goto :goto_1

    :cond_3
    const/4 v9, 0x1

    if-ne v3, v9, :cond_4

    const/16 v3, 0x400

    goto :goto_1

    :cond_4
    const/4 v9, 0x2

    if-ne v3, v9, :cond_5

    const/16 v3, 0x100

    goto :goto_1

    :cond_5
    move v3, v1

    :goto_1
    if-lt v8, v3, :cond_6

    goto :goto_2

    .line 176
    :cond_6
    add-int/lit8 v3, v2, 0x1c

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v3

    int-to-short v8, v3

    add-int/lit8 v3, v2, 0x1e

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v3

    int-to-short v9, v3

    add-int/lit8 v2, v2, 0x20

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v2

    int-to-short v10, v2

    .line 177
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;

    move-object v2, v12

    move v3, v11

    invoke-direct/range {v2 .. v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;-><init>(IIIIIIII)V

    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 172
    :cond_7
    :goto_2
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 179
    :cond_8
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 171
    :cond_9
    :goto_3
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static digest([B)Ljava/lang/String;
    .locals 6

    .line 57
    const-string v0, "0123456789abcdef"

    :try_start_0
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x40

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 58
    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-byte v4, p0, v3

    and-int/lit16 v4, v4, 0xff

    ushr-int/lit8 v5, v4, 0x4

    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v4, v4, 0xf

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 59
    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static half([BI)I
    .locals 1

    .line 53
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method static halfPointer(JI)Z
    .locals 4

    .line 51
    const-wide/16 v0, 0x1

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const-wide v0, 0x80010000L

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    int-to-long v0, p2

    add-long/2addr p0, v0

    const-wide v0, 0x80200000L

    cmp-long p0, p0, v0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static integer([BI)I
    .locals 1

    .line 54
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method static physical(J)J
    .locals 2

    .line 52
    const-wide/32 v0, 0x1fffff

    and-long/2addr p0, v0

    return-wide p0
.end method

.method static pointer(JI)Z
    .locals 4

    .line 50
    const-wide/16 v0, 0x3

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const-wide v0, 0x80010000L

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    int-to-long v0, p2

    add-long/2addr p0, v0

    const-wide v0, 0x80200000L

    cmp-long p0, p0, v0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static word([BI)J
    .locals 2

    .line 55
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result p0

    int-to-long p0, p0

    const-wide v0, 0xffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method batch(Ljava/util/List;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->client:Ljava/lang/Object;

    const-wide/16 v2, 0xc8

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1
.end method

.method public readNative()Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;
    .locals 40

    .line 64
    move-object/from16 v1, p0

    const-string v2, "Connection interrupted"

    const/4 v3, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->verified:Z

    const/4 v12, 0x1

    if-eqz v0, :cond_1

    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->verifiedAt:J

    sub-long v4, v10, v4

    const-wide/32 v6, 0x3b9aca00

    cmp-long v0, v4, v6

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v12

    .line 65
    :goto_1
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/16 v5, 0x3a0

    const-wide/32 v6, 0x10060

    invoke-virtual {v1, v4, v6, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v14, 0xffa24

    const/4 v9, 0x4

    invoke-virtual {v1, v4, v14, v15, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->fieldPointer:J

    const/16 v7, 0xc4

    invoke-static {v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v5

    if-eqz v5, :cond_2

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pickupCount:I

    if-lez v5, :cond_2

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pickupCount:I

    const/16 v6, 0x800

    if-gt v5, v6, :cond_2

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pickupPointer:J

    iget v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pickupCount:I

    mul-int/lit8 v8, v8, 0x28

    invoke-static {v5, v6, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v5

    if-eqz v5, :cond_2

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pickupPointer:J

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v5

    iget v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pickupCount:I

    mul-int/lit8 v8, v8, 0x28

    invoke-virtual {v1, v4, v5, v6, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    :cond_2
    const-wide/32 v5, 0xeb3e8

    invoke-virtual {v1, v4, v5, v6, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v7, 0xf7140    # 5.0001E-318

    invoke-virtual {v1, v4, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v14, 0xe8c28

    invoke-virtual {v1, v4, v14, v15, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 66
    iget-wide v13, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->modulePointer:J

    const/16 v15, 0x30

    invoke-static {v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v13

    const/16 v14, 0x34e0

    const-wide/32 v7, 0xc2c38

    const/16 v5, 0x40

    if-eqz v13, :cond_3

    move-wide/from16 v27, v10

    iget-wide v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collisionPointer:J

    invoke-static {v9, v10, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {v1, v4, v7, v8, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    goto :goto_2

    :cond_3
    move-wide/from16 v27, v10

    .line 67
    :cond_4
    :goto_2
    if-eqz v0, :cond_5

    const-wide/32 v9, 0x17f00

    invoke-virtual {v1, v4, v9, v10, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v9, 0x918f4

    invoke-virtual {v1, v4, v9, v10, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 68
    :cond_5
    iget-wide v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->modulePointer:J

    invoke-static {v9, v10, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v6

    if-eqz v6, :cond_6

    iget-wide v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->modulePointer:J

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v9

    invoke-virtual {v1, v4, v9, v10, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 69
    :cond_6
    iget-wide v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collisionPointer:J

    invoke-static {v9, v10, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v6

    if-eqz v6, :cond_7

    iget-wide v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collisionPointer:J

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v9

    invoke-virtual {v1, v4, v9, v10, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 70
    :cond_7
    iget-wide v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->cameraPointer:J

    const/16 v6, 0xd0

    invoke-static {v9, v10, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v9

    if-eqz v9, :cond_8

    iget-wide v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->cameraPointer:J

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v9

    invoke-virtual {v1, v4, v9, v10, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 71
    :cond_8
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->effectReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;

    invoke-virtual {v9, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->initial(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;Ljava/util/List;)V

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->textureReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureReader;

    invoke-virtual {v9, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureReader;->initial(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;Ljava/util/List;)V

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->tileReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;

    invoke-virtual {v9, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->initial(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;Ljava/util/List;)V

    .line 72
    invoke-virtual {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v10

    .line 73
    if-eqz v0, :cond_d

    .line 74
    const-wide/32 v6, 0x17f00

    invoke-static {v10, v6, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v4

    const-wide/32 v6, 0x918f4

    invoke-static {v10, v6, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v6

    .line 75
    if-eqz v4, :cond_c

    if-nez v6, :cond_9

    goto :goto_4

    .line 76
    :cond_9
    const-string v7, "32733afe6cfd97d22d76e2850b5a19dae0b27f440365bc8b851cb81bdd3e2323"

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->digest([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    const-string v4, "7416afd066ade583b7d626d335e89199617ce77ddbcc1342f8c86602204ca09c"

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->digest([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    goto :goto_3

    .line 77
    :cond_a
    iput-boolean v12, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->verified:Z

    move-wide/from16 v7, v27

    iput-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->verifiedAt:J

    goto :goto_5

    .line 76
    :cond_b
    :goto_3
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->reset()V

    const-string v0, "Different game"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    return-object v3

    .line 75
    :cond_c
    :goto_4
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    return-object v3

    .line 73
    :cond_d
    move-wide/from16 v7, v27

    .line 79
    :goto_5
    const/4 v4, 0x4

    const-wide/32 v12, 0xeb3e8

    invoke-static {v10, v12, v13, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v6

    const-wide/32 v11, 0xf7140    # 5.0001E-318

    invoke-static {v10, v11, v12, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v9

    const-wide/32 v11, 0xe8c28

    invoke-static {v10, v11, v12, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v13

    const-wide/32 v11, 0xc2c38

    invoke-static {v10, v11, v12, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v28

    .line 80
    if-eqz v6, :cond_49

    if-eqz v9, :cond_49

    if-nez v13, :cond_e

    move-object v8, v1

    move-object v1, v2

    goto/16 :goto_28

    .line 81
    :cond_e
    const/4 v11, 0x0

    invoke-static {v6, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6

    :try_start_1
    invoke-static {v9, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v0

    invoke-static {v13, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v12

    .line 82
    invoke-static {v3, v4, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v11
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4

    const-string v14, "Entering area"

    if-eqz v11, :cond_48

    :try_start_2
    invoke-static {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v11

    if-eqz v11, :cond_48

    const/16 v6, 0xd0

    invoke-static {v12, v13, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v11
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4

    if-nez v11, :cond_f

    move-object/from16 v8, p0

    move-object v1, v2

    move-object v0, v14

    goto/16 :goto_27

    .line 83
    :cond_f
    move-object/from16 v15, p0

    move-wide/from16 v29, v7

    :try_start_3
    iget-wide v6, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->modulePointer:J

    cmp-long v6, v3, v6

    if-nez v6, :cond_10

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v6

    const/16 v11, 0x30

    invoke-static {v10, v6, v7, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v6

    goto :goto_6

    :cond_10
    const/4 v6, 0x0

    .line 84
    :goto_6
    iget-wide v8, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collisionPointer:J

    cmp-long v8, v0, v8

    if-nez v8, :cond_11

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v8

    invoke-static {v10, v8, v9, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v8

    goto :goto_7

    :cond_11
    const/4 v8, 0x0

    .line 85
    :goto_7
    move-object/from16 v31, v8

    iget-wide v7, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->cameraPointer:J

    cmp-long v7, v12, v7

    if-nez v7, :cond_12

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v7

    const/16 v11, 0xd0

    invoke-static {v10, v7, v8, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v7

    goto :goto_8

    :cond_12
    const/4 v7, 0x0

    .line 86
    :goto_8
    const-wide/32 v8, 0xffa24

    const/4 v11, 0x4

    invoke-static {v10, v8, v9, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v5

    if-nez v5, :cond_13

    const-wide/16 v8, 0x0

    goto :goto_9

    :cond_13
    const/4 v8, 0x0

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v32

    move-wide/from16 v8, v32

    .line 87
    :goto_9
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v32, v10

    move-object/from16 v33, v14

    const-wide/32 v10, 0xeb3e8

    const/4 v14, 0x4

    invoke-virtual {v15, v5, v10, v11, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v10, 0xf7140    # 5.0001E-318

    invoke-virtual {v15, v5, v10, v11, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v10, 0xe8c28

    invoke-virtual {v15, v5, v10, v11, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v10, 0xffa24

    invoke-virtual {v15, v5, v10, v11, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 88
    const/16 v10, 0xc4

    invoke-static {v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v14

    if-eqz v14, :cond_14

    move-wide/from16 v34, v12

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v11

    invoke-virtual {v15, v5, v11, v12, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    goto :goto_a

    :cond_14
    move-wide/from16 v34, v12

    .line 89
    :goto_a
    if-nez v6, :cond_15

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v11

    const/16 v13, 0x30

    invoke-virtual {v15, v5, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 90
    :cond_15
    if-nez v31, :cond_16

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v11

    const/16 v13, 0x40

    invoke-virtual {v15, v5, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 91
    :cond_16
    if-nez v7, :cond_17

    invoke-static/range {v34 .. v35}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v11

    const/16 v13, 0xd0

    invoke-virtual {v15, v5, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 92
    :cond_17
    if-nez v28, :cond_18

    const-wide/32 v10, 0xc2c38

    const/16 v12, 0x34e0

    invoke-virtual {v15, v5, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 93
    :cond_18
    iget-object v10, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->effectReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;

    move-object/from16 v11, v32

    invoke-virtual {v10, v15, v11, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->dependent(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;Ljava/util/Map;Ljava/util/List;)V

    iget-object v10, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->textureReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureReader;

    invoke-virtual {v10, v15, v11, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureReader;->dependent(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;Ljava/util/Map;Ljava/util/List;)V

    iget-object v10, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->tileReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;

    invoke-virtual {v10, v15, v11, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->dependent(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;Ljava/util/Map;Ljava/util/List;)V

    .line 94
    invoke-virtual {v15, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v10

    .line 95
    const/4 v12, 0x4

    const-wide/32 v13, 0xeb3e8

    invoke-static {v10, v13, v14, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v5

    move-wide/from16 v23, v8

    const-wide/32 v13, 0xf7140    # 5.0001E-318

    invoke-static {v10, v13, v14, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v8

    const-wide/32 v13, 0xe8c28

    invoke-static {v10, v13, v14, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v9

    .line 96
    if-eqz v5, :cond_47

    if-eqz v8, :cond_47

    if-nez v9, :cond_19

    move-object v1, v2

    move-object v8, v15

    goto/16 :goto_26

    .line 97
    :cond_19
    const/4 v13, 0x0

    invoke-static {v5, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v20

    cmp-long v5, v20, v3

    if-nez v5, :cond_46

    invoke-static {v8, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v20

    cmp-long v5, v20, v0

    if-nez v5, :cond_46

    invoke-static {v9, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v8

    cmp-long v5, v8, v34

    if-eqz v5, :cond_1a

    move-object v1, v2

    move-object v8, v15

    move-object/from16 v0, v33

    goto/16 :goto_25

    .line 98
    :cond_1a
    if-nez v6, :cond_1b

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v5

    const/16 v8, 0x30

    invoke-static {v10, v5, v6, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v6

    :cond_1b
    move-object v13, v6

    .line 99
    if-nez v31, :cond_1c

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v5

    const/16 v8, 0x40

    invoke-static {v10, v5, v6, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v5

    move-object v6, v5

    goto :goto_b

    :cond_1c
    move-object/from16 v6, v31

    .line 100
    :goto_b
    if-nez v7, :cond_1d

    invoke-static/range {v34 .. v35}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v7

    const/16 v5, 0xd0

    invoke-static {v10, v7, v8, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v7

    :cond_1d
    move-object v14, v7

    .line 101
    if-nez v28, :cond_1e

    const/16 v5, 0x34e0

    const-wide/32 v7, 0xc2c38

    invoke-static {v10, v7, v8, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v5

    goto :goto_c

    :cond_1e
    move-object/from16 v5, v28

    .line 102
    :goto_c
    if-eqz v13, :cond_45

    if-eqz v6, :cond_45

    if-nez v5, :cond_1f

    move-object v1, v2

    move-object v8, v15

    goto/16 :goto_24

    .line 103
    :cond_1f
    const/4 v7, 0x0

    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v8

    if-ltz v8, :cond_44

    const v7, 0xffff

    if-le v8, v7, :cond_20

    move-object v1, v2

    move-object v8, v15

    move-object/from16 v0, v33

    goto/16 :goto_23

    .line 104
    :cond_20
    move-object/from16 v16, v13

    const/16 v7, 0x3a0

    const-wide/32 v12, 0x10060

    invoke-static {v11, v12, v13, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v12

    if-nez v12, :cond_21

    iput-object v2, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 105
    :cond_21
    invoke-static/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->key([B)Ljava/lang/String;

    move-result-object v17

    .line 106
    move-wide/from16 v36, v3

    move-object v4, v5

    move v5, v8

    move-wide/from16 v38, v23

    move-wide/from16 v18, v29

    const/16 v3, 0xc4

    move-wide/from16 v7, v18

    const/4 v13, 0x4

    move-object/from16 v9, v17

    invoke-static/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->decode([BI[BJLjava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    move-result-object v4

    .line 107
    if-nez v4, :cond_22

    move-object/from16 v5, v33

    iput-object v5, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 108
    :cond_22
    move-object/from16 v5, v33

    invoke-static {v4, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->access$002(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;[B)[B

    invoke-static {v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;->decode([B)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

    move-result-object v7

    iput-object v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

    iget-object v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

    if-nez v7, :cond_23

    iput-object v5, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 109
    :cond_23
    iget-object v7, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->effectReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;

    if-eqz v17, :cond_24

    const/4 v8, 0x1

    goto :goto_d

    :cond_24
    const/4 v8, 0x0

    :goto_d
    invoke-virtual {v7, v11, v10, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->decode(Ljava/util/Map;Ljava/util/Map;Z)Ljava/util/List;

    move-result-object v7

    iput-object v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->effects:Ljava/util/List;

    iget-object v7, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->effectReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;

    iget-wide v7, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->source:J

    iput-wide v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->effectSource:J

    .line 110
    iget-object v7, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->tileReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;

    if-eqz v17, :cond_25

    const/4 v8, 0x1

    goto :goto_e

    :cond_25
    const/4 v8, 0x0

    :goto_e
    invoke-virtual {v7, v11, v10, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->decode(Ljava/util/Map;Ljava/util/Map;Z)Ljava/util/List;

    move-result-object v7

    iput-object v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->tiles:Ljava/util/List;

    .line 111
    iget-object v7, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->textureReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureReader;

    if-eqz v17, :cond_26

    const/4 v8, 0x1

    goto :goto_f

    :cond_26
    const/4 v8, 0x0

    :goto_f
    invoke-virtual {v7, v11, v10, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureReader;->decode(Ljava/util/Map;Ljava/util/Map;Z)Ljava/util/List;

    move-result-object v7

    iput-object v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->textureFrames:Ljava/util/List;

    iget-object v7, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->textureReader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureReader;

    iget-wide v7, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureReader;->source:J

    iput-wide v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->textureSource:J

    .line 112
    move-object/from16 v7, v16

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->decode([BLcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;

    move-result-object v7

    iput-object v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->world:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;

    if-eqz v17, :cond_27

    iget-object v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->world:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;

    if-nez v7, :cond_27

    iput-object v5, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 113
    :cond_27
    move-wide/from16 v7, v36

    iput-wide v7, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->modulePointer:J

    iput-wide v0, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collisionPointer:J

    move-wide/from16 v36, v7

    move-wide/from16 v6, v34

    iput-wide v6, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->cameraPointer:J

    .line 114
    iget-object v6, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->fieldKey:Ljava/lang/String;

    iget-object v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->fieldKey:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_28

    iget-object v6, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->spriteCache:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->clear()V

    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->fieldKey:Ljava/lang/String;

    iput-object v6, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->fieldKey:Ljava/lang/String;

    .line 115
    :cond_28
    const-wide/32 v6, 0xffa24

    invoke-static {v10, v6, v7, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v8

    move-wide/from16 v6, v38

    invoke-static {v6, v7, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v9

    if-eqz v9, :cond_29

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v12

    invoke-static {v10, v12, v13, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v12

    goto :goto_10

    :cond_29
    const/4 v12, 0x0

    .line 116
    :goto_10
    if-eqz v8, :cond_2a

    const/4 v10, 0x0

    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v16

    cmp-long v8, v16, v6

    if-nez v8, :cond_2a

    if-eqz v12, :cond_2a

    const/4 v8, 0x1

    goto :goto_11

    :cond_2a
    const/4 v8, 0x0

    .line 117
    :goto_11
    if-eqz v8, :cond_2b

    const/16 v10, 0x90

    invoke-static {v12, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v16

    move-wide/from16 v9, v16

    goto :goto_12

    :cond_2b
    const-wide/16 v9, 0x0

    :goto_12
    if-eqz v8, :cond_2c

    const/16 v13, 0xc0

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v12

    goto :goto_13

    :cond_2c
    const/4 v12, 0x0

    .line 118
    :goto_13
    if-eqz v8, :cond_2e

    const/16 v8, 0x800

    if-gt v12, v8, :cond_2e

    if-eqz v12, :cond_2d

    mul-int/lit8 v8, v12, 0x28

    invoke-static {v9, v10, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v8

    if-eqz v8, :cond_2e

    :cond_2d
    const/4 v8, 0x1

    goto :goto_14

    :cond_2e
    const/4 v8, 0x0

    .line 119
    :goto_14
    if-eqz v8, :cond_2f

    move-object/from16 v16, v4

    iget-wide v3, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->fieldPointer:J

    cmp-long v3, v6, v3

    if-nez v3, :cond_30

    iget-wide v3, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pickupPointer:J

    cmp-long v3, v9, v3

    if-nez v3, :cond_30

    iget v3, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pickupCount:I

    if-ne v12, v3, :cond_30

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v3

    mul-int/lit8 v13, v12, 0x28

    invoke-static {v11, v3, v4, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v3

    goto :goto_15

    :cond_2f
    move-object/from16 v16, v4

    :cond_30
    const/4 v3, 0x0

    .line 120
    :goto_15
    if-eqz v8, :cond_31

    if-lez v12, :cond_31

    if-nez v3, :cond_31

    const/4 v4, 0x1

    goto :goto_16

    :cond_31
    const/4 v4, 0x0

    .line 121
    :goto_16
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 122
    if-eqz v4, :cond_32

    :try_start_4
    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v14
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    move-object/from16 v21, v3

    mul-int/lit8 v3, v12, 0x28

    move/from16 v22, v8

    move-object/from16 v8, p0

    :try_start_5
    invoke-virtual {v8, v11, v14, v15, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    const/4 v3, 0x4

    const-wide/32 v14, 0xffa24

    invoke-virtual {v8, v11, v14, v15, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v14

    const/16 v3, 0xc4

    invoke-virtual {v8, v11, v14, v15, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    move-object v3, v13

    goto :goto_17

    :cond_32
    move-object/from16 v21, v3

    move/from16 v22, v8

    move-object v3, v13

    move-object v8, v15

    .line 123
    :goto_17
    move-object/from16 v15, v16

    iget-object v14, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_18
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v16
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    if-eqz v16, :cond_36

    :try_start_6
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v13, v16

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    .line 124
    move-object/from16 v16, v14

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->sourceKey()Ljava/lang/String;

    move-result-object v14
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    move-object/from16 v24, v2

    :try_start_7
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->spriteCache:Ljava/util/Map;

    invoke-interface {v2, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;

    iput-object v2, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->source:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;

    .line 125
    iget-object v2, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->source:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;

    if-eqz v2, :cond_33

    move-object/from16 v14, v16

    move-object/from16 v2, v24

    goto :goto_18

    .line 126
    :cond_33
    move-object v2, v15

    iget-wide v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->palettePointer:J

    move-object/from16 v33, v5

    const/16 v5, 0x20

    invoke-static {v14, v15, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->halfPointer(JI)Z

    move-result v14

    if-eqz v14, :cond_35

    iget-wide v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->framesPointer:J

    iget v5, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->directions:I

    mul-int/lit8 v5, v5, 0x50

    invoke-static {v14, v15, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->halfPointer(JI)Z

    move-result v5

    if-nez v5, :cond_34

    goto :goto_19

    .line 127
    :cond_34
    invoke-interface {v3, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-wide v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->palettePointer:J

    invoke-static {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v14

    const/16 v5, 0x20

    invoke-virtual {v8, v11, v14, v15, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    iget-wide v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->framesPointer:J

    invoke-static {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v14

    iget v5, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->directions:I

    mul-int/lit8 v5, v5, 0x50

    invoke-virtual {v8, v11, v14, v15, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 128
    move-object v15, v2

    move-object/from16 v14, v16

    move-object/from16 v2, v24

    move-object/from16 v5, v33

    goto :goto_18

    .line 126
    :cond_35
    :goto_19
    move-object v15, v2

    move-object/from16 v14, v16

    move-object/from16 v2, v24

    move-object/from16 v5, v33

    goto :goto_18

    .line 149
    :catch_0
    move-exception v0

    move-object/from16 v24, v2

    goto/16 :goto_22

    .line 129
    :cond_36
    move-object/from16 v24, v2

    move-object/from16 v33, v5

    move-object v2, v15

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_38

    if-eqz v4, :cond_37

    goto :goto_1a

    :cond_37
    move-object/from16 v3, v21

    move/from16 v0, v22

    goto/16 :goto_1e

    .line 130
    :cond_38
    :goto_1a
    const/4 v5, 0x4

    const-wide/32 v13, 0xeb3e8

    invoke-virtual {v8, v11, v13, v14, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v13, 0xf7140    # 5.0001E-318

    invoke-virtual {v8, v11, v13, v14, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    invoke-virtual {v8, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v11

    .line 131
    const-wide/32 v13, 0xeb3e8

    invoke-static {v11, v13, v14, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v13

    const-wide/32 v14, 0xf7140    # 5.0001E-318

    invoke-static {v11, v14, v15, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v15

    .line 132
    if-eqz v13, :cond_43

    if-nez v15, :cond_39

    goto/16 :goto_21

    .line 133
    :cond_39
    const/4 v5, 0x0

    invoke-static {v13, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v25

    cmp-long v13, v25, v36

    if-nez v13, :cond_42

    invoke-static {v15, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v15

    cmp-long v0, v15, v0

    if-eqz v0, :cond_3a

    goto/16 :goto_20

    .line 134
    :cond_3a
    if-eqz v4, :cond_3c

    .line 135
    const-wide/32 v0, 0xffa24

    const/4 v4, 0x4

    invoke-static {v11, v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v0

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v4

    const/16 v1, 0xc4

    invoke-static {v11, v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v1

    .line 136
    if-eqz v0, :cond_3b

    const/4 v4, 0x0

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v13

    cmp-long v0, v13, v6

    if-nez v0, :cond_3b

    if-eqz v1, :cond_3b

    const/16 v0, 0x90

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v4

    cmp-long v0, v4, v9

    if-nez v0, :cond_3b

    const/16 v0, 0xc0

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v0

    if-ne v0, v12, :cond_3b

    const/4 v0, 0x1

    goto :goto_1b

    :cond_3b
    const/4 v0, 0x0

    .line 137
    :goto_1b
    if-eqz v0, :cond_3d

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v4

    mul-int/lit8 v1, v12, 0x28

    invoke-static {v11, v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v1

    move-object/from16 v21, v1

    goto :goto_1c

    .line 134
    :cond_3c
    move/from16 v0, v22

    .line 139
    :cond_3d
    :goto_1c
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    .line 140
    iget-wide v4, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->palettePointer:J

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v4

    const/16 v13, 0x20

    invoke-static {v11, v4, v5, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v4

    iget-wide v14, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->framesPointer:J

    invoke-static {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v14

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->directions:I

    mul-int/lit8 v5, v5, 0x50

    invoke-static {v11, v14, v15, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object v5

    .line 141
    iget v14, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->directions:I

    invoke-static {v4, v5, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;->decode([B[BI)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;

    move-result-object v4

    .line 142
    if-eqz v4, :cond_3e

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->spriteCache:Ljava/util/Map;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->sourceKey()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v5, v14, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->source:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;

    .line 143
    :cond_3e
    goto :goto_1d

    .line 139
    :cond_3f
    move-object/from16 v3, v21

    .line 145
    :goto_1e
    if-eqz v0, :cond_41

    if-eqz v12, :cond_40

    if-eqz v3, :cond_41

    .line 146
    :cond_40
    invoke-static {v3, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->decodePickups([BI)Ljava/util/List;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->pickups:Ljava/util/List;

    const/4 v0, 0x1

    iput-boolean v0, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->hasPickups:Z

    iput-wide v6, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->fieldPointer:J

    iput-wide v9, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pickupPointer:J

    iput v12, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pickupCount:I

    goto :goto_1f

    .line 147
    :cond_41
    const-wide/16 v0, 0x0

    iput-wide v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pickupPointer:J

    iput-wide v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->fieldPointer:J

    const/4 v0, 0x0

    iput v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pickupCount:I

    .line 148
    :goto_1f
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long v0, v0, v18

    iput-wide v0, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->readNanos:J

    const-string v0, "Live"

    iput-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    return-object v2

    .line 133
    :cond_42
    :goto_20
    move-object/from16 v0, v33

    iput-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    const/4 v1, 0x0

    return-object v1

    .line 132
    :cond_43
    :goto_21
    move-object/from16 v1, v24

    :try_start_8
    iput-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 149
    :catch_1
    move-exception v0

    :goto_22
    move-object/from16 v1, v24

    goto :goto_2a

    :catch_2
    move-exception v0

    goto :goto_29

    .line 103
    :cond_44
    move-object v1, v2

    move-object v8, v15

    move-object/from16 v0, v33

    :goto_23
    iput-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 102
    :cond_45
    move-object v1, v2

    move-object v8, v15

    :goto_24
    iput-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 97
    :cond_46
    move-object v1, v2

    move-object v8, v15

    move-object/from16 v0, v33

    :goto_25
    iput-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 96
    :cond_47
    move-object v1, v2

    move-object v8, v15

    :goto_26
    iput-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 149
    :catch_3
    move-exception v0

    move-object v1, v2

    move-object v8, v15

    goto :goto_2a

    .line 82
    :cond_48
    move-object/from16 v8, p0

    move-object v1, v2

    move-object v0, v14

    :goto_27
    const-wide/16 v2, 0x0

    iput-wide v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->cameraPointer:J

    iput-wide v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collisionPointer:J

    iput-wide v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->modulePointer:J

    iput-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 149
    :catch_4
    move-exception v0

    move-object/from16 v8, p0

    goto :goto_29

    .line 80
    :cond_49
    move-object v8, v1

    move-object v1, v2

    :goto_28
    iput-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_5

    const/4 v1, 0x0

    return-object v1

    .line 149
    :catch_5
    move-exception v0

    goto :goto_2a

    :catch_6
    move-exception v0

    move-object v8, v1

    :goto_29
    move-object v1, v2

    :goto_2a
    iput-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1
.end method

.method request(Ljava/util/List;JI)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;JI)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pair:Ljava/lang/reflect/Constructor;

    int-to-long v2, v0

    add-long/2addr v2, p2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    sub-int v3, p4, v0

    const/16 v4, 0x400

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit16 v0, v0, 0x400

    goto :goto_0

    .line 40
    :cond_0
    return-void
.end method

.method reset()V
    .locals 3

    .line 61
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->verified:Z

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pickupPointer:J

    iput-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->fieldPointer:J

    iput-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->cameraPointer:J

    iput-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collisionPointer:J

    iput-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->modulePointer:J

    iput-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->verifiedAt:J

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pickupCount:I

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->fieldKey:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->spriteCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method
