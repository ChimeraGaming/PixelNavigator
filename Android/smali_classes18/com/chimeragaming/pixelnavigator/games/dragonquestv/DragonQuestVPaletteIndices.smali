.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;
.super Ljava/lang/Object;
.source "DragonQuestVPaletteIndices.java"


# instance fields
.field public final colors:I

.field public final height:I

.field private final indices:[B

.field public final width:I


# direct methods
.method private constructor <init>(III[B)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->width:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->height:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->colors:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->indices:[B

    return-void
.end method

.method static integer(Ljava/io/DataInputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result p0

    return p0
.end method

.method public static read(Ljava/io/InputStream;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 10
    new-instance v0, Ljava/io/DataInputStream;

    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-direct {v1, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->integer(Ljava/io/DataInputStream;)I

    move-result p0

    const v1, 0x50355144

    if-ne p0, v1, :cond_5

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->integer(Ljava/io/DataInputStream;)I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_5

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->integer(Ljava/io/DataInputStream;)I

    move-result p0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->integer(Ljava/io/DataInputStream;)I

    move-result v2

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->integer(Ljava/io/DataInputStream;)I

    move-result v3

    .line 11
    if-lt p0, v1, :cond_4

    if-lt v2, v1, :cond_4

    const/16 v1, 0x1000

    if-gt p0, v1, :cond_4

    if-gt v2, v1, :cond_4

    const/16 v1, 0x10

    if-eq v3, v1, :cond_0

    const/16 v1, 0x100

    if-ne v3, v1, :cond_4

    :cond_0
    mul-int v1, p0, v2

    new-array v4, v1, [B

    invoke-virtual {v0, v4}, Ljava/io/DataInputStream;->readFully([B)V

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v1, :cond_2

    aget-byte v6, v4, v5

    and-int/lit16 v6, v6, 0xff

    if-ge v6, v3, :cond_1

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Native palette index"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-virtual {v0}, Ljava/io/DataInputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;

    invoke-direct {v0, p0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;-><init>(III[B)V

    return-object v0

    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Native indexed texture tail"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Native indexed texture bounds"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 10
    :cond_5
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Native indexed texture format"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public rgba(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;Ljava/nio/ByteBuffer;)V
    .locals 9

    .line 14
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->pixels:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->colors:I

    if-lt v0, v1, :cond_1

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->indices:[B

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x4

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->indices:[B

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-byte v4, v1, v3

    const/16 v5, 0xff

    and-int/2addr v4, v5

    mul-int/lit8 v4, v4, 0x4

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->rgba:[B

    aget-byte v6, v6, v4

    invoke-virtual {p2, v6}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v6

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->rgba:[B

    add-int/lit8 v8, v4, 0x1

    aget-byte v7, v7, v8

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v6

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->rgba:[B

    add-int/lit8 v8, v4, 0x2

    aget-byte v7, v7, v8

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v6

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->rgba:[B

    add-int/lit8 v4, v4, 0x3

    aget-byte v4, v7, v4

    and-int/2addr v4, v5

    mul-int/lit8 v4, v4, 0x2

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-byte v4, v4

    invoke-virtual {v6, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 15
    return-void

    .line 14
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Native palette frame dimensions"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
