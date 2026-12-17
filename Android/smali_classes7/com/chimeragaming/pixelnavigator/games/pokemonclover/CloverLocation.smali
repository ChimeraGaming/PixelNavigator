.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
.super Ljava/lang/Object;
.source "CloverLocation.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0016\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0010JB\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0018J\u0013\u0010\u0019\u001a\u00020\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001c\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001d\u001a\u00020\u001eH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000bR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u0011\u001a\u0004\u0008\u000f\u0010\u0010\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
        "",
        "x",
        "",
        "y",
        "mapGroup",
        "mapNumber",
        "mapLayoutId",
        "<init>",
        "(IIIILjava/lang/Integer;)V",
        "getX",
        "()I",
        "getY",
        "getMapGroup",
        "getMapNumber",
        "getMapLayoutId",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "(IIIILjava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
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

.field private final mapLayoutId:Ljava/lang/Integer;

.field private final mapNumber:I

.field private final x:I

.field private final y:I


# direct methods
.method public constructor <init>(IIIILjava/lang/Integer;)V
    .locals 0
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "mapGroup"    # I
    .param p4, "mapNumber"    # I
    .param p5, "mapLayoutId"    # Ljava/lang/Integer;

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->x:I

    .line 5
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->y:I

    .line 6
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapGroup:I

    .line 7
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapNumber:I

    .line 8
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapLayoutId:Ljava/lang/Integer;

    .line 3
    return-void
.end method

.method public synthetic constructor <init>(IIIILjava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 6

    .line 3
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    .line 8
    const/4 p5, 0x0

    move-object v5, p5

    goto :goto_0

    .line 3
    :cond_0
    move-object v5, p5

    :goto_0
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;-><init>(IIIILjava/lang/Integer;)V

    .line 9
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;IIIILjava/lang/Integer;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->x:I

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->y:I

    :cond_1
    move p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapGroup:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapNumber:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapLayoutId:Ljava/lang/Integer;

    :cond_4
    move-object v2, p5

    move-object p2, p0

    move p3, p1

    move p4, p7

    move p5, v0

    move p6, v1

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->copy(IIIILjava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->x:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->y:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapGroup:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapNumber:I

    return v0
.end method

.method public final component5()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapLayoutId:Ljava/lang/Integer;

    return-object v0
.end method

.method public final copy(IIIILjava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .locals 7

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    move-object v0, v6

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;-><init>(IIIILjava/lang/Integer;)V

    return-object v6
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->x:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->x:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->y:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->y:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapGroup:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapGroup:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapNumber:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapNumber:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapLayoutId:Ljava/lang/Integer;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapLayoutId:Ljava/lang/Integer;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getMapGroup()I
    .locals 1

    .line 6
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapGroup:I

    return v0
.end method

.method public final getMapLayoutId()Ljava/lang/Integer;
    .locals 1

    .line 8
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapLayoutId:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getMapNumber()I
    .locals 1

    .line 7
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapNumber:I

    return v0
.end method

.method public final getX()I
    .locals 1

    .line 4
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->x:I

    return v0
.end method

.method public final getY()I
    .locals 1

    .line 5
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->y:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->x:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->y:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapGroup:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapNumber:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapLayoutId:Ljava/lang/Integer;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapLayoutId:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->x:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->y:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapGroup:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapNumber:I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->mapLayoutId:Ljava/lang/Integer;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "CloverLocation(x="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", y="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mapGroup="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mapNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mapLayoutId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
