.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
.super Ljava/lang/Object;
.source "SoulGoldLocation.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000f\n\u0002\u0010\u000e\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0086\u0008\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0018\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\u0003H\u00c6\u0003JE\u0010\u001e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u001f\u001a\u00020 2\u0008\u0010!\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\"\u001a\u00020\u0003H\u00d6\u0001J\t\u0010#\u001a\u00020\u0013H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000cR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000cR\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000cR\u0011\u0010\u0012\u001a\u00020\u00138F\u00a2\u0006\u0006\u001a\u0004\u0008\u0014\u0010\u0015R\u0011\u0010\u0016\u001a\u00020\u00138F\u00a2\u0006\u0006\u001a\u0004\u0008\u0017\u0010\u0015\u00a8\u0006$"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;",
        "",
        "x",
        "",
        "y",
        "mapGroup",
        "mapNumber",
        "layoutId",
        "layoutRomOffset",
        "<init>",
        "(IIIIII)V",
        "getX",
        "()I",
        "getY",
        "getMapGroup",
        "getMapNumber",
        "getLayoutId",
        "getLayoutRomOffset",
        "assetKey",
        "",
        "getAssetKey",
        "()Ljava/lang/String;",
        "mapAssetKey",
        "getMapAssetKey",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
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
.field private final layoutId:I

.field private final layoutRomOffset:I

.field private final mapGroup:I

.field private final mapNumber:I

.field private final x:I

.field private final y:I


# direct methods
.method public constructor <init>(IIIIII)V
    .locals 0
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "mapGroup"    # I
    .param p4, "mapNumber"    # I
    .param p5, "layoutId"    # I
    .param p6, "layoutRomOffset"    # I

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->x:I

    .line 5
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->y:I

    .line 6
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapGroup:I

    .line 7
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapNumber:I

    .line 8
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutId:I

    .line 9
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutRomOffset:I

    .line 3
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;IIIIIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->x:I

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->y:I

    :cond_1
    move p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapGroup:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapNumber:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutId:I

    :cond_4
    move v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget p6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutRomOffset:I

    :cond_5
    move v3, p6

    move-object p2, p0

    move p3, p1

    move p4, p8

    move p5, v0

    move p6, v1

    move p7, v2

    move p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->copy(IIIIII)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->x:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->y:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapGroup:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapNumber:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutId:I

    return v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutRomOffset:I

    return v0
.end method

.method public final copy(IIIIII)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .locals 8

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    move-object v0, v7

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;-><init>(IIIIII)V

    return-object v7
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->x:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->x:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->y:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->y:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapGroup:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapGroup:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapNumber:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapNumber:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutId:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutId:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutRomOffset:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutRomOffset:I

    if-eq v3, v1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getAssetKey()Ljava/lang/String;
    .locals 3

    .line 12
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapGroup:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapNumber:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getLayoutId()I
    .locals 1

    .line 8
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutId:I

    return v0
.end method

.method public final getLayoutRomOffset()I
    .locals 1

    .line 9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutRomOffset:I

    return v0
.end method

.method public final getMapAssetKey()Ljava/lang/String;
    .locals 4

    .line 15
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutId:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutRomOffset:I

    const/16 v3, 0x10

    invoke-static {v3}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getMapGroup()I
    .locals 1

    .line 6
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapGroup:I

    return v0
.end method

.method public final getMapNumber()I
    .locals 1

    .line 7
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapNumber:I

    return v0
.end method

.method public final getX()I
    .locals 1

    .line 4
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->x:I

    return v0
.end method

.method public final getY()I
    .locals 1

    .line 5
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->y:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->x:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->y:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapGroup:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapNumber:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutId:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutRomOffset:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->x:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->y:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapGroup:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->mapNumber:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutId:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->layoutRomOffset:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "SoulGoldLocation(x="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", y="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    const-string v1, ", layoutId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", layoutRomOffset="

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
