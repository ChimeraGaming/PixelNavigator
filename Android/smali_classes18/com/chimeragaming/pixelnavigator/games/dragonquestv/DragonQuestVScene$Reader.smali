.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;
.super Ljava/lang/Object;
.source "DragonQuestVScene.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Reader"
.end annotation


# instance fields
.field final in:Ljava/io/DataInputStream;

.field total:J


# direct methods
.method constructor <init>(Ljava/io/InputStream;)V
    .locals 3

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/io/DataInputStream;

    new-instance v1, Ljava/io/BufferedInputStream;

    const/16 v2, 0x4000

    invoke-direct {v1, p1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->in:Ljava/io/DataInputStream;

    return-void
.end method


# virtual methods
.method bytes(I)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    if-ltz p1, :cond_0

    const/high16 v0, 0x1000000

    if-gt p1, v0, :cond_0

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->total:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    const-wide/32 v4, 0x4000000

    cmp-long v0, v0, v4

    if-gtz v0, :cond_0

    .line 125
    new-array p1, p1, [B

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->in:Ljava/io/DataInputStream;

    invoke-virtual {v0, p1}, Ljava/io/DataInputStream;->readFully([B)V

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->total:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->total:J

    return-object p1

    .line 124
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native scene bounds"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method count(I)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 128
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->integer()I

    move-result v0

    if-ltz v0, :cond_0

    if-gt v0, p1, :cond_0

    return v0

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native scene count"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method half()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->bytes(I)[B

    move-result-object v0

    const/4 v1, 0x0

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x1

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method integer()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->bytes(I)[B

    move-result-object v0

    const/4 v1, 0x0

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x1

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    const/4 v2, 0x2

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v1, v2

    const/4 v2, 0x3

    aget-byte v0, v0, v2

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, v1

    return v0
.end method

.method name(I)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->half()I

    move-result v0

    if-gt v0, p1, :cond_2

    .line 132
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->bytes(I)[B

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-byte v2, p1, v1

    const/16 v3, 0x20

    if-lt v2, v3, :cond_0

    const/16 v3, 0x7e

    if-gt v2, v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native name encoding"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 133
    :cond_1
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0

    .line 131
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native name bounds"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method number()F
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 135
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->integer()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Nonfinite native value"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
