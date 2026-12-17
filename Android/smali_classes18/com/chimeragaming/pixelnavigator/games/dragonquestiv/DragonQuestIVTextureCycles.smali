.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;
.super Ljava/lang/Object;
.source "DragonQuestIVTextureCycles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;
    }
.end annotation


# instance fields
.field final bindings:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;

.field final bytes:J

.field final cycles:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>([Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;Ljava/util/Map;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;",
            ">;J)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;->bindings:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;->cycles:Ljava/util/Map;

    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;->bytes:J

    return-void
.end method

.method static read(Ljava/io/DataInputStream;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;
    .locals 30
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 12
    move-object/from16 v0, p0

    const/16 v1, 0x8

    new-array v2, v1, [B

    invoke-virtual {v0, v2}, Ljava/io/DataInputStream;->readFully([B)V

    new-array v1, v1, [B

    fill-array-data v1, :array_0

    invoke-static {v2, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    if-ltz v1, :cond_c

    const/16 v3, 0x2000

    if-gt v1, v3, :cond_c

    const/4 v4, 0x1

    if-lt v2, v4, :cond_c

    if-gt v2, v3, :cond_c

    new-array v5, v1, [Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 13
    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    :goto_0
    const/16 v11, 0x800

    if-ge v10, v1, :cond_4

    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v13

    if-lt v13, v4, :cond_3

    const/16 v14, 0x41

    if-gt v13, v14, :cond_3

    new-array v13, v13, [B

    invoke-virtual {v0, v13}, Ljava/io/DataInputStream;->readFully([B)V

    new-instance v15, Ljava/lang/String;

    const-string v14, "US-ASCII"

    invoke-direct {v15, v13, v14}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v13, "(?:[0-9]{1,4}|f[0-9a-f]{64})"

    invoke-virtual {v15, v13}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_2

    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v13

    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v14

    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v7

    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v12

    if-ltz v13, :cond_1

    if-gt v13, v11, :cond_1

    if-ltz v14, :cond_1

    if-gt v14, v4, :cond_1

    if-lt v7, v4, :cond_1

    const/16 v11, 0x100

    if-gt v7, v11, :cond_1

    if-lt v3, v4, :cond_1

    if-gt v3, v11, :cond_1

    if-nez v14, :cond_0

    const/16 v11, 0x40

    goto :goto_1

    :cond_0
    const/16 v11, 0x400

    :goto_1
    if-ne v12, v11, :cond_1

    new-array v11, v12, [B

    invoke-virtual {v0, v11}, Ljava/io/DataInputStream;->readFully([B)V

    move-object/from16 v21, v5

    int-to-long v4, v12

    add-long/2addr v8, v4

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;

    move v5, v14

    move-object v14, v4

    move/from16 v16, v13

    move/from16 v17, v5

    move/from16 v18, v7

    move/from16 v19, v3

    move-object/from16 v20, v11

    invoke-direct/range {v14 .. v20}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;-><init>(Ljava/lang/String;IIII[B)V

    aput-object v4, v21, v10

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v5, v21

    const/16 v3, 0x2000

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native texture palette bounds"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native texture target identity"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native texture target bounds"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 14
    :cond_4
    move-object/from16 v21, v5

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v2, :cond_a

    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v7

    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v10

    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v12

    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v13

    if-ltz v3, :cond_9

    const/16 v14, 0x2000

    if-ge v3, v14, :cond_9

    const/4 v15, 0x4

    if-lt v4, v15, :cond_9

    const/high16 v15, 0x200000

    if-gt v4, v15, :cond_9

    if-ltz v5, :cond_9

    if-gt v5, v11, :cond_9

    if-ltz v7, :cond_9

    const/16 v15, 0x100

    if-gt v7, v15, :cond_9

    const/4 v14, 0x1

    if-lt v10, v14, :cond_9

    if-gt v10, v11, :cond_9

    if-lt v12, v14, :cond_9

    add-int v11, v7, v12

    if-gt v11, v15, :cond_9

    if-lt v13, v14, :cond_9

    const v11, 0xffff

    if-gt v13, v11, :cond_9

    int-to-long v14, v10

    move/from16 v19, v1

    move/from16 v18, v2

    int-to-long v1, v12

    mul-long/2addr v14, v1

    int-to-long v1, v13

    mul-long/2addr v14, v1

    add-long/2addr v8, v14

    const-wide/32 v1, 0x1000000

    cmp-long v1, v8, v1

    if-gtz v1, :cond_8

    new-array v1, v13, [[B

    const/4 v2, 0x0

    :goto_3
    if-ge v2, v13, :cond_6

    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v14

    if-ltz v14, :cond_5

    if-gt v14, v11, :cond_5

    mul-int v14, v10, v12

    new-array v14, v14, [B

    aput-object v14, v1, v2

    aget-object v14, v1, v2

    invoke-virtual {v0, v14}, Ljava/io/DataInputStream;->readFully([B)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native texture frame duration"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;

    move-object/from16 v22, v11

    move/from16 v23, v3

    move/from16 v24, v4

    move/from16 v25, v5

    move/from16 v26, v7

    move/from16 v27, v10

    move/from16 v28, v12

    move-object/from16 v29, v1

    invoke-direct/range {v22 .. v29}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;-><init>(IIIIII[[B)V

    invoke-interface {v6, v2, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_7

    add-int/lit8 v1, v19, 0x1

    move/from16 v2, v18

    const/16 v11, 0x800

    goto/16 :goto_2

    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Duplicate native texture cycle"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native texture cycle budget"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native texture copy bounds"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 15
    :cond_a
    invoke-virtual/range {p0 .. p0}, Ljava/io/DataInputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_b

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;

    invoke-static {v6}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    move-object/from16 v2, v21

    invoke-direct {v0, v2, v1, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;-><init>([Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;Ljava/util/Map;J)V

    return-object v0

    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Unexpected native texture data"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 12
    :cond_c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native texture cycle counts"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native texture cycle format"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :array_0
    .array-data 1
        0x44t
        0x51t
        0x34t
        0x43t
        0x59t
        0x43t
        0x30t
        0x31t
    .end array-data
.end method


# virtual methods
.method updates(Ljava/util/List;JLjava/util/Map;)Ljava/util/List;
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;",
            ">;J",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;",
            ">;"
        }
    .end annotation

    .line 18
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;->cycles:Ljava/util/Map;

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;->index:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;

    if-eqz v5, :cond_9

    iget-wide v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;->header:J

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->offset:I

    int-to-long v8, v8

    add-long v8, p2, v8

    cmp-long v6, v6, v8

    if-nez v6, :cond_9

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;->frames:I

    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->frames:[[B

    array-length v7, v7

    if-ne v6, v7, :cond_9

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;->phase:I

    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->frames:[[B

    array-length v7, v7

    if-lt v6, v7, :cond_0

    :goto_1
    goto :goto_0

    :cond_0
    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->index:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;->phase:I

    if-ne v6, v7, :cond_1

    goto :goto_1

    :cond_1
    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->frames:[[B

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;->phase:I

    aget-object v6, v6, v7

    .line 19
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;->bindings:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;

    array-length v8, v7

    const/4 v10, 0x0

    :goto_2
    if-ge v10, v8, :cond_8

    aget-object v11, v7, v10

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;->depth:I

    if-nez v12, :cond_2

    const/4 v12, 0x2

    goto :goto_3

    :cond_2
    const/4 v12, 0x1

    :goto_3
    iget v14, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->x:I

    iget v15, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;->x:I

    invoke-static {v14, v15}, Ljava/lang/Math;->max(II)I

    move-result v14

    iget v15, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->x:I

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->width:I

    add-int/2addr v15, v9

    iget v9, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;->x:I

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;->width:I

    div-int/2addr v13, v12

    add-int/2addr v9, v13

    invoke-static {v15, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    iget v13, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->y:I

    iget v15, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->y:I

    iget v0, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->height:I

    add-int/2addr v15, v0

    iget v0, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;->height:I

    invoke-static {v15, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-le v9, v14, :cond_7

    if-gt v0, v13, :cond_3

    move-object/from16 v23, v3

    move-object/from16 v26, v6

    move-object/from16 v24, v7

    move/from16 v25, v8

    const/4 v0, 0x0

    goto/16 :goto_7

    :cond_3
    sub-int v15, v9, v14

    mul-int v20, v15, v12

    sub-int v21, v0, v13

    mul-int v15, v20, v21

    move-object/from16 v23, v3

    const/4 v3, 0x4

    mul-int/2addr v15, v3

    invoke-static {v15}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v15

    move v3, v13

    :goto_4
    if-ge v3, v0, :cond_6

    move/from16 v17, v0

    move v0, v14

    :goto_5
    if-ge v0, v9, :cond_5

    move-object/from16 v24, v7

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->y:I

    sub-int v7, v3, v7

    move/from16 v25, v8

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->width:I

    mul-int/2addr v7, v8

    add-int/2addr v7, v0

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->x:I

    sub-int/2addr v7, v8

    aget-byte v7, v6, v7

    and-int/lit16 v7, v7, 0xff

    const/4 v8, 0x2

    if-ne v12, v8, :cond_4

    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;->palette:[B

    and-int/lit8 v18, v7, 0xf

    move-object/from16 v26, v6

    move/from16 v16, v9

    const/4 v6, 0x4

    mul-int/lit8 v9, v18, 0x4

    invoke-virtual {v15, v8, v9, v6}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;->palette:[B

    ushr-int/lit8 v7, v7, 0x4

    mul-int/2addr v7, v6

    invoke-virtual {v15, v8, v7, v6}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    goto :goto_6

    :cond_4
    move-object/from16 v26, v6

    move/from16 v16, v9

    const/4 v6, 0x4

    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;->palette:[B

    mul-int/lit8 v7, v7, 0x4

    invoke-virtual {v15, v8, v7, v6}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    :goto_6
    add-int/lit8 v0, v0, 0x1

    move/from16 v9, v16

    move-object/from16 v7, v24

    move/from16 v8, v25

    move-object/from16 v6, v26

    goto :goto_5

    :cond_5
    move-object/from16 v26, v6

    move-object/from16 v24, v7

    move/from16 v25, v8

    move/from16 v16, v9

    const/4 v6, 0x4

    add-int/lit8 v3, v3, 0x1

    move/from16 v0, v17

    move-object/from16 v6, v26

    goto :goto_4

    :cond_6
    move-object/from16 v26, v6

    move-object/from16 v24, v7

    move/from16 v25, v8

    const/4 v0, 0x0

    invoke-virtual {v15, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;

    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;->target:Ljava/lang/String;

    iget v7, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Binding;->x:I

    sub-int/2addr v14, v7

    mul-int v18, v14, v12

    move-object/from16 v16, v3

    move-object/from16 v17, v6

    move/from16 v19, v13

    move-object/from16 v22, v15

    invoke-direct/range {v16 .. v22}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;-><init>(Ljava/lang/String;IIIILjava/nio/ByteBuffer;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_7
    move-object/from16 v23, v3

    move-object/from16 v26, v6

    move-object/from16 v24, v7

    move/from16 v25, v8

    const/4 v0, 0x0

    :goto_7
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, p0

    move-object/from16 v3, v23

    move-object/from16 v7, v24

    move/from16 v8, v25

    move-object/from16 v6, v26

    goto/16 :goto_2

    .line 20
    :cond_8
    move-object/from16 v23, v3

    iget v0, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->index:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v3, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;->phase:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    move-object/from16 v0, p0

    move-object/from16 v3, v23

    goto/16 :goto_0

    .line 18
    :cond_9
    move-object/from16 v23, v3

    move-object/from16 v0, p0

    goto/16 :goto_0

    .line 21
    :cond_a
    return-object v2
.end method
