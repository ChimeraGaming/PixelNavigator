.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;
.super Ljava/lang/Object;
.source "Bof1GbaState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;
    }
.end annotation


# instance fields
.field private final client:Ljava/lang/Object;

.field private final pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private final read:Ljava/lang/reflect/Method;

.field public status:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const-string v0, "Waiting for gameplay"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    .line 17
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->client:Ljava/lang/Object;

    .line 18
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->pair:Ljava/lang/reflect/Constructor;

    .line 19
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->read:Ljava/lang/reflect/Method;

    .line 20
    return-void
.end method

.method private static actor(Ljava/util/List;[BIZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;",
            ">;[BIZ)V"
        }
    .end annotation

    .line 110
    const/4 v0, -0x1

    invoke-static {p0, p1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->actor(Ljava/util/List;[BIZI)V

    .line 111
    return-void
.end method

.method private static actor(Ljava/util/List;[BIZI)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;",
            ">;[BIZI)V"
        }
    .end annotation

    .line 113
    move-object v0, p1

    add-int/lit8 v1, p2, 0x3a

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v2, p2, 0x30

    aget-byte v3, v0, v2

    and-int/lit8 v8, v3, 0x3f

    .line 114
    and-int/lit8 v3, v1, 0x3

    if-eqz v3, :cond_2

    and-int/lit8 v1, v1, 0x40

    if-nez v1, :cond_2

    if-nez v8, :cond_0

    goto :goto_1

    .line 115
    :cond_0
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    add-int/lit8 v3, p2, 0x2

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v5

    add-int/lit8 v3, p2, 0x6

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v6

    add-int/lit8 v3, p2, 0x26

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v7

    add-int/lit8 v3, p2, 0x1c

    .line 116
    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v9

    add-int/lit8 v3, p2, 0x41

    aget-byte v3, v0, v3

    const/4 v4, 0x1

    shr-int/2addr v3, v4

    and-int/lit8 v10, v3, 0x7

    aget-byte v2, v0, v2

    and-int/lit16 v11, v2, 0xc0

    add-int/lit8 v2, p2, 0x40

    aget-byte v0, v0, v2

    if-eqz v0, :cond_1

    move v12, v4

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    move v12, v0

    :goto_0
    move-object v4, v1

    move/from16 v13, p3

    invoke-direct/range {v4 .. v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;-><init>(IIIIIIIZZ)V

    .line 117
    move/from16 v0, p4

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->enemySlot:I

    move-object v0, p0

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    return-void

    .line 114
    :cond_2
    :goto_1
    return-void
.end method

.method private static bytes(Ljava/util/Map;JI)[B
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JI)[B"
        }
    .end annotation

    .line 25
    new-array v0, p3, [B

    .line 26
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p3, :cond_2

    .line 27
    int-to-long v3, v2

    add-long/2addr v3, p1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    sub-int v4, p3, v2

    const/16 v5, 0x4000

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 28
    if-eqz v3, :cond_1

    array-length v5, v3

    if-eq v5, v4, :cond_0

    goto :goto_1

    .line 29
    :cond_0
    invoke-static {v3, v1, v0, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 26
    add-int/lit16 v2, v2, 0x4000

    goto :goto_0

    .line 28
    :cond_1
    :goto_1
    const/4 p0, 0x0

    return-object p0

    .line 31
    :cond_2
    return-object v0
.end method

.method public static decodeName([BII)Ljava/lang/String;
    .locals 5

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 130
    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_8

    add-int v2, p1, v1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    if-nez v2, :cond_0

    goto :goto_3

    .line 131
    :cond_0
    const/4 v3, 0x2

    const/16 v4, 0x20

    if-ne v2, v3, :cond_1

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_1
    if-lt v2, v4, :cond_2

    const/16 v3, 0x29

    if-gt v2, v3, :cond_2

    add-int/lit8 v2, v2, 0x30

    sub-int/2addr v2, v4

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 132
    :cond_2
    const/16 v3, 0x2a

    if-lt v2, v3, :cond_3

    const/16 v4, 0x43

    if-gt v2, v4, :cond_3

    add-int/lit8 v2, v2, 0x41

    sub-int/2addr v2, v3

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 133
    :cond_3
    const/16 v3, 0x48

    if-lt v2, v3, :cond_4

    const/16 v4, 0x61

    if-gt v2, v4, :cond_4

    add-int/lit8 v2, v2, 0x61

    sub-int/2addr v2, v3

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 134
    :cond_4
    const/16 v3, 0xef

    if-ne v2, v3, :cond_5

    const/16 v2, 0x2e

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_5
    const/16 v3, 0xf0

    if-ne v2, v3, :cond_6

    const/16 v2, 0x2d

    goto :goto_1

    :cond_6
    const/16 v3, 0x44

    if-ne v2, v3, :cond_7

    const/16 v2, 0x2f

    goto :goto_1

    .line 130
    :cond_7
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 135
    :cond_8
    :goto_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static half([BI)I
    .locals 1

    .line 119
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private request(Ljava/util/List;JI)V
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

    .line 22
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->pair:Ljava/lang/reflect/Constructor;

    int-to-long v2, v0

    add-long/2addr v2, p2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    sub-int v3, p4, v0

    const/16 v4, 0x4000

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit16 v0, v0, 0x4000

    goto :goto_0

    .line 23
    :cond_0
    return-void
.end method

.method private static word([BI)J
    .locals 3

    .line 120
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v0

    int-to-long v0, v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result p0

    int-to-long p0, p0

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method public read([I)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;
    .locals 1

    .line 33
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->readScene([I)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public readScene([I)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;
    .locals 53

    .line 35
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "Loading map"

    const-string v3, "Connection interrupted"

    const-string v4, "Waiting for gameplay"

    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    .line 37
    :try_start_0
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 38
    const/16 v7, 0x1e

    const-wide/32 v8, 0x80000a0

    invoke-direct {v1, v6, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->request(Ljava/util/List;JI)V

    .line 39
    const/16 v10, 0x3000

    const-wide/32 v11, 0x3002300

    invoke-direct {v1, v6, v11, v12, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->request(Ljava/util/List;JI)V

    .line 40
    const/16 v13, 0x32

    const-wide/32 v14, 0x3001674

    invoke-direct {v1, v6, v14, v15, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->request(Ljava/util/List;JI)V

    .line 41
    const-wide/32 v13, 0x202b1c0

    const/16 v15, 0x2000

    invoke-direct {v1, v6, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->request(Ljava/util/List;JI)V

    .line 42
    const-wide/32 v13, 0x202e03e

    const/16 v15, 0x20

    invoke-direct {v1, v6, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->request(Ljava/util/List;JI)V

    .line 43
    const-wide/32 v13, 0x202df8e

    const/16 v15, 0x40

    invoke-direct {v1, v6, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->request(Ljava/util/List;JI)V

    .line 44
    const-wide/32 v13, 0x5000000

    const/16 v15, 0x400

    invoke-direct {v1, v6, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->request(Ljava/util/List;JI)V

    .line 45
    const-wide/32 v13, 0x6000000

    const/16 v15, 0x4000

    invoke-direct {v1, v6, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->request(Ljava/util/List;JI)V

    .line 46
    const-wide/32 v13, 0x6004000

    const v5, 0x8000

    invoke-direct {v1, v6, v13, v14, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->request(Ljava/util/List;JI)V

    .line 47
    const-wide/32 v13, 0x6010000

    invoke-direct {v1, v6, v13, v14, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->request(Ljava/util/List;JI)V

    .line 48
    const-wide/32 v13, 0x600c000

    invoke-direct {v1, v6, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->request(Ljava/util/List;JI)V

    .line 49
    const-wide/32 v13, 0x4000000

    const/16 v5, 0x60

    invoke-direct {v1, v6, v13, v14, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->request(Ljava/util/List;JI)V

    .line 51
    const-wide/32 v13, 0x2000810

    invoke-direct {v1, v6, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->request(Ljava/util/List;JI)V

    .line 52
    const-wide/32 v13, 0x200d280

    invoke-direct {v1, v6, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->request(Ljava/util/List;JI)V

    const-wide/32 v13, 0x20131b0

    invoke-direct {v1, v6, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->request(Ljava/util/List;JI)V

    .line 53
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->read:Ljava/lang/reflect/Method;

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->client:Ljava/lang/Object;

    const-wide/16 v16, 0xfa

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    filled-new-array {v6, v14}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v13, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    .line 54
    invoke-static {v5, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v6

    invoke-static {v5, v11, v12, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v7

    .line 55
    if-eqz v6, :cond_20

    if-nez v7, :cond_0

    move-object v4, v3

    goto/16 :goto_11

    .line 56
    :cond_0
    new-instance v8, Ljava/lang/String;

    sget-object v9, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v10, 0xc

    const/4 v11, 0x4

    invoke-direct {v8, v6, v10, v11, v9}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v9, "ABFE"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1f

    const/16 v8, 0x12

    aget-byte v8, v6, v8

    const/16 v9, -0x6a

    if-ne v8, v9, :cond_1f

    const/16 v8, 0x1c

    aget-byte v6, v6, v8

    if-eqz v6, :cond_1

    goto/16 :goto_10

    .line 58
    :cond_1
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    .line 59
    const/16 v6, 0x184

    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v6

    const/16 v8, 0x182

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v8

    const/16 v9, 0x180

    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v9

    .line 60
    const/16 v12, 0x1f0

    if-ge v6, v12, :cond_1e

    array-length v12, v0

    if-ge v8, v12, :cond_1e

    if-gt v9, v11, :cond_1e

    const/16 v12, 0x2580

    invoke-static {v7, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->word([BI)J

    move-result-wide v12

    const-wide/32 v16, 0x30023e0

    cmp-long v12, v12, v16

    if-nez v12, :cond_1e

    const/16 v12, 0x208

    invoke-static {v7, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v12

    if-eqz v12, :cond_2

    goto/16 :goto_f

    .line 61
    :cond_2
    const-wide/32 v12, 0x202b1c0

    const/16 v14, 0x2000

    invoke-static {v5, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v23

    const-wide/32 v12, 0x202e03e

    const/16 v14, 0x20

    invoke-static {v5, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v24

    .line 62
    const-wide/32 v12, 0x202df8e

    const/16 v14, 0x40

    invoke-static {v5, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v25

    .line 63
    const-wide/32 v12, 0x5000000

    const/16 v14, 0x400

    invoke-static {v5, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v26

    const-wide/32 v12, 0x6004000

    const v14, 0x8000

    invoke-static {v5, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v12

    .line 64
    const-wide/32 v10, 0x6000000

    invoke-static {v5, v10, v11, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v10
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 65
    move-object v11, v2

    move-object/from16 v35, v3

    const-wide/32 v2, 0x6010000

    :try_start_1
    invoke-static {v5, v2, v3, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v28

    const-wide/32 v2, 0x4000000

    const/16 v14, 0x60

    invoke-static {v5, v2, v3, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v2

    .line 66
    const-wide/32 v13, 0x600c000

    invoke-static {v5, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v14

    .line 67
    move-object/from16 v17, v4

    const-wide/32 v3, 0x2000810

    invoke-static {v5, v3, v4, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v29

    .line 68
    const-wide/32 v3, 0x200d280

    invoke-static {v5, v3, v4, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v30

    const-wide/32 v3, 0x20131b0

    invoke-static {v5, v3, v4, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v31

    .line 69
    if-eqz v23, :cond_1d

    if-eqz v24, :cond_1d

    if-eqz v25, :cond_1d

    if-eqz v26, :cond_1d

    if-eqz v12, :cond_1d

    if-eqz v10, :cond_1d

    if-eqz v28, :cond_1d

    if-eqz v2, :cond_1d

    if-eqz v29, :cond_1d

    if-eqz v30, :cond_1d

    if-nez v31, :cond_3

    goto/16 :goto_e

    .line 70
    :cond_3
    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v4

    const/16 v13, 0x8

    invoke-static {v2, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v15

    const/16 v3, 0xa

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v13

    move-object/from16 v36, v14

    const/16 v3, 0xc

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v14

    .line 71
    and-int/lit8 v18, v4, 0x7

    if-nez v18, :cond_1c

    const/16 v3, 0x2b90

    invoke-static {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v3

    if-eqz v3, :cond_4

    move-object/from16 v0, v17

    move-object/from16 v4, v35

    goto/16 :goto_d

    .line 72
    :cond_4
    and-int/lit16 v3, v4, 0xf00

    move-object/from16 v37, v5

    const/16 v5, 0xf00

    if-ne v3, v5, :cond_5

    and-int/lit16 v3, v15, 0x8c

    const/16 v5, 0x8

    if-ne v3, v5, :cond_5

    and-int/lit16 v3, v13, 0x8c

    if-ne v3, v5, :cond_5

    and-int/lit16 v3, v14, 0x8c

    if-ne v3, v5, :cond_5

    const-string v0, "Game menu"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 73
    :cond_5
    const/4 v3, 0x0

    :goto_0
    const/16 v5, 0x200

    const/16 v21, 0x1

    if-ge v3, v5, :cond_7

    aget-byte v5, v26, v3

    if-eqz v5, :cond_6

    const/4 v3, 0x0

    goto :goto_1

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_7
    move/from16 v3, v21

    .line 74
    :goto_1
    and-int/lit16 v5, v4, 0x80

    if-nez v5, :cond_1b

    if-eqz v3, :cond_8

    move-object v0, v11

    move-object/from16 v4, v35

    goto/16 :goto_c

    .line 77
    :cond_8
    const/16 v3, 0x1400

    and-int/2addr v4, v3

    if-ne v4, v3, :cond_9

    and-int/lit16 v5, v15, 0x8c

    const/16 v3, 0xc

    if-ne v5, v3, :cond_9

    and-int/lit16 v5, v13, 0x8c

    if-ne v5, v3, :cond_9

    and-int/lit16 v3, v14, 0x8c

    const/4 v5, 0x4

    if-ne v3, v5, :cond_9

    move/from16 v3, v21

    goto :goto_2

    :cond_9
    const/4 v3, 0x0

    .line 78
    :goto_2
    if-nez v3, :cond_b

    const/16 v5, 0x1400

    if-ne v4, v5, :cond_a

    and-int/lit16 v4, v15, 0x8c

    const/4 v5, 0x4

    if-ne v4, v5, :cond_a

    and-int/lit16 v4, v14, 0x8c

    if-eq v4, v5, :cond_b

    :cond_a
    move-object/from16 v0, v17

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 79
    :cond_b
    if-nez v3, :cond_c

    const/16 v4, 0x10c

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v4

    aget v0, v0, v8

    if-eq v4, v0, :cond_c

    iput-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 80
    :cond_c
    const/16 v0, 0x7b2

    invoke-static {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v0

    const/16 v4, 0x7b6

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v4

    .line 81
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 82
    const/4 v14, 0x0

    :goto_3
    const/16 v15, 0x8

    if-ge v14, v15, :cond_e

    mul-int/lit16 v15, v14, 0x124

    add-int/lit16 v15, v15, 0x7b0

    if-nez v14, :cond_d

    move-object/from16 v16, v11

    move/from16 v11, v21

    goto :goto_4

    :cond_d
    move-object/from16 v16, v11

    const/4 v11, 0x0

    :goto_4
    invoke-static {v5, v7, v15, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->actor(Ljava/util/List;[BIZ)V

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v11, v16

    goto :goto_3

    .line 83
    :cond_e
    move-object/from16 v16, v11

    if-eqz v3, :cond_13

    .line 84
    const/4 v11, 0x0

    :goto_5
    const/16 v14, 0xa

    if-ge v11, v14, :cond_12

    .line 85
    mul-int/lit16 v14, v11, 0x124

    add-int/lit16 v14, v14, 0x1120

    add-int/lit8 v15, v14, 0x3c

    aget-byte v15, v7, v15

    and-int/lit16 v15, v15, 0xff

    .line 86
    add-int/lit8 v16, v14, 0x3a

    aget-byte v16, v7, v16

    and-int/lit8 v16, v16, 0x3

    if-eqz v16, :cond_11

    move/from16 v50, v3

    const/16 v3, 0x80

    if-ge v15, v3, :cond_10

    add-int/lit16 v3, v14, 0xf6

    invoke-static {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v16

    if-nez v16, :cond_f

    move-object/from16 v33, v2

    move-object/from16 v51, v10

    move-object/from16 v52, v12

    const/16 v12, 0x8

    goto :goto_7

    .line 87
    :cond_f
    move-object/from16 v33, v2

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;

    move-object/from16 v51, v10

    add-int/lit16 v10, v14, 0xe8

    move-object/from16 v52, v12

    const/16 v12, 0x8

    invoke-static {v7, v10, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->decodeName([BII)Ljava/lang/String;

    move-result-object v41

    invoke-static {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v42

    add-int/lit16 v3, v14, 0xf4

    invoke-static {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v43

    add-int/lit16 v3, v14, 0xfa

    .line 88
    invoke-static {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v44

    add-int/lit16 v3, v14, 0xf8

    invoke-static {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v45

    add-int/lit16 v3, v14, 0xf2

    aget-byte v3, v7, v3

    and-int/lit16 v3, v3, 0xff

    add-int/lit16 v10, v14, 0x106

    .line 89
    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v47

    add-int/lit16 v10, v14, 0x108

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v48

    add-int/lit16 v10, v14, 0x10b

    aget-byte v10, v7, v10

    and-int/lit16 v10, v10, 0xff

    move-object/from16 v38, v2

    move/from16 v39, v15

    move/from16 v40, v11

    move/from16 v46, v3

    move/from16 v49, v10

    invoke-direct/range {v38 .. v49}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;-><init>(IILjava/lang/String;IIIIIIII)V

    .line 87
    invoke-interface {v13, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 90
    const/4 v2, 0x0

    invoke-static {v5, v7, v14, v2, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->actor(Ljava/util/List;[BIZI)V

    goto :goto_7

    .line 86
    :cond_10
    move-object/from16 v33, v2

    goto :goto_6

    :cond_11
    move-object/from16 v33, v2

    move/from16 v50, v3

    :goto_6
    move-object/from16 v51, v10

    move-object/from16 v52, v12

    const/16 v12, 0x8

    .line 84
    :goto_7
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v2, v33

    move/from16 v3, v50

    move-object/from16 v10, v51

    move-object/from16 v12, v52

    goto/16 :goto_5

    .line 92
    :cond_12
    move-object/from16 v33, v2

    move/from16 v50, v3

    move-object/from16 v51, v10

    move-object/from16 v52, v12

    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_16

    const/16 v2, 0x2c51

    aget-byte v2, v7, v2

    and-int/lit16 v2, v2, 0xff

    if-nez v2, :cond_16

    const-string v0, "Loading battle"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 95
    :cond_13
    move-object/from16 v33, v2

    move/from16 v50, v3

    move-object/from16 v51, v10

    move-object/from16 v52, v12

    const/4 v2, 0x0

    :goto_8
    const/16 v3, 0xa

    if-ge v2, v3, :cond_14

    mul-int/lit16 v10, v2, 0x90

    add-int/lit16 v10, v10, 0x210

    const/4 v11, 0x0

    invoke-static {v5, v7, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->actor(Ljava/util/List;[BIZ)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 96
    :cond_14
    const/4 v2, 0x0

    :goto_9
    const/16 v3, 0x12

    if-ge v2, v3, :cond_15

    mul-int/lit16 v3, v2, 0x80

    add-int/lit16 v3, v3, 0x1120

    const/4 v10, 0x0

    invoke-static {v5, v7, v3, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->actor(Ljava/util/List;[BIZ)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 97
    :cond_15
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1a

    const/4 v2, 0x0

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    iget-boolean v2, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->player:Z

    if-nez v2, :cond_16

    move-object/from16 v4, v35

    goto/16 :goto_b

    .line 99
    :cond_16
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    move-object/from16 v16, v2

    move/from16 v17, v6

    move/from16 v18, v8

    move/from16 v19, v9

    move/from16 v20, v0

    move/from16 v21, v4

    move-object/from16 v22, v7

    move-object/from16 v27, v52

    move-object/from16 v32, v51

    move-object/from16 v34, v5

    invoke-direct/range {v16 .. v34}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;-><init>(IIIII[B[B[B[B[B[B[B[B[B[B[B[BLjava/util/List;)V

    .line 100
    move/from16 v0, v50

    iput-boolean v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    iput-object v13, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->enemies:Ljava/util/List;

    const/high16 v3, 0x10000

    new-array v3, v3, [B

    iput-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->vram:[B

    .line 101
    move-object/from16 v5, v37

    const/16 v3, 0x32

    const-wide/32 v8, 0x3001674

    invoke-static {v5, v8, v9, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 102
    if-nez v3, :cond_17

    move-object/from16 v4, v35

    :try_start_2
    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 103
    :cond_17
    move-object/from16 v4, v35

    const/16 v5, 0xe2

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v5

    const/4 v6, 0x0

    aget-byte v8, v3, v6

    and-int/lit16 v6, v8, 0xff

    add-int/2addr v5, v6

    iput v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->cameraX:I

    const/16 v5, 0xe6

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v5

    const/16 v6, 0x30

    aget-byte v3, v3, v6

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v5, v3

    iput v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->cameraY:I

    .line 104
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->vram:[B

    move-object/from16 v5, v51

    const/16 v6, 0x4000

    const/4 v7, 0x0

    invoke-static {v5, v7, v3, v7, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->vram:[B

    move-object/from16 v5, v52

    const v8, 0x8000

    invoke-static {v5, v7, v3, v6, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 105
    if-nez v36, :cond_18

    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    :cond_18
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->vram:[B

    const v5, 0xc000

    move-object/from16 v6, v36

    const/16 v7, 0x4000

    const/4 v8, 0x0

    invoke-static {v6, v8, v3, v5, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 106
    if-eqz v0, :cond_19

    const-string v0, "Battle"

    goto :goto_a

    :cond_19
    const-string v0, "Live"

    :goto_a
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    return-object v2

    .line 97
    :cond_1a
    move-object/from16 v4, v35

    :goto_b
    move-object/from16 v0, v16

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 74
    :cond_1b
    move-object v0, v11

    move-object/from16 v4, v35

    :goto_c
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 71
    :cond_1c
    move-object/from16 v0, v17

    move-object/from16 v4, v35

    :goto_d
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 69
    :cond_1d
    :goto_e
    const/4 v2, 0x0

    return-object v2

    .line 107
    :catch_0
    move-exception v0

    move-object/from16 v4, v35

    goto :goto_12

    .line 60
    :cond_1e
    :goto_f
    const/4 v2, 0x0

    return-object v2

    .line 57
    :cond_1f
    :goto_10
    const/4 v2, 0x0

    return-object v2

    .line 55
    :cond_20
    move-object v4, v3

    :goto_11
    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    const/4 v2, 0x0

    return-object v2

    .line 107
    :catch_1
    move-exception v0

    goto :goto_12

    :catch_2
    move-exception v0

    move-object v4, v3

    :goto_12
    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2
.end method
