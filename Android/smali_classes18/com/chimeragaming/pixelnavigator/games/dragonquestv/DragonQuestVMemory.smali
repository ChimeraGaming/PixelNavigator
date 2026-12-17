.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;
.super Ljava/lang/Object;
.source "DragonQuestVMemory.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;
.implements Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$FieldListener;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Prefetched;
    }
.end annotation


# instance fields
.field private checkedAt:J

.field private final host:Ljava/net/InetAddress;

.field private final port:I

.field private scene:I

.field private socket:Ljava/net/DatagramSocket;

.field private verified:Z


# direct methods
.method public constructor <init>()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    const-string v0, "127.0.0.1"

    const v1, 0xd83b

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    invoke-static {p1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->host:Ljava/net/InetAddress;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->port:I

    .line 24
    return-void
.end method

.method static synthetic access$000(II)Ljava/lang/String;
    .locals 0

    .line 13
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->key(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private connect()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->socket:Ljava/net/DatagramSocket;

    if-eqz v0, :cond_0

    return-void

    .line 27
    :cond_0
    new-instance v0, Ljava/net/DatagramSocket;

    invoke-direct {v0}, Ljava/net/DatagramSocket;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->socket:Ljava/net/DatagramSocket;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->socket:Ljava/net/DatagramSocket;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->host:Ljava/net/InetAddress;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->port:I

    invoke-virtual {v0, v1, v2}, Ljava/net/DatagramSocket;->connect(Ljava/net/InetAddress;I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->socket:Ljava/net/DatagramSocket;

    const/16 v1, 0xc8

    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->socket:Ljava/net/DatagramSocket;

    const/high16 v1, 0x100000

    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->setReceiveBufferSize(I)V

    .line 28
    return-void
.end method

.method private exchange([I[I)Ljava/util/Map;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I[I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayDeque<",
            "[B>;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->connect()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 33
    const/4 v5, 0x0

    :goto_0
    array-length v6, v1

    const/16 v7, 0xa

    const/4 v8, 0x1

    if-ge v5, v6, :cond_2

    .line 34
    aget v6, v1, v5

    if-ltz v6, :cond_1

    aget v6, p2, v5

    if-lt v6, v8, :cond_1

    aget v6, p2, v5

    const/16 v8, 0x4000

    if-gt v6, v8, :cond_1

    aget v6, v1, v5

    const/high16 v8, 0x2000000

    aget v9, p2, v5

    sub-int/2addr v8, v9

    if-gt v6, v8, :cond_1

    .line 35
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "READ_CORE_RAM "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget v8, v1, v5

    invoke-static {v8}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 36
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    aget v9, p2, v5

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 37
    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/ArrayDeque;

    if-nez v7, :cond_0

    new-instance v7, Ljava/util/ArrayDeque;

    invoke-direct {v7}, Ljava/util/ArrayDeque;-><init>()V

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 33
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 34
    :cond_1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "PS2 read bounds"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 39
    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    :goto_1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_5

    add-int/lit16 v6, v5, 0x578

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v9

    invoke-static {v6, v9}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v6, v9, :cond_3

    invoke-virtual {v2, v7, v6}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v6

    add-int/2addr v6, v8

    :cond_3
    if-le v6, v5, :cond_4

    invoke-virtual {v2, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    sget-object v9, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->socket:Ljava/net/DatagramSocket;

    new-instance v10, Ljava/net/DatagramPacket;

    array-length v11, v5

    invoke-direct {v10, v5, v11}, Ljava/net/DatagramPacket;-><init>([BI)V

    invoke-virtual {v9, v10}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    move v5, v6

    goto :goto_1

    :cond_4
    new-instance v1, Ljava/io/IOException;

    const-string v2, "PS2 command length"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 40
    :cond_5
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const v5, 0xffff

    new-array v6, v5, [B

    .line 41
    const/4 v9, 0x0

    :goto_2
    array-length v10, v1

    if-ge v9, v10, :cond_16

    .line 42
    new-instance v10, Ljava/net/DatagramPacket;

    invoke-direct {v10, v6, v5}, Ljava/net/DatagramPacket;-><init>([BI)V

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->socket:Ljava/net/DatagramSocket;

    invoke-virtual {v11, v10}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    .line 43
    invoke-virtual {v10}, Ljava/net/DatagramPacket;->getOffset()I

    move-result v11

    invoke-virtual {v10}, Ljava/net/DatagramPacket;->getLength()I

    move-result v10

    add-int/2addr v10, v11

    move v12, v11

    :goto_3
    const/16 v13, 0x20

    if-ge v12, v10, :cond_6

    aget-byte v14, v6, v12

    if-eq v14, v13, :cond_6

    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_6
    :goto_4
    add-int/lit8 v12, v12, 0x1

    if-ge v12, v10, :cond_7

    aget-byte v14, v6, v12

    if-eq v14, v13, :cond_7

    goto :goto_4

    .line 44
    :cond_7
    if-ge v12, v10, :cond_15

    new-instance v14, Ljava/lang/String;

    sub-int v15, v12, v11

    add-int/2addr v15, v8

    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v14, v6, v11, v15, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v3, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayDeque;

    .line 45
    if-eqz v4, :cond_14

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_14

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/lit8 v12, v12, 0x1

    aget v11, p2, v4

    new-array v14, v11, [B

    .line 46
    const/4 v15, 0x0

    :goto_5
    const/16 v5, 0xd

    if-ge v15, v11, :cond_d

    .line 47
    :goto_6
    if-ge v12, v10, :cond_9

    aget-byte v8, v6, v12

    if-eq v8, v13, :cond_8

    aget-byte v8, v6, v12

    if-eq v8, v7, :cond_8

    aget-byte v8, v6, v12

    if-ne v8, v5, :cond_9

    :cond_8
    add-int/lit8 v12, v12, 0x1

    const/4 v8, 0x1

    goto :goto_6

    .line 48
    :cond_9
    add-int/lit8 v8, v12, 0x2

    if-gt v8, v10, :cond_c

    add-int/lit8 v8, v12, 0x1

    aget-byte v12, v6, v12

    int-to-char v12, v12

    const/16 v5, 0x10

    invoke-static {v12, v5}, Ljava/lang/Character;->digit(CI)I

    move-result v12

    add-int/lit8 v7, v8, 0x1

    aget-byte v8, v6, v8

    int-to-char v8, v8

    invoke-static {v8, v5}, Ljava/lang/Character;->digit(CI)I

    move-result v5

    .line 49
    if-ltz v12, :cond_b

    if-ltz v5, :cond_b

    if-ge v7, v10, :cond_a

    aget-byte v8, v6, v7

    if-eq v8, v13, :cond_a

    aget-byte v8, v6, v7

    const/16 v13, 0xa

    if-eq v8, v13, :cond_a

    aget-byte v8, v6, v7

    const/16 v13, 0xd

    if-ne v8, v13, :cond_b

    :cond_a
    shl-int/lit8 v8, v12, 0x4

    or-int/2addr v5, v8

    int-to-byte v5, v5

    aput-byte v5, v14, v15

    .line 46
    add-int/lit8 v15, v15, 0x1

    move v12, v7

    const v5, 0xffff

    const/16 v7, 0xa

    const/4 v8, 0x1

    const/16 v13, 0x20

    goto :goto_5

    .line 49
    :cond_b
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Invalid PS2 byte"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 48
    :cond_c
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Incomplete PS2 response"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 51
    :cond_d
    :goto_7
    if-ge v12, v10, :cond_10

    aget-byte v5, v6, v12

    const/16 v7, 0x20

    if-eq v5, v7, :cond_e

    aget-byte v5, v6, v12

    const/16 v8, 0xa

    if-eq v5, v8, :cond_f

    aget-byte v5, v6, v12

    const/16 v11, 0xd

    if-ne v5, v11, :cond_11

    goto :goto_8

    :cond_e
    const/16 v8, 0xa

    :cond_f
    const/16 v11, 0xd

    :goto_8
    add-int/lit8 v12, v12, 0x1

    goto :goto_7

    :cond_10
    const/16 v8, 0xa

    :cond_11
    if-ne v12, v10, :cond_13

    .line 52
    aget v5, v1, v4

    aget v4, p2, v4

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->key(II)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayDeque;

    .line 53
    if-nez v5, :cond_12

    new-instance v5, Ljava/util/ArrayDeque;

    invoke-direct {v5}, Ljava/util/ArrayDeque;-><init>()V

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_12
    invoke-virtual {v5, v14}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    add-int/lit8 v9, v9, 0x1

    .line 54
    move v7, v8

    const v5, 0xffff

    const/4 v8, 0x1

    goto/16 :goto_2

    .line 51
    :cond_13
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Extra PS2 response bytes"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 45
    :cond_14
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Unexpected PS2 response address"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 44
    :cond_15
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Invalid PS2 response"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 55
    :cond_16
    return-object v2
.end method

.method private static key(II)Ljava/lang/String;
    .locals 1

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readField$0(Ljava/util/Map;II)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->key(II)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method static synthetic lambda$readField$1(Ljava/util/Map;II)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->key(II)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayDeque;

    .line 113
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 114
    invoke-virtual {p0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0

    .line 113
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native scene changed during read"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static word([B)I
    .locals 2

    .line 30
    const/4 v0, 0x0

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    const/4 v1, 0x3

    aget-byte p0, p0, v1

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 119
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->socket:Ljava/net/DatagramSocket;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->socket:Ljava/net/DatagramSocket;

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->socket:Ljava/net/DatagramSocket;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->verified:Z

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->scene:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->checkedAt:J

    .line 120
    return-void
.end method

.method public read(II)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    :try_start_0
    filled-new-array {p1}, [I

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->exchange([I[I)Ljava/util/Map;

    move-result-object v0

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->key(II)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 64
    :catch_0
    move-exception p1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->close()V

    throw p1
.end method

.method public readField()Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 101
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->verified:Z

    if-eqz v2, :cond_0

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->checkedAt:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0x77359400

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    .line 102
    :cond_0
    const v2, 0x4a3cc0

    const v3, 0x480008

    const v4, 0x4a2960

    const v5, 0x4a3bc0

    filled-new-array {v3, v4, v5, v2}, [I

    move-result-object v2

    const/16 v3, 0x20

    filled-new-array {v3, v3, v3, v3}, [I

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->exchange([I[I)Ljava/util/Map;

    move-result-object v2

    .line 103
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$$ExternalSyntheticLambda0;-><init>(Ljava/util/Map;)V

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->matchesExecutable(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 104
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->verified:Z

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->checkedAt:J

    .line 106
    :cond_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->scene:I

    const v1, 0x72b694

    const/4 v2, 0x4

    if-nez v0, :cond_2

    invoke-virtual {p0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->read(II)[B

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->word([B)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->scene:I

    .line 107
    :cond_2
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->scene:I

    const/high16 v3, 0x100000

    const/4 v4, 0x0

    if-lt v0, v3, :cond_5

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->scene:I

    const v3, 0x1ffff90

    if-gt v0, v3, :cond_5

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->scene:I

    and-int/lit8 v0, v0, 0xf

    if-eqz v0, :cond_3

    goto :goto_0

    .line 108
    :cond_3
    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->scene:I

    const v11, 0x72b694

    const v5, 0x72b694

    const v7, 0x7abd40

    const v8, 0x72bbb0

    const v9, 0x84ca80

    const v10, 0x84ce80

    filled-new-array/range {v5 .. v11}, [I

    move-result-object v0

    const/4 v3, 0x7

    new-array v3, v3, [I

    fill-array-data v3, :array_0

    invoke-direct {p0, v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->exchange([I[I)Ljava/util/Map;

    move-result-object v0

    .line 109
    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->key(II)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->word([B)I

    move-result v1

    .line 110
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->scene:I

    if-eq v1, v2, :cond_4

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->scene:I

    return-object v4

    .line 111
    :cond_4
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$$ExternalSyntheticLambda1;-><init>(Ljava/util/Map;)V

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->readField(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    move-result-object v0

    return-object v0

    .line 107
    :cond_5
    :goto_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->scene:I

    return-object v4

    .line 103
    :cond_6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "DQ5 executable does not match"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 116
    :catch_0
    move-exception v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->close()V

    throw v0

    :array_0
    .array-data 4
        0x4
        0x60
        0x10
        0x40
        0x400
        0x100
        0x4
    .end array-data
.end method

.method public readMany([I[I)[[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    array-length v0, p1

    array-length v1, p2

    if-ne v0, v1, :cond_1

    array-length v0, p1

    const/16 v1, 0x800

    if-gt v0, v1, :cond_1

    .line 59
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->exchange([I[I)Ljava/util/Map;

    move-result-object v0

    array-length v1, p1

    new-array v2, v1, [[B

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget v4, p1, v3

    aget v5, p2, v3

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->key(II)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    aput-object v4, v2, v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2

    .line 60
    :catch_0
    move-exception p1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->close()V

    throw p1

    .line 58
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native read batch bounds"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public readSnapshot(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->readSnapshot(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;

    move-result-object p1

    return-object p1
.end method

.method public readSnapshot(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->readSnapshot(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$FieldListener;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;

    move-result-object p1

    return-object p1
.end method

.method public readSnapshot(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$FieldListener;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 80
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->scene:I

    const v1, 0x72b694

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-eqz v0, :cond_8

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->scene:I

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->ready(I)Z

    move-result v0

    if-eqz v0, :cond_8

    if-eqz p2, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->scene:I

    invoke-virtual {p2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->ready(I)Z

    move-result v0

    if-eqz v0, :cond_8

    :cond_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->verified:Z

    if-eqz v0, :cond_8

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->checkedAt:J

    sub-long/2addr v4, v6

    const-wide/32 v6, 0x77359400

    cmp-long v0, v4, v6

    if-lez v0, :cond_1

    goto/16 :goto_2

    .line 90
    :cond_1
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->scene:I

    const v9, 0x84ce80

    const v10, 0x72b694

    const v4, 0x72b694

    const v6, 0x7abd40

    const v7, 0x72bbb0

    const v8, 0x84ca80

    filled-new-array/range {v4 .. v10}, [I

    move-result-object p3

    const/4 v0, 0x7

    new-array v4, v0, [I

    fill-array-data v4, :array_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->requests()[[I

    move-result-object v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-nez p2, :cond_2

    const/4 v8, 0x2

    new-array v8, v8, [[I

    new-array v9, v7, [I

    aput-object v9, v8, v7

    new-array v9, v7, [I

    aput-object v9, v8, v6

    goto :goto_0

    :cond_2
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->requests()[[I

    move-result-object v8

    .line 91
    :goto_0
    aget-object v9, v5, v7

    array-length v9, v9

    add-int/2addr v9, v0

    aget-object v10, v8, v7

    array-length v10, v10

    add-int/2addr v9, v10

    invoke-static {p3, v9}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p3

    aget-object v9, v5, v6

    array-length v9, v9

    add-int/2addr v9, v0

    aget-object v10, v8, v6

    array-length v10, v10

    add-int/2addr v9, v10

    invoke-static {v4, v9}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v4

    .line 92
    aget-object v9, v5, v7

    aget-object v10, v5, v7

    array-length v10, v10

    invoke-static {v9, v7, p3, v0, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget-object v9, v5, v6

    aget-object v10, v5, v6

    array-length v10, v10

    invoke-static {v9, v7, v4, v0, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget-object v9, v8, v7

    aget-object v10, v5, v7

    array-length v10, v10

    add-int/2addr v10, v0

    aget-object v11, v8, v7

    array-length v11, v11

    invoke-static {v9, v7, p3, v10, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget-object v9, v8, v6

    aget-object v5, v5, v6

    array-length v5, v5

    add-int/2addr v0, v5

    aget-object v5, v8, v6

    array-length v5, v5

    invoke-static {v9, v7, v4, v0, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 93
    :try_start_0
    invoke-direct {p0, p3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->exchange([I[I)Ljava/util/Map;

    move-result-object p3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 94
    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->key(II)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->word([B)I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->scene:I

    if-eq v0, v1, :cond_4

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->scene:I

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->invalidate()V

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->invalidate()V

    :cond_3
    return-object v3

    .line 95
    :cond_4
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Prefetched;

    invoke-direct {v0, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Prefetched;-><init>(Ljava/util/Map;)V

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->readField(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    move-result-object p3

    if-nez p3, :cond_5

    return-object v3

    .line 96
    :cond_5
    :try_start_1
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;

    invoke-virtual {p1, v0, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->read(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;)Ljava/util/List;

    move-result-object v2

    if-nez p2, :cond_6

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_1

    :cond_6
    invoke-virtual {p2, v0, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->read(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;)Ljava/util/List;

    move-result-object v0

    :goto_1
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->sceneMeshes()Ljava/util/List;

    move-result-object v4

    invoke-direct {v1, p3, v2, v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v1

    :catch_0
    move-exception p3

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->invalidate()V

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->invalidate()V

    :cond_7
    return-object v3

    .line 93
    :catch_1
    move-exception p1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->close()V

    throw p1

    .line 81
    :cond_8
    :goto_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->readField()Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    move-result-object v0

    if-nez v0, :cond_9

    return-object v3

    .line 82
    :cond_9
    if-eqz p3, :cond_a

    invoke-interface {p3, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$FieldListener;->onField(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;)V

    .line 84
    :cond_a
    :try_start_2
    invoke-virtual {p1, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->read(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;)Ljava/util/List;

    move-result-object p3

    .line 85
    if-nez p2, :cond_b

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v4

    goto :goto_3

    :cond_b
    invoke-virtual {p2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->read(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;)Ljava/util/List;

    move-result-object v4

    .line 86
    :goto_3
    invoke-virtual {p0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->read(II)[B

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->word([B)I

    move-result v1

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    if-eq v1, v2, :cond_d

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->invalidate()V

    if-eqz p2, :cond_c

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->invalidate()V

    :cond_c
    return-object v3

    .line 87
    :cond_d
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->sceneMeshes()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v0, p3, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    return-object v1

    .line 88
    :catch_2
    move-exception p3

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->invalidate()V

    if-eqz p2, :cond_e

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->invalidate()V

    :cond_e
    throw p3

    :array_0
    .array-data 4
        0x4
        0x60
        0x10
        0x40
        0x400
        0x100
        0x4
    .end array-data
.end method
