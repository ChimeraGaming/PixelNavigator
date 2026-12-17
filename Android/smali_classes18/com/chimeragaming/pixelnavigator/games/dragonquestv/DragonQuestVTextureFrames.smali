.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;
.super Ljava/lang/Object;
.source "DragonQuestVTextureFrames.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Result;
    }
.end annotation


# instance fields
.field cachedBytes:J

.field final layouts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;",
            ">;"
        }
    .end annotation
.end field

.field final sources:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->sources:Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->layouts:Ljava/util/List;

    return-void
.end method

.method static half([BI)I
    .locals 1

    .line 17
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method static word([BI)I
    .locals 0

    .line 16
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result p0

    return p0
.end method


# virtual methods
.method discover(IILcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    add-int/lit16 v0, p1, 0x1c0

    const/16 v1, 0x8

    invoke-virtual {p3, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->word([BI)I

    move-result v2

    const/4 v3, 0x4

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->word([BI)I

    move-result v0

    if-ltz v0, :cond_e

    const/16 v4, 0x1000

    if-gt v0, v4, :cond_e

    if-lez v0, :cond_0

    mul-int/lit8 v5, v0, 0x10

    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result v5

    if-eqz v5, :cond_e

    :cond_0
    if-nez v0, :cond_1

    return-void

    .line 27
    :cond_1
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;

    invoke-direct {v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;-><init>()V

    iput p1, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->owner:I

    iput v2, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->records:I

    iput v0, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->count:I

    new-array p1, v0, [Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;

    iput-object p1, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->sources:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;

    new-array p1, v0, [I

    iput-object p1, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->buffers:[I

    new-array p1, v0, [Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    iput-object p1, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->last:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    mul-int/lit8 p1, v0, 0x10

    invoke-virtual {p3, v2, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object p1

    .line 28
    move v2, v1

    :goto_0
    const/16 v6, 0x10

    if-ge v2, v0, :cond_5

    mul-int/lit8 v7, v2, 0x10

    invoke-static {p1, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->word([BI)I

    move-result v8

    if-eqz v8, :cond_4

    invoke-static {v8, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {p0, v8, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->source(ILcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;

    move-result-object v6

    iget-object v8, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->sources:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;

    aput-object v6, v8, v2

    add-int/lit8 v7, v7, 0x4

    invoke-static {p1, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->word([BI)I

    move-result v7

    iget-boolean v8, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->buffered:Z

    if-eqz v8, :cond_4

    if-eqz v7, :cond_4

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->pixels:I

    mul-int/2addr v6, v3

    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result v6

    if-eqz v6, :cond_2

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->buffers:[I

    aput v7, v6, v2

    goto :goto_1

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native texture frame address"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native texture source address"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 29
    :cond_5
    const/16 p1, 0x50

    invoke-virtual {p3, p2, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object p1

    const/16 p2, 0x34

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->half([BI)I

    move-result p2

    const/16 v2, 0x44

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->word([BI)I

    move-result v2

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->word([BI)I

    move-result p1

    const v7, 0x534d4c46

    if-ne p1, v7, :cond_d

    if-gt p2, v4, :cond_d

    mul-int/lit8 p1, p2, 0x4

    invoke-static {v2, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result v4

    if-eqz v4, :cond_d

    invoke-virtual {p3, v2, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object p1

    .line 30
    nop

    :goto_2
    if-ge v1, p2, :cond_c

    mul-int/lit8 v2, v1, 0x4

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->word([BI)I

    move-result v2

    const/16 v4, 0x40

    invoke-virtual {p3, v2, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v2

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->word([BI)I

    move-result v4

    if-ltz v4, :cond_b

    if-ge v4, v0, :cond_b

    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->sources:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;

    aget-object v7, v7, v4

    if-nez v7, :cond_6

    goto :goto_4

    :cond_6
    move v7, v6

    :goto_3
    const/16 v8, 0x30

    if-ge v7, v8, :cond_8

    aget-byte v9, v2, v7

    if-eqz v9, :cond_8

    aget-byte v8, v2, v7

    const/16 v9, 0x20

    if-lt v8, v9, :cond_7

    aget-byte v8, v2, v7

    const/16 v9, 0x7e

    if-gt v8, v9, :cond_7

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_7
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native animated material name"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8
    if-eq v7, v6, :cond_a

    if-eq v7, v8, :cond_a

    new-instance v8, Ljava/lang/String;

    add-int/lit8 v7, v7, -0x10

    sget-object v9, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v8, v2, v6, v7, v9}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iget-object v2, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->materials:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-eqz v2, :cond_b

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v4, :cond_9

    goto :goto_4

    :cond_9
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Duplicate native animated material"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_a
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native animated material name bounds"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 31
    :cond_c
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->layouts:Ljava/util/List;

    invoke-interface {p1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 32
    return-void

    .line 29
    :cond_d
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native animated material table"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 26
    :cond_e
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native texture channel count"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method read([[BI)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Result;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Result;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Result;-><init>()V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->sources:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;

    add-int/lit8 v3, p2, 0x1

    aget-object p2, p1, p2

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->header:[B

    invoke-static {p2, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p2

    if-eqz p2, :cond_0

    move p2, v3

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native texture frame source changed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 39
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->layouts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;

    add-int/lit8 v3, p2, 0x1

    aget-object p2, p1, p2

    add-int/lit8 v4, v3, 0x1

    aget-object v3, p1, v3

    const/4 v5, 0x0

    invoke-static {p2, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->word([BI)I

    move-result v6

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->records:I

    if-ne v6, v7, :cond_d

    const/4 v6, 0x4

    invoke-static {p2, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->word([BI)I

    move-result p2

    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->count:I

    if-ne p2, v6, :cond_d

    iget p2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->count:I

    new-array v6, p2, [Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    .line 40
    move v7, v5

    :goto_2
    if-ge v7, p2, :cond_a

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->sources:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;

    aget-object v8, v8, v7

    mul-int/lit8 v9, v7, 0x10

    invoke-static {v3, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->word([BI)I

    move-result v10

    if-nez v8, :cond_2

    move v11, v5

    goto :goto_3

    :cond_2
    iget v11, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->address:I

    :goto_3
    if-ne v10, v11, :cond_9

    if-nez v8, :cond_3

    goto :goto_6

    :cond_3
    add-int/lit8 v10, v9, 0x4

    invoke-static {v3, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->word([BI)I

    move-result v10

    iget-boolean v11, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->buffered:Z

    if-eqz v11, :cond_5

    iget-object v11, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->buffers:[I

    aget v11, v11, v7

    if-ne v10, v11, :cond_4

    goto :goto_4

    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native interpolated texture buffer changed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 41
    :cond_5
    :goto_4
    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->buffers:[I

    aget v10, v10, v7

    if-eqz v10, :cond_7

    add-int/lit8 v9, v4, 0x1

    aget-object v4, p1, v4

    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->last:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    aget-object v10, v10, v7

    if-eqz v10, :cond_6

    iget-object v11, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->rgba:[B

    invoke-static {v11, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v11

    if-eqz v11, :cond_6

    goto :goto_5

    :cond_6
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->address:I

    const/4 v11, -0x1

    invoke-direct {v10, v8, v11, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;-><init>(II[B)V

    :goto_5
    aput-object v10, v6, v7

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->last:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    aget-object v8, v6, v7

    aput-object v8, v4, v7

    move v4, v9

    goto :goto_6

    .line 42
    :cond_7
    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->frames:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    array-length v10, v10

    if-lez v10, :cond_8

    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->frames:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    add-int/lit8 v9, v9, 0xc

    invoke-static {v3, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->half([BI)I

    move-result v9

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->frames:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    array-length v8, v8

    add-int/lit8 v8, v8, -0x1

    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    aget-object v8, v10, v8

    aput-object v8, v6, v7

    .line 40
    :cond_8
    :goto_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_9
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native texture channel source changed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 44
    :cond_a
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->materials:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_b
    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aget-object v7, v6, v7

    if-eqz v7, :cond_b

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {p2, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    :cond_c
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Result;->nodes:Ljava/util/Map;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->owner:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p2}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p2

    invoke-interface {v3, v2, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    move p2, v4

    goto/16 :goto_1

    .line 39
    :cond_d
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native texture channels changed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 46
    :cond_e
    iput p2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Result;->next:I

    return-object v0
.end method

.method requests(Ljava/util/List;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->sources:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->address:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->header:[B

    array-length v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 35
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->layouts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->owner:I

    add-int/lit16 v2, v2, 0x1c0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v2, 0x8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->records:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->count:I

    mul-int/lit8 v2, v2, 0x10

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    :goto_1
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->count:I

    if-ge v2, v3, :cond_1

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->buffers:[I

    aget v3, v3, v2

    if-eqz v3, :cond_2

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->buffers:[I

    aget v3, v3, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Layout;->sources:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;

    aget-object v3, v3, v2

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->pixels:I

    mul-int/lit8 v3, v3, 0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 36
    :cond_3
    return-void
.end method

.method source(ILcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->sources:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const/16 v0, 0x10

    invoke-virtual {p2, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v1

    const/16 v2, 0x8

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->half([BI)I

    move-result v3

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->half([BI)I

    move-result v4

    .line 20
    const/4 v5, 0x0

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->word([BI)I

    move-result v6

    const v7, 0xffff

    and-int/2addr v6, v7

    const/16 v7, 0x4150

    if-ne v6, v7, :cond_4

    const/16 v6, 0x1000

    if-gt v3, v6, :cond_4

    const/4 v6, 0x1

    if-lt v4, v6, :cond_4

    iget-wide v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->cachedBytes:J

    int-to-long v9, v3

    int-to-long v11, v4

    mul-long/2addr v9, v11

    const-wide/16 v11, 0x4

    mul-long/2addr v9, v11

    add-long/2addr v7, v9

    const-wide/32 v9, 0x2000000

    cmp-long v7, v7, v9

    if-gtz v7, :cond_4

    .line 21
    mul-int/lit8 v7, v3, 0x8

    add-int/2addr v7, v0

    invoke-virtual {p2, p1, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v7

    invoke-static {v7, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v8

    invoke-static {v1, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;-><init>()V

    iput p1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->address:I

    iput v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->pixels:I

    const/4 v8, 0x3

    aget-byte v8, v7, v8

    and-int/2addr v2, v8

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    move v6, v5

    :goto_0
    iput-boolean v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->buffered:Z

    iput-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->header:[B

    new-array v2, v3, [Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->frames:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    .line 22
    nop

    :goto_1
    if-ge v5, v3, :cond_2

    mul-int/lit8 v2, v5, 0x8

    add-int/2addr v2, v0

    invoke-static {v7, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->word([BI)I

    move-result v2

    mul-int/lit8 v6, v4, 0x4

    invoke-virtual {p2, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v2

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Source;->frames:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    invoke-direct {v8, p1, v5, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;-><init>(II[B)V

    aput-object v8, v6, v5

    iget-wide v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->cachedBytes:J

    array-length v2, v2

    int-to-long v10, v2

    add-long/2addr v8, v10

    iput-wide v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->cachedBytes:J

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 23
    :cond_2
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->sources:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    .line 21
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native texture source changed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 20
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native texture animation bounds"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
