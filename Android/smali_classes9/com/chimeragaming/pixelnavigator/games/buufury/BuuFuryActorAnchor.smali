.class final Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;
.super Ljava/lang/Object;
.source "BuuFuryLiveSpriteReader.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0017\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B?\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u0012\u0006\u0010\t\u001a\u00020\u0007\u0012\u0006\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\u000bH\u00c6\u0003JO\u0010\u001e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00072\u0008\u0008\u0002\u0010\t\u001a\u00020\u00072\u0008\u0008\u0002\u0010\n\u001a\u00020\u000bH\u00c6\u0001J\u0013\u0010\u001f\u001a\u00020\u000b2\u0008\u0010 \u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010!\u001a\u00020\u0007H\u00d6\u0001J\t\u0010\"\u001a\u00020#H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000fR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0013R\u0011\u0010\t\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0013R\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u0016\u00a8\u0006$"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;",
        "",
        "pointer",
        "",
        "frameKey",
        "graphicsBuffer",
        "graphicsSize",
        "",
        "mapX",
        "mapY",
        "isPlayer",
        "",
        "<init>",
        "(JJJIIIZ)V",
        "getPointer",
        "()J",
        "getFrameKey",
        "getGraphicsBuffer",
        "getGraphicsSize",
        "()I",
        "getMapX",
        "getMapY",
        "()Z",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "copy",
        "equals",
        "other",
        "hashCode",
        "toString",
        "",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final frameKey:J

.field private final graphicsBuffer:J

.field private final graphicsSize:I

.field private final isPlayer:Z

.field private final mapX:I

.field private final mapY:I

.field private final pointer:J


# direct methods
.method public constructor <init>(JJJIIIZ)V
    .locals 0
    .param p1, "pointer"    # J
    .param p3, "frameKey"    # J
    .param p5, "graphicsBuffer"    # J
    .param p7, "graphicsSize"    # I
    .param p8, "mapX"    # I
    .param p9, "mapY"    # I
    .param p10, "isPlayer"    # Z

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->pointer:J

    .line 20
    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->frameKey:J

    .line 21
    iput-wide p5, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->graphicsBuffer:J

    .line 22
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->graphicsSize:I

    .line 23
    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->mapX:I

    .line 24
    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->mapY:I

    .line 25
    iput-boolean p10, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->isPlayer:Z

    .line 18
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;JJJIIIZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;
    .locals 11

    move-object v0, p0

    and-int/lit8 v1, p11, 0x1

    if-eqz v1, :cond_0

    iget-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->pointer:J

    goto :goto_0

    :cond_0
    move-wide v1, p1

    :goto_0
    and-int/lit8 v3, p11, 0x2

    if-eqz v3, :cond_1

    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->frameKey:J

    goto :goto_1

    :cond_1
    move-wide v3, p3

    :goto_1
    and-int/lit8 v5, p11, 0x4

    if-eqz v5, :cond_2

    iget-wide v5, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->graphicsBuffer:J

    goto :goto_2

    :cond_2
    move-wide/from16 v5, p5

    :goto_2
    and-int/lit8 v7, p11, 0x8

    if-eqz v7, :cond_3

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->graphicsSize:I

    goto :goto_3

    :cond_3
    move/from16 v7, p7

    :goto_3
    and-int/lit8 v8, p11, 0x10

    if-eqz v8, :cond_4

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->mapX:I

    goto :goto_4

    :cond_4
    move/from16 v8, p8

    :goto_4
    and-int/lit8 v9, p11, 0x20

    if-eqz v9, :cond_5

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->mapY:I

    goto :goto_5

    :cond_5
    move/from16 v9, p9

    :goto_5
    and-int/lit8 v10, p11, 0x40

    if-eqz v10, :cond_6

    iget-boolean v10, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->isPlayer:Z

    goto :goto_6

    :cond_6
    move/from16 v10, p10

    :goto_6
    move-wide p1, v1

    move-wide p3, v3

    move-wide/from16 p5, v5

    move/from16 p7, v7

    move/from16 p8, v8

    move/from16 p9, v9

    move/from16 p10, v10

    invoke-virtual/range {p0 .. p10}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->copy(JJJIIIZ)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->pointer:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->frameKey:J

    return-wide v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->graphicsBuffer:J

    return-wide v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->graphicsSize:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->mapX:I

    return v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->mapY:I

    return v0
.end method

.method public final component7()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->isPlayer:Z

    return v0
.end method

.method public final copy(JJJIIIZ)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;
    .locals 12

    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;

    move-object v0, v11

    move-wide v1, p1

    move-wide v3, p3

    move-wide/from16 v5, p5

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;-><init>(JJJIIIZ)V

    return-object v11
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->pointer:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->pointer:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->frameKey:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->frameKey:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->graphicsBuffer:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->graphicsBuffer:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->graphicsSize:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->graphicsSize:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->mapX:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->mapX:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->mapY:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->mapY:I

    if-eq v3, v4, :cond_7

    return v2

    :cond_7
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->isPlayer:Z

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->isPlayer:Z

    if-eq v3, v1, :cond_8

    return v2

    :cond_8
    return v0
.end method

.method public final getFrameKey()J
    .locals 2

    .line 20
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->frameKey:J

    return-wide v0
.end method

.method public final getGraphicsBuffer()J
    .locals 2

    .line 21
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->graphicsBuffer:J

    return-wide v0
.end method

.method public final getGraphicsSize()I
    .locals 1

    .line 22
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->graphicsSize:I

    return v0
.end method

.method public final getMapX()I
    .locals 1

    .line 23
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->mapX:I

    return v0
.end method

.method public final getMapY()I
    .locals 1

    .line 24
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->mapY:I

    return v0
.end method

.method public final getPointer()J
    .locals 2

    .line 19
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->pointer:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 4

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->pointer:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->frameKey:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->graphicsBuffer:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->graphicsSize:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->mapX:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->mapY:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->isPlayer:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public final isPlayer()Z
    .locals 1

    .line 25
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->isPlayer:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 12

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->pointer:J

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->frameKey:J

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->graphicsBuffer:J

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->graphicsSize:I

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->mapX:I

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->mapY:I

    iget-boolean v9, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->isPlayer:Z

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "BuuFuryActorAnchor(pointer="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", frameKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", graphicsBuffer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", graphicsSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mapX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mapY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isPlayer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
