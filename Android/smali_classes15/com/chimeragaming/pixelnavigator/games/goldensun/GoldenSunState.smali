.class public final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;
.super Ljava/lang/Object;
.source "GoldenSunState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;,
        Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;,
        Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;,
        Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;
    }
.end annotation


# instance fields
.field private final client:Ljava/lang/Object;

.field private directions:[B

.field private eventAddress:J

.field private events:[B

.field private lastActors:J

.field private lastField:J

.field private lastGraphics:J

.field private final original:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation
.end field

.field private final pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private final read:Ljava/lang/reflect/Method;

.field private terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

.field private terrainAt:J


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->original:Ljava/util/Map;

    .line 24
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->client:Ljava/lang/Object;

    .line 25
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->pair:Ljava/lang/reflect/Constructor;

    .line 26
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->read:Ljava/lang/reflect/Method;

    .line 27
    return-void
.end method

.method private batch(Ljava/util/List;)Ljava/util/Map;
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

    .line 35
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->client:Ljava/lang/Object;

    const-wide/16 v2, 0xfa

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1
.end method

.method private static bytes(Ljava/util/Map;JI)[B
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JI)[B"
        }
    .end annotation

    .line 38
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 39
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    sub-long v1, p1, v1

    long-to-int v1, v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 40
    if-eqz v0, :cond_0

    if-ltz v1, :cond_0

    array-length v2, v0

    sub-int/2addr v2, p3

    if-gt v1, v2, :cond_0

    add-int/2addr p3, v1

    invoke-static {v0, v1, p3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    return-object p0

    .line 41
    :cond_0
    goto :goto_0

    .line 42
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static directionOffset([BII)I
    .locals 5

    .line 159
    const v0, 0x8000

    const/16 v1, 0xa

    const/16 v2, 0xc

    const/4 v3, 0x0

    const/16 v4, 0xd

    sparse-switch p1, :sswitch_data_0

    .line 169
    return v3

    .line 168
    :sswitch_0
    add-int/2addr p2, v0

    const/16 v3, 0x48

    move v1, v4

    goto :goto_0

    .line 167
    :sswitch_1
    const/16 v3, 0x10

    move v1, v4

    goto :goto_0

    .line 166
    :sswitch_2
    add-int/2addr p2, v0

    const/16 v3, 0x40

    move v1, v4

    goto :goto_0

    .line 165
    :sswitch_3
    const/16 v3, 0x90

    goto :goto_0

    .line 164
    :sswitch_4
    const/16 v3, 0x30

    move v1, v2

    goto :goto_0

    .line 163
    :sswitch_5
    const/16 v3, 0x50

    goto :goto_0

    .line 162
    :sswitch_6
    const/16 v3, 0x20

    move v1, v2

    goto :goto_0

    .line 161
    :sswitch_7
    const/16 v3, 0x18

    move v1, v4

    goto :goto_0

    .line 160
    :sswitch_8
    move v1, v4

    .line 171
    :goto_0
    const p1, 0xffff

    and-int/2addr p1, p2

    shr-int/2addr p1, v1

    add-int/2addr v3, p1

    aget-byte p0, p0, v3

    and-int/lit16 p0, p0, 0xff

    return p0

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_8
        0x2 -> :sswitch_7
        0x3 -> :sswitch_6
        0x4 -> :sswitch_5
        0x5 -> :sswitch_4
        0x6 -> :sswitch_3
        0x8 -> :sswitch_2
        0x14 -> :sswitch_7
        0x16 -> :sswitch_1
        0x58 -> :sswitch_0
    .end sparse-switch
.end method

.method public static half([BI)I
    .locals 1

    .line 156
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method static horizontalFlip([B[B)Z
    .locals 4

    .line 181
    const/4 v0, 0x4

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v0

    const/4 v1, 0x6

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result p0

    .line 182
    and-int/lit16 v0, v0, 0x100

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_1

    and-int/lit16 p0, p0, 0x1000

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    return v2

    .line 183
    :cond_1
    shr-int/lit8 p0, p0, 0x9

    and-int/lit8 p0, p0, 0x1f

    .line 184
    mul-int/lit8 p0, p0, 0x20

    add-int/2addr p0, v1

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result p0

    int-to-short p0, p0

    if-gez p0, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_1
    return v2
.end method

.method public static integer([BI)I
    .locals 1

    .line 186
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method private static join(Ljava/util/Map;JI)[B
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JI)[B"
        }
    .end annotation

    .line 45
    new-array v0, p3, [B

    .line 46
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p3, :cond_1

    .line 47
    int-to-long v3, v2

    add-long/2addr v3, p1

    sub-int v5, p3, v2

    const/16 v6, 0x4000

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {p0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v3

    .line 48
    if-nez v3, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 49
    :cond_0
    array-length v4, v3

    invoke-static {v3, v1, v0, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 46
    add-int/lit16 v2, v2, 0x4000

    goto :goto_0

    .line 51
    :cond_1
    return-object v0
.end method

.method private static onScreen([B)Z
    .locals 5

    .line 174
    const/4 v0, 0x6

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v0

    and-int/lit16 v0, v0, 0x1ff

    const/4 v1, 0x4

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    .line 175
    const/16 v2, 0x100

    if-lt v0, v2, :cond_0

    add-int/lit16 v0, v0, -0x200

    .line 176
    :cond_0
    const/16 v2, 0xa0

    if-lt v1, v2, :cond_1

    add-int/lit16 v1, v1, -0x100

    .line 177
    :cond_1
    const/16 v3, 0x20

    aget-byte v4, p0, v3

    and-int/lit16 v4, v4, 0xff

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v0

    if-ltz v4, :cond_2

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v0, v3

    const/16 v3, 0xf0

    if-ge v0, v3, :cond_2

    const/16 v0, 0x21

    aget-byte v3, p0, v0

    and-int/lit16 v3, v3, 0xff

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v1

    if-ltz v3, :cond_2

    aget-byte p0, p0, v0

    and-int/lit16 p0, p0, 0xff

    div-int/lit8 p0, p0, 0x2

    add-int/2addr v1, p0

    if-ge v1, v2, :cond_2

    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static ram(JI)Z
    .locals 4

    .line 154
    const-wide/16 v0, 0x3

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    const-wide/32 v0, 0x2000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    int-to-long v0, p2

    add-long/2addr v0, p0

    const-wide/32 v2, 0x2040000

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    :cond_0
    const-wide/32 v0, 0x3002000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_2

    int-to-long v0, p2

    add-long/2addr p0, v0

    const-wide/32 v0, 0x3007800

    cmp-long p0, p0, v0

    if-gtz p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private range(Ljava/util/List;JI)V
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

    .line 32
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_0

    int-to-long v1, v0

    add-long/2addr v1, p2

    sub-int v3, p4, v0

    const/16 v4, 0x4000

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-direct {p0, p1, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    add-int/lit16 v0, v0, 0x4000

    goto :goto_0

    .line 33
    :cond_0
    return-void
.end method

.method private request(Ljava/util/List;JI)V
    .locals 1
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

    .line 29
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->pair:Ljava/lang/reflect/Constructor;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 30
    return-void
.end method

.method private static rom(JI)Z
    .locals 2

    .line 155
    const-wide/32 v0, 0x8000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    int-to-long v0, p2

    add-long/2addr p0, v0

    const-wide/32 v0, 0x8800000

    cmp-long p0, p0, v0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static unsigned([BI)J
    .locals 2

    .line 187
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result p0

    int-to-long p0, p0

    const-wide v0, 0xffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method public read()Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;
    .locals 70

    .line 55
    move-object/from16 v1, p0

    const/4 v2, 0x0

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 56
    const-wide/32 v3, 0x80000a0

    const/16 v5, 0x1e

    invoke-direct {v1, v0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    const-wide/32 v3, 0x2000400

    const/4 v6, 0x4

    invoke-direct {v1, v0, v3, v4, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    const-wide/32 v7, 0x3001e50

    const/16 v9, 0x80

    invoke-direct {v1, v0, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    const/16 v10, 0x200

    const-wide/32 v11, 0x2000040

    invoke-direct {v1, v0, v11, v12, v10}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    .line 57
    const-wide/32 v13, 0x5000000

    const/16 v10, 0x400

    invoke-direct {v1, v0, v13, v14, v10}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    const-wide/32 v13, 0x4000000

    const/16 v15, 0x60

    invoke-direct {v1, v0, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    const-wide/32 v13, 0x6010000

    invoke-direct {v1, v0, v13, v14, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    const-wide/32 v13, 0x7000000

    invoke-direct {v1, v0, v13, v14, v10}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    .line 58
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->directions:[B

    if-nez v13, :cond_0

    const-wide/32 v13, 0x801307c

    const/16 v15, 0xd0

    invoke-direct {v1, v0, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    .line 59
    :cond_0
    iget-wide v13, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->lastField:J

    const/16 v15, 0x1d0

    invoke-static {v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->ram(JI)Z

    move-result v13

    if-eqz v13, :cond_1

    iget-wide v13, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->lastField:J

    invoke-direct {v1, v0, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    .line 60
    :cond_1
    iget-wide v13, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->lastGraphics:J

    const/16 v11, 0x194

    invoke-static {v13, v14, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->ram(JI)Z

    move-result v12

    if-eqz v12, :cond_2

    iget-wide v12, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->lastGraphics:J

    invoke-direct {v1, v0, v12, v13, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    .line 61
    :cond_2
    iget-wide v12, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->lastActors:J

    const/16 v14, 0x1c00

    invoke-static {v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->ram(JI)Z

    move-result v12

    if-eqz v12, :cond_3

    iget-wide v12, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->lastActors:J

    invoke-direct {v1, v0, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    .line 62
    :cond_3
    const-wide/32 v12, 0x3002000

    const/16 v14, 0x5800

    invoke-direct {v1, v0, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->range(Ljava/util/List;JI)V

    .line 63
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v12

    .line 64
    const-wide/32 v13, 0x80000a0

    invoke-static {v12, v13, v14, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v13

    invoke-static {v12, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v14

    .line 65
    invoke-static {v12, v3, v4, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v7

    const-wide/32 v3, 0x5000000

    invoke-static {v12, v3, v4, v10}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v3

    const-wide/32 v5, 0x4000000

    const/16 v4, 0x60

    invoke-static {v12, v5, v6, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v4

    const-wide/32 v5, 0x7000000

    invoke-static {v12, v5, v6, v10}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v5

    .line 66
    if-eqz v13, :cond_41

    if-eqz v14, :cond_41

    if-eqz v7, :cond_41

    if-eqz v3, :cond_41

    if-eqz v4, :cond_41

    if-eqz v5, :cond_41

    new-instance v6, Ljava/lang/String;

    sget-object v8, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v9, 0x10

    const/4 v10, 0x0

    invoke-direct {v6, v13, v10, v9, v8}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v8, "Golden_Sun_AAGSE"

    .line 67
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_41

    const/16 v6, 0x12

    aget-byte v6, v13, v6

    const/16 v8, 0xff

    and-int/2addr v6, v8

    const/16 v8, 0x96

    if-ne v6, v8, :cond_41

    const/16 v6, 0x1c

    aget-byte v6, v13, v6

    if-eqz v6, :cond_4

    goto/16 :goto_1d

    .line 69
    :cond_4
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->directions:[B

    if-nez v6, :cond_5

    const-wide/32 v9, 0x801307c

    const/16 v8, 0xd0

    invoke-static {v12, v9, v10, v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v8

    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->directions:[B

    .line 70
    :cond_5
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->directions:[B

    if-nez v8, :cond_6

    return-object v2

    .line 71
    :cond_6
    const-wide/32 v8, 0x2000060

    const/4 v10, 0x1

    invoke-static {v12, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v8

    if-eqz v8, :cond_40

    const/4 v9, 0x0

    aget-byte v8, v8, v9

    const/16 v13, 0x8

    and-int/2addr v8, v13

    if-eqz v8, :cond_7

    goto/16 :goto_1c

    .line 72
    :cond_7
    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v8

    move v9, v13

    .line 73
    const/16 v6, 0x6c

    move-object/from16 v29, v3

    invoke-static {v14, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->unsigned([BI)J

    move-result-wide v2

    const/16 v6, 0x20

    invoke-static {v14, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->unsigned([BI)J

    move-result-wide v9

    const/16 v6, 0x14

    invoke-static {v14, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->unsigned([BI)J

    move-result-wide v13

    .line 74
    const/4 v6, 0x3

    if-lt v8, v6, :cond_3f

    const/16 v6, 0xcd

    if-ge v8, v6, :cond_3f

    invoke-static {v2, v3, v15}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->ram(JI)Z

    move-result v6

    if-eqz v6, :cond_3f

    invoke-static {v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->ram(JI)Z

    move-result v6

    if-eqz v6, :cond_3f

    const/16 v6, 0x1c00

    invoke-static {v13, v14, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->ram(JI)Z

    move-result v28

    if-nez v28, :cond_8

    goto/16 :goto_1b

    .line 75
    :cond_8
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 76
    move-object/from16 v30, v12

    iget-wide v11, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->lastField:J

    cmp-long v11, v2, v11

    if-eqz v11, :cond_9

    invoke-direct {v1, v0, v2, v3, v15}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    .line 77
    :cond_9
    iget-wide v11, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->lastGraphics:J

    cmp-long v11, v9, v11

    if-eqz v11, :cond_a

    const/16 v6, 0x194

    invoke-direct {v1, v0, v9, v10, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    .line 78
    :cond_a
    iget-wide v11, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->lastActors:J

    cmp-long v11, v13, v11

    if-eqz v11, :cond_b

    const/16 v11, 0x1c00

    invoke-direct {v1, v0, v13, v14, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    .line 79
    :cond_b
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    if-eqz v11, :cond_d

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->map:I

    if-ne v11, v8, :cond_d

    iget-wide v11, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->lastField:J

    cmp-long v11, v11, v2

    if-nez v11, :cond_d

    iget-wide v11, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->lastGraphics:J

    cmp-long v11, v11, v9

    if-nez v11, :cond_d

    .line 80
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v11

    move-object/from16 v28, v7

    iget-wide v6, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->terrainAt:J

    sub-long/2addr v11, v6

    const-wide/32 v6, 0x8f0d180

    cmp-long v6, v11, v6

    if-ltz v6, :cond_c

    goto :goto_0

    :cond_c
    const/4 v6, 0x0

    goto :goto_1

    .line 79
    :cond_d
    move-object/from16 v28, v7

    .line 80
    :goto_0
    const/4 v6, 0x1

    .line 81
    :goto_1
    const/high16 v11, 0x10000

    if-eqz v6, :cond_e

    move v12, v8

    const-wide/32 v7, 0x2010000

    invoke-direct {v1, v0, v7, v8, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->range(Ljava/util/List;JI)V

    const-wide/32 v7, 0x2020000

    const v15, 0x8000

    invoke-direct {v1, v0, v7, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->range(Ljava/util/List;JI)V

    const-wide/32 v7, 0x6000000

    invoke-direct {v1, v0, v7, v8, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->range(Ljava/util/List;JI)V

    goto :goto_2

    :cond_e
    move v12, v8

    .line 82
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_f

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v7

    move-object/from16 v15, v30

    invoke-interface {v15, v7}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto :goto_3

    :cond_f
    move-object/from16 v15, v30

    .line 83
    :goto_3
    const/16 v7, 0x1d0

    invoke-static {v15, v2, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v7

    const/16 v8, 0x194

    invoke-static {v15, v9, v10, v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v8

    const/16 v11, 0x1c00

    invoke-static {v15, v13, v14, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v36

    .line 84
    if-eqz v7, :cond_3e

    if-eqz v8, :cond_3e

    if-eqz v36, :cond_3e

    const/16 v11, 0x14

    invoke-static {v7, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->unsigned([BI)J

    move-result-wide v33

    cmp-long v16, v33, v13

    if-ltz v16, :cond_3e

    invoke-static {v7, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->unsigned([BI)J

    move-result-wide v33

    const-wide/16 v37, 0x1c00

    add-long v37, v13, v37

    cmp-long v11, v33, v37

    if-ltz v11, :cond_10

    goto/16 :goto_1a

    .line 85
    :cond_10
    const/16 v11, 0xec

    invoke-static {v8, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v11

    move/from16 v16, v12

    const/16 v12, 0x10

    shr-int/2addr v11, v12

    const/16 v12, 0xf0

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v12

    move-object/from16 v37, v4

    const/16 v4, 0x10

    shr-int/2addr v12, v4

    .line 86
    const/16 v4, 0xf4

    invoke-static {v8, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v4

    move-wide/from16 v34, v13

    const/16 v13, 0x10

    shr-int/2addr v4, v13

    sub-int/2addr v4, v11

    const/16 v14, 0xf8

    invoke-static {v8, v14}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v14

    shr-int/2addr v14, v13

    sub-int/2addr v14, v12

    .line 87
    if-lt v4, v13, :cond_3d

    if-lt v14, v13, :cond_3d

    const/16 v13, 0x20

    const/16 v13, 0x800

    if-gt v4, v13, :cond_3d

    const/16 v13, 0x800

    if-le v14, v13, :cond_11

    goto/16 :goto_19

    .line 88
    :cond_11
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 89
    move-object/from16 v31, v8

    move/from16 v22, v11

    move/from16 v33, v12

    const/16 v8, 0x10

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->unsigned([BI)J

    move-result-wide v11

    .line 90
    if-nez v6, :cond_12

    move-wide/from16 v39, v9

    iget-wide v8, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->eventAddress:J

    cmp-long v8, v8, v11

    if-eqz v8, :cond_14

    goto :goto_4

    :cond_12
    move-wide/from16 v39, v9

    :goto_4
    const/16 v8, 0x1800

    invoke-static {v11, v12, v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->ram(JI)Z

    move-result v9

    if-nez v9, :cond_13

    invoke-static {v11, v12, v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->rom(JI)Z

    move-result v9

    if-eqz v9, :cond_14

    :cond_13
    const/16 v8, 0x1800

    invoke-direct {v1, v0, v11, v12, v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    .line 91
    :cond_14
    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_5
    const/16 v10, 0x41

    if-ge v9, v10, :cond_2b

    .line 92
    mul-int/lit8 v10, v9, 0x4

    const/16 v27, 0x14

    add-int/lit8 v10, v10, 0x14

    move-wide/from16 v41, v11

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->unsigned([BI)J

    move-result-wide v10

    .line 93
    const/16 v12, 0x70

    invoke-static {v15, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v10

    .line 94
    if-eqz v10, :cond_29

    const/16 v11, 0x54

    aget-byte v11, v10, v11

    and-int/lit8 v11, v11, 0xf

    const/4 v12, 0x1

    if-ne v11, v12, :cond_28

    const/4 v11, 0x0

    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->unsigned([BI)J

    move-result-wide v43

    const-wide/16 v45, 0x0

    cmp-long v12, v43, v45

    if-nez v12, :cond_15

    move-wide/from16 v68, v2

    move/from16 v65, v4

    move-object/from16 v67, v7

    move-object v3, v13

    move/from16 v64, v14

    move/from16 v66, v16

    const/16 v7, 0x1e

    const/4 v14, 0x1

    move/from16 v16, v6

    goto/16 :goto_f

    .line 95
    :cond_15
    const/16 v12, 0x8

    invoke-static {v10, v12}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v11

    int-to-float v11, v11

    const/high16 v12, 0x47800000    # 65536.0f

    div-float v44, v11, v12

    const/16 v11, 0x10

    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v38

    const/16 v11, 0xc

    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v11

    sub-int v11, v38, v11

    int-to-float v11, v11

    div-float v45, v11, v12

    .line 96
    const/4 v11, 0x0

    cmpl-float v11, v44, v11

    if-nez v11, :cond_16

    const/16 v11, 0x10

    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v38

    if-nez v38, :cond_16

    move-wide/from16 v68, v2

    move/from16 v65, v4

    move-object/from16 v67, v7

    move-object v3, v13

    move/from16 v64, v14

    move/from16 v66, v16

    const/16 v7, 0x1e

    const/4 v14, 0x1

    move/from16 v16, v6

    goto/16 :goto_f

    .line 97
    :cond_16
    const/16 v11, 0x50

    move-object/from16 v63, v13

    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->unsigned([BI)J

    move-result-wide v12

    const/16 v11, 0x38

    invoke-static {v15, v12, v13, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v11

    .line 98
    if-eqz v11, :cond_27

    const/16 v12, 0x20

    aget-byte v13, v11, v12

    if-eqz v13, :cond_27

    const/16 v12, 0x21

    aget-byte v12, v11, v12

    if-eqz v12, :cond_27

    const/16 v12, 0x27

    aget-byte v12, v11, v12

    const/16 v13, 0xff

    and-int/2addr v12, v13

    const/4 v13, 0x4

    if-le v12, v13, :cond_17

    move/from16 v12, v16

    const/16 v13, 0xff

    move-wide/from16 v68, v2

    move/from16 v65, v4

    move/from16 v16, v6

    move-object/from16 v67, v7

    move/from16 v66, v12

    move/from16 v64, v14

    move-object/from16 v3, v63

    const/16 v7, 0x1e

    const/4 v14, 0x1

    goto/16 :goto_f

    .line 99
    :cond_17
    move/from16 v12, v16

    const/16 v13, 0xff

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 100
    nop

    .line 101
    move/from16 v64, v14

    const/4 v14, 0x0

    const/16 v18, 0x1

    const/16 v46, 0x0

    :goto_6
    const/16 v47, 0x27

    move/from16 v65, v4

    aget-byte v4, v11, v47

    move/from16 v66, v12

    const/16 v12, 0xff

    and-int/2addr v4, v12

    if-ge v14, v4, :cond_1f

    .line 102
    mul-int/lit8 v4, v14, 0x4

    add-int/lit8 v4, v4, 0x28

    move v12, v6

    move-object/from16 v67, v7

    invoke-static {v11, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->unsigned([BI)J

    move-result-wide v6

    const/16 v4, 0x18

    invoke-static {v15, v6, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v4

    .line 103
    if-eqz v4, :cond_1e

    const/4 v6, 0x4

    aget-byte v7, v4, v6

    if-eqz v7, :cond_1e

    const/4 v7, 0x6

    aget-byte v7, v4, v7

    const/16 v6, 0xff

    and-int/2addr v7, v6

    const/4 v6, 0x3

    if-le v7, v6, :cond_18

    move-wide/from16 v68, v2

    move/from16 v16, v12

    goto/16 :goto_8

    .line 104
    :cond_18
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->directions:[B

    move/from16 v16, v12

    const/4 v7, 0x4

    aget-byte v12, v4, v7

    const/16 v7, 0xff

    and-int/2addr v12, v7

    const/4 v7, 0x6

    invoke-static {v10, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v7

    invoke-static {v6, v12, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->directionOffset([BII)I

    move-result v6

    .line 105
    const/16 v7, 0x16

    aget-byte v7, v4, v7

    const/16 v12, 0xff

    and-int/2addr v7, v12

    .line 106
    if-ne v7, v12, :cond_19

    const/16 v7, 0x17

    aget-byte v7, v4, v7

    and-int/2addr v7, v12

    and-int/lit8 v12, v6, 0x7

    add-int/2addr v7, v12

    const/16 v18, 0x0

    .line 107
    :cond_19
    if-nez v14, :cond_1b

    and-int/lit16 v6, v6, 0x80

    if-eqz v6, :cond_1a

    const/4 v6, 0x1

    goto :goto_7

    :cond_1a
    const/4 v6, 0x0

    :goto_7
    move/from16 v46, v6

    .line 108
    :cond_1b
    const/16 v6, 0x8

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->unsigned([BI)J

    move-result-wide v48

    int-to-long v6, v7

    const-wide/16 v50, 0x4

    mul-long v6, v6, v50

    add-long v6, v48, v6

    .line 109
    const/4 v12, 0x4

    invoke-static {v6, v7, v12}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->rom(JI)Z

    move-result v47

    if-nez v47, :cond_1c

    move-wide/from16 v68, v2

    goto :goto_8

    .line 110
    :cond_1c
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->original:Ljava/util/Map;

    move-wide/from16 v68, v2

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v12, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 111
    if-nez v2, :cond_1d

    const/4 v2, 0x4

    invoke-direct {v1, v0, v6, v7, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    .line 112
    :cond_1d
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;

    const/4 v12, 0x5

    aget-byte v12, v4, v12

    const/16 v2, 0xff

    and-int/2addr v12, v2

    const/16 v21, 0x6

    aget-byte v4, v4, v21

    and-int/2addr v4, v2

    invoke-direct {v3, v6, v7, v12, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;-><init>(JII)V

    invoke-interface {v13, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 103
    :cond_1e
    move-wide/from16 v68, v2

    move/from16 v16, v12

    .line 101
    :goto_8
    add-int/lit8 v14, v14, 0x1

    move/from16 v6, v16

    move/from16 v4, v65

    move/from16 v12, v66

    move-object/from16 v7, v67

    move-wide/from16 v2, v68

    goto/16 :goto_6

    .line 114
    :cond_1f
    move-wide/from16 v68, v2

    move/from16 v16, v6

    move-object/from16 v67, v7

    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_20

    move-object/from16 v3, v63

    const/16 v7, 0x1e

    const/4 v14, 0x1

    goto/16 :goto_f

    .line 115
    :cond_20
    if-eqz v18, :cond_21

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->onScreen([B)Z

    move-result v2

    if-eqz v2, :cond_21

    const/16 v62, 0x1

    goto :goto_9

    :cond_21
    const/16 v62, 0x0

    .line 116
    :goto_9
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    const/16 v3, 0x20

    aget-byte v4, v11, v3

    const/16 v3, 0xff

    and-int/2addr v4, v3

    const/16 v6, 0x21

    aget-byte v6, v11, v6

    and-int/2addr v6, v3

    const/16 v7, 0x22

    aget-byte v48, v11, v7

    const/16 v7, 0x23

    aget-byte v49, v11, v7

    .line 117
    const/16 v7, 0x18

    invoke-static {v10, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v7

    int-to-float v7, v7

    const/high16 v12, 0x47800000    # 65536.0f

    div-float v50, v7, v12

    const/16 v7, 0x1c

    invoke-static {v10, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v7

    int-to-float v7, v7

    div-float v51, v7, v12

    const/16 v7, 0x1e

    invoke-static {v11, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v52

    .line 118
    if-eqz v62, :cond_22

    invoke-static {v11, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->horizontalFlip([B[B)Z

    move-result v12

    move/from16 v53, v12

    goto :goto_a

    :cond_22
    move/from16 v53, v46

    :goto_a
    const/16 v12, 0x8

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v14

    shr-int/lit8 v12, v14, 0xa

    and-int/lit8 v54, v12, 0x3

    if-nez v9, :cond_23

    const/16 v55, 0x1

    goto :goto_b

    :cond_23
    const/16 v55, 0x0

    :goto_b
    const/16 v12, 0x26

    aget-byte v12, v11, v12

    const/4 v14, 0x1

    and-int/2addr v12, v14

    if-eqz v12, :cond_24

    move/from16 v57, v14

    goto :goto_c

    :cond_24
    const/16 v57, 0x0

    .line 119
    :goto_c
    const/16 v12, 0x10

    invoke-static {v10, v12}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v17

    const/16 v3, 0x14

    invoke-static {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v10

    sub-int v3, v17, v10

    int-to-float v3, v3

    const/high16 v10, 0x47800000    # 65536.0f

    div-float v58, v3, v10

    const/4 v3, 0x4

    invoke-static {v11, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v10

    and-int/lit16 v10, v10, 0xc00

    const/16 v3, 0x400

    if-ne v10, v3, :cond_25

    move/from16 v59, v14

    goto :goto_d

    :cond_25
    const/16 v59, 0x0

    .line 120
    :goto_d
    const/16 v10, 0x8

    invoke-static {v11, v10}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v3

    and-int/lit16 v3, v3, 0x3ff

    const/4 v10, 0x4

    invoke-static {v11, v10}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v11

    and-int/lit16 v11, v11, 0x2000

    if-eqz v11, :cond_26

    move/from16 v61, v14

    goto :goto_e

    :cond_26
    const/16 v61, 0x0

    :goto_e
    move-object/from16 v43, v2

    move/from16 v46, v4

    move/from16 v47, v6

    move-object/from16 v56, v13

    move/from16 v60, v3

    invoke-direct/range {v43 .. v62}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;-><init>(FFIIIIFFIZIZLjava/util/List;ZFZIZZ)V

    .line 121
    move-object/from16 v3, v63

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v9, :cond_2a

    move-object v8, v2

    goto :goto_f

    .line 98
    :cond_27
    move-wide/from16 v68, v2

    move/from16 v65, v4

    move-object/from16 v67, v7

    move/from16 v64, v14

    move/from16 v66, v16

    move-object/from16 v3, v63

    const/16 v7, 0x1e

    const/4 v14, 0x1

    move/from16 v16, v6

    goto :goto_f

    .line 94
    :cond_28
    move-wide/from16 v68, v2

    move/from16 v65, v4

    move-object/from16 v67, v7

    move-object v3, v13

    move/from16 v64, v14

    move/from16 v66, v16

    const/16 v7, 0x1e

    move/from16 v16, v6

    move v14, v12

    goto :goto_f

    :cond_29
    move-wide/from16 v68, v2

    move/from16 v65, v4

    move-object/from16 v67, v7

    move-object v3, v13

    move/from16 v64, v14

    move/from16 v66, v16

    const/16 v7, 0x1e

    const/4 v14, 0x1

    move/from16 v16, v6

    .line 91
    :cond_2a
    :goto_f
    add-int/lit8 v9, v9, 0x1

    move-object v13, v3

    move/from16 v6, v16

    move-wide/from16 v11, v41

    move/from16 v14, v64

    move/from16 v4, v65

    move/from16 v16, v66

    move-object/from16 v7, v67

    move-wide/from16 v2, v68

    goto/16 :goto_5

    .line 123
    :cond_2b
    move-wide/from16 v68, v2

    move/from16 v65, v4

    move-object/from16 v67, v7

    move-wide/from16 v41, v11

    move-object v3, v13

    move/from16 v64, v14

    move/from16 v66, v16

    move/from16 v16, v6

    if-nez v8, :cond_2c

    const/4 v2, 0x0

    return-object v2

    .line 124
    :cond_2c
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2e

    .line 125
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v2

    .line 126
    invoke-interface {v15, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 127
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2d
    :goto_10
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_2d

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    array-length v6, v6

    const/4 v7, 0x4

    if-ne v6, v7, :cond_2d

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->original:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    invoke-interface {v7, v9, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    .line 129
    :cond_2e
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_31

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->layers:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_12
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_30

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;

    .line 130
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->original:Ljava/util/Map;

    iget-wide v10, v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;->entry:J

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    if-nez v9, :cond_2f

    const/4 v2, 0x0

    return-object v2

    :cond_2f
    const/4 v10, 0x0

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->unsigned([BI)J

    move-result-wide v13

    iput-wide v13, v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;->frame:J

    .line 131
    goto :goto_12

    .line 129
    :cond_30
    const/4 v10, 0x0

    goto :goto_11

    .line 134
    :cond_31
    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v2, 0x4

    const-wide/32 v6, 0x2000400

    invoke-direct {v1, v0, v6, v7, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    const/16 v4, 0x80

    const-wide/32 v6, 0x3001e50

    invoke-direct {v1, v0, v6, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    const-wide/16 v6, 0x10

    add-long v6, v68, v6

    const/16 v4, 0x8

    invoke-direct {v1, v0, v6, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    const/16 v4, 0x200

    const-wide/32 v9, 0x2000040

    invoke-direct {v1, v0, v9, v10, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->request(Ljava/util/List;JI)V

    .line 135
    const-wide/32 v9, 0x6010000

    const v4, 0x8000

    invoke-direct {v1, v0, v9, v10, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->range(Ljava/util/List;JI)V

    .line 136
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    .line 137
    const/16 v4, 0x80

    const-wide/32 v9, 0x3001e50

    invoke-static {v0, v9, v10, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v4

    .line 138
    if-eqz v4, :cond_3c

    const/16 v9, 0x6c

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->unsigned([BI)J

    move-result-wide v9

    cmp-long v9, v9, v68

    if-nez v9, :cond_3c

    const/16 v9, 0x20

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->unsigned([BI)J

    move-result-wide v10

    cmp-long v9, v10, v39

    if-nez v9, :cond_3c

    const/16 v9, 0x14

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->unsigned([BI)J

    move-result-wide v9

    cmp-long v4, v9, v34

    if-nez v4, :cond_3c

    const/4 v2, 0x4

    const-wide/32 v9, 0x2000400

    invoke-static {v0, v9, v10, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v2

    move-object/from16 v4, v28

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 139
    const/16 v2, 0x18

    move-object/from16 v4, v67

    const/16 v9, 0x10

    invoke-static {v4, v9, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    const/16 v9, 0x8

    invoke-static {v0, v6, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v6

    invoke-static {v2, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-nez v2, :cond_32

    goto/16 :goto_18

    .line 140
    :cond_32
    const/16 v2, 0x200

    const-wide/32 v6, 0x2000040

    invoke-static {v0, v6, v7, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v2

    if-eqz v2, :cond_3b

    const/16 v6, 0x20

    aget-byte v6, v2, v6

    const/16 v7, 0x8

    and-int/2addr v6, v7

    if-eqz v6, :cond_33

    goto/16 :goto_17

    .line 141
    :cond_33
    if-eqz v16, :cond_38

    .line 142
    const-wide/32 v6, 0x2010000

    const/high16 v9, 0x10000

    invoke-static {v15, v6, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->join(Ljava/util/Map;JI)[B

    move-result-object v23

    const-wide/32 v6, 0x2020000

    const v10, 0x8000

    invoke-static {v15, v6, v7, v10}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->join(Ljava/util/Map;JI)[B

    move-result-object v24

    const-wide/32 v6, 0x6000000

    invoke-static {v15, v6, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->join(Ljava/util/Map;JI)[B

    move-result-object v25

    .line 143
    if-eqz v23, :cond_37

    if-eqz v24, :cond_37

    if-nez v25, :cond_34

    goto :goto_13

    .line 144
    :cond_34
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    move-object/from16 v17, v6

    move/from16 v18, v66

    move/from16 v19, v22

    move/from16 v20, v33

    move/from16 v21, v65

    move/from16 v22, v64

    move-object/from16 v26, v29

    move-object/from16 v27, v31

    move-object/from16 v28, v37

    invoke-direct/range {v17 .. v28}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;-><init>(IIIII[B[B[B[B[B[B)V

    .line 145
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    if-eqz v7, :cond_35

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    invoke-virtual {v7, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->same(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;)Z

    move-result v7

    if-nez v7, :cond_36

    :cond_35
    iput-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    .line 146
    :cond_36
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    iput-wide v6, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->terrainAt:J

    goto :goto_14

    .line 143
    :cond_37
    :goto_13
    const/4 v2, 0x0

    return-object v2

    .line 148
    :cond_38
    :goto_14
    move-wide/from16 v6, v68

    iput-wide v6, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->lastField:J

    move-wide/from16 v6, v39

    iput-wide v6, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->lastGraphics:J

    move-wide/from16 v6, v34

    iput-wide v6, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->lastActors:J

    .line 149
    move-wide/from16 v9, v41

    const/16 v11, 0x1800

    invoke-static {v15, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v11

    .line 150
    if-eqz v11, :cond_39

    iput-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->events:[B

    :goto_15
    iput-wide v9, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->eventAddress:J

    goto :goto_16

    :cond_39
    iget-wide v11, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->eventAddress:J

    cmp-long v11, v11, v9

    if-eqz v11, :cond_3a

    const/4 v11, 0x0

    iput-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->events:[B

    goto :goto_15

    .line 151
    :cond_3a
    :goto_16
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    const-wide/32 v11, 0x6010000

    const v13, 0x8000

    invoke-static {v0, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->join(Ljava/util/Map;JI)[B

    move-result-object v23

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->events:[B

    move-object/from16 v30, v0

    move-object/from16 v31, v11

    move-object/from16 v32, v2

    move-object/from16 v33, v4

    move-wide/from16 v34, v6

    invoke-static/range {v30 .. v36}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems;->read(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;[B[B[BJ[B)Ljava/util/List;

    move-result-object v26

    move-object/from16 v17, v9

    move/from16 v18, v66

    move-object/from16 v19, v8

    move-object/from16 v20, v3

    move-object/from16 v21, v29

    move-object/from16 v22, v10

    move-object/from16 v24, v5

    move-object/from16 v25, v37

    invoke-direct/range {v17 .. v26}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;-><init>(ILcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;Ljava/util/List;[BLcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;[B[B[BLjava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v9

    .line 140
    :cond_3b
    :goto_17
    const/4 v2, 0x0

    return-object v2

    .line 139
    :cond_3c
    :goto_18
    const/4 v2, 0x0

    return-object v2

    .line 87
    :cond_3d
    :goto_19
    const/4 v2, 0x0

    return-object v2

    .line 84
    :cond_3e
    :goto_1a
    const/4 v2, 0x0

    return-object v2

    .line 74
    :cond_3f
    :goto_1b
    const/4 v2, 0x0

    return-object v2

    .line 71
    :cond_40
    :goto_1c
    const/4 v2, 0x0

    return-object v2

    .line 68
    :cond_41
    :goto_1d
    const/4 v2, 0x0

    return-object v2

    .line 152
    :catch_0
    move-exception v0

    const/4 v2, 0x0

    return-object v2
.end method
