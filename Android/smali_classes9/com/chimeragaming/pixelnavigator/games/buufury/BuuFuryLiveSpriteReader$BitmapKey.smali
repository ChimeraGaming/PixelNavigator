.class final Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;
.super Ljava/lang/Object;
.source "BuuFuryLiveSpriteReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BitmapKey"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0005H\u00c6\u0003J\'\u0010\u0011\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u0016\u001a\u00020\u0017H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000c\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;",
        "",
        "frame",
        "",
        "paletteHash",
        "",
        "graphicsHash",
        "<init>",
        "(JII)V",
        "getFrame",
        "()J",
        "getPaletteHash",
        "()I",
        "getGraphicsHash",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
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
.field private final frame:J

.field private final graphicsHash:I

.field private final paletteHash:I


# direct methods
.method public constructor <init>(JII)V
    .locals 0
    .param p1, "frame"    # J
    .param p3, "paletteHash"    # I
    .param p4, "graphicsHash"    # I

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->frame:J

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->paletteHash:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->graphicsHash:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;JIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->frame:J

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->paletteHash:I

    :cond_1
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_2

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->graphicsHash:I

    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->copy(JII)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->frame:J

    return-wide v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->paletteHash:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->graphicsHash:I

    return v0
.end method

.method public final copy(JII)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;-><init>(JII)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->frame:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->frame:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->paletteHash:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->paletteHash:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->graphicsHash:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->graphicsHash:I

    if-eq v3, v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getFrame()J
    .locals 2

    .line 53
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->frame:J

    return-wide v0
.end method

.method public final getGraphicsHash()I
    .locals 1

    .line 53
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->graphicsHash:I

    return v0
.end method

.method public final getPaletteHash()I
    .locals 1

    .line 53
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->paletteHash:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->frame:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->paletteHash:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->graphicsHash:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->frame:J

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->paletteHash:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;->graphicsHash:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "BitmapKey(frame="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", paletteHash="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", graphicsHash="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
