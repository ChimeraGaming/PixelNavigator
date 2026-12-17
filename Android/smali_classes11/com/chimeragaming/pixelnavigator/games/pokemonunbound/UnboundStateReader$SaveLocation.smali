.class final Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;
.super Ljava/lang/Object;
.source "UnboundStateReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SaveLocation"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0013\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0005H\u00c6\u0003J;\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u001dH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000eR\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000e\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;",
        "",
        "pointer",
        "",
        "x",
        "",
        "y",
        "mapGroup",
        "mapNumber",
        "<init>",
        "(JIIII)V",
        "getPointer",
        "()J",
        "getX",
        "()I",
        "getY",
        "getMapGroup",
        "getMapNumber",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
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
.field private final mapGroup:I

.field private final mapNumber:I

.field private final pointer:J

.field private final x:I

.field private final y:I


# direct methods
.method public constructor <init>(JIIII)V
    .locals 0
    .param p1, "pointer"    # J
    .param p3, "x"    # I
    .param p4, "y"    # I
    .param p5, "mapGroup"    # I
    .param p6, "mapNumber"    # I

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->pointer:J

    .line 103
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->x:I

    .line 104
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->y:I

    .line 105
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->mapGroup:I

    .line 106
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->mapNumber:I

    .line 101
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;JIIIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;
    .locals 7

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->pointer:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p7, 0x2

    if-eqz p1, :cond_1

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->x:I

    :cond_1
    move v3, p3

    and-int/lit8 p1, p7, 0x4

    if-eqz p1, :cond_2

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->y:I

    :cond_2
    move v4, p4

    and-int/lit8 p1, p7, 0x8

    if-eqz p1, :cond_3

    iget p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->mapGroup:I

    :cond_3
    move v5, p5

    and-int/lit8 p1, p7, 0x10

    if-eqz p1, :cond_4

    iget p6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->mapNumber:I

    :cond_4
    move v6, p6

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->copy(JIIII)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->pointer:J

    return-wide v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->x:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->y:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->mapGroup:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->mapNumber:I

    return v0
.end method

.method public final copy(JIIII)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;
    .locals 8

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;

    move-object v0, v7

    move-wide v1, p1

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;-><init>(JIIII)V

    return-object v7
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->pointer:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->pointer:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->x:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->x:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->y:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->y:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->mapGroup:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->mapGroup:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->mapNumber:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->mapNumber:I

    if-eq v3, v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getMapGroup()I
    .locals 1

    .line 105
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->mapGroup:I

    return v0
.end method

.method public final getMapNumber()I
    .locals 1

    .line 106
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->mapNumber:I

    return v0
.end method

.method public final getPointer()J
    .locals 2

    .line 102
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->pointer:J

    return-wide v0
.end method

.method public final getX()I
    .locals 1

    .line 103
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->x:I

    return v0
.end method

.method public final getY()I
    .locals 1

    .line 104
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->y:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->pointer:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->x:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->y:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->mapGroup:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->mapNumber:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->pointer:J

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->x:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->y:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->mapGroup:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->mapNumber:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "SaveLocation(pointer="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", x="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mapGroup="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mapNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
