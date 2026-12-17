.class public final Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents;
.super Ljava/lang/Object;
.source "MightMagicEvents.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;
    }
.end annotation


# instance fields
.field public final events:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;",
            ">;)V"
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents;->events:Ljava/util/List;

    return-void
.end method

.method public static read(Ljava/io/InputStream;)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 15
    new-instance v0, Ljava/io/DataInputStream;

    new-instance v1, Ljava/io/BufferedInputStream;

    move-object/from16 v2, p0

    invoke-direct {v1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    const v2, 0x4d4e4531    # 2.16290064E8f

    if-ne v1, v2, :cond_c

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_b

    const/16 v3, 0x3700

    if-gt v1, v3, :cond_b

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 16
    const/4 v6, 0x0

    :goto_0
    if-ge v6, v1, :cond_9

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v8

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v9

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v10

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v7

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v12

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    if-lt v8, v2, :cond_8

    const/16 v13, 0x37

    if-gt v8, v13, :cond_8

    const/16 v13, 0xf

    if-gt v9, v13, :cond_8

    if-gt v10, v13, :cond_8

    if-gt v7, v2, :cond_8

    if-lt v12, v2, :cond_8

    if-gt v12, v13, :cond_8

    mul-int/lit16 v13, v8, 0x100

    mul-int/lit8 v14, v10, 0x10

    add-int/2addr v13, v14

    add-int/2addr v13, v9

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v4, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_8

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    const/4 v14, 0x0

    :goto_1
    if-ge v14, v11, :cond_4

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v15

    if-lt v15, v2, :cond_3

    const/16 v5, 0x2000

    if-gt v15, v5, :cond_3

    new-array v5, v15, [B

    invoke-virtual {v0, v5}, Ljava/io/DataInputStream;->readFully([B)V

    new-instance v15, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v15, v5, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 v2, 0x0

    :goto_2
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v2, v5, :cond_2

    invoke-virtual {v15, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    move/from16 v16, v1

    const/16 v1, 0xa

    if-eq v5, v1, :cond_1

    invoke-virtual {v15, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v5, 0x20

    if-lt v1, v5, :cond_0

    invoke-virtual {v15, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v5, 0x7e

    if-gt v1, v5, :cond_0

    goto :goto_3

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Original prompt character"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_3
    add-int/lit8 v2, v2, 0x1

    move/from16 v1, v16

    goto :goto_2

    :cond_2
    move/from16 v16, v1

    invoke-interface {v13, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    const/4 v2, 0x1

    goto :goto_1

    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Original prompt size"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    move/from16 v16, v1

    if-nez v11, :cond_6

    if-eqz v7, :cond_5

    goto :goto_4

    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Empty original event"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    :goto_4
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;

    const/4 v2, 0x1

    if-ne v7, v2, :cond_7

    move v11, v2

    goto :goto_5

    :cond_7
    const/4 v11, 0x0

    :goto_5
    move-object v7, v1

    invoke-direct/range {v7 .. v13}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;-><init>(IIIZILjava/util/List;)V

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    move/from16 v1, v16

    goto/16 :goto_0

    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Original event bounds"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 17
    :cond_9
    invoke-virtual {v0}, Ljava/io/DataInputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_a

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents;-><init>(Ljava/util/List;)V

    return-object v0

    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Original event catalog tail"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 15
    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Event count"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Original event catalog format"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
