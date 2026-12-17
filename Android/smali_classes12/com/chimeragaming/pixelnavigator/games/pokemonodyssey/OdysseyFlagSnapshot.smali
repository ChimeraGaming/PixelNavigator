.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;
.super Ljava/lang/Object;
.source "OdysseyFlagReader.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0007\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u000e\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nJ\t\u0010\u000b\u001a\u00020\u0003H\u00c2\u0003J\t\u0010\u000c\u001a\u00020\u0003H\u00c2\u0003J\u001d\u0010\r\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u000e\u001a\u00020\u00082\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0010\u001a\u00020\nH\u00d6\u0001J\t\u0010\u0011\u001a\u00020\u0012H\u00d6\u0001R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;",
        "",
        "standard",
        "",
        "expanded",
        "<init>",
        "([B[B)V",
        "isSet",
        "",
        "flag",
        "",
        "component1",
        "component2",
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
.field private final expanded:[B

.field private final standard:[B


# direct methods
.method public constructor <init>([B[B)V
    .locals 1
    .param p1, "standard"    # [B
    .param p2, "expanded"    # [B

    const-string v0, "standard"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "expanded"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->standard:[B

    .line 7
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->expanded:[B

    .line 5
    return-void
.end method

.method private final component1()[B
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->standard:[B

    return-object v0
.end method

.method private final component2()[B
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->expanded:[B

    return-object v0
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;[B[BILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->standard:[B

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->expanded:[B

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->copy([B[B)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final copy([B[B)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;
    .locals 1

    const-string v0, "standard"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "expanded"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;

    invoke-direct {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;-><init>([B[B)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->standard:[B

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->standard:[B

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->expanded:[B

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->expanded:[B

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->standard:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->expanded:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public final isSet(I)Z
    .locals 7
    .param p1, "flag"    # I

    .line 10
    const/4 v0, 0x0

    if-gtz p1, :cond_0

    return v0

    .line 11
    :cond_0
    const/16 v1, 0x900

    const/4 v2, 0x1

    if-gt v1, p1, :cond_1

    const/16 v1, 0x1900

    if-ge p1, v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    if-eqz v1, :cond_2

    .line 12
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->expanded:[B

    add-int/lit16 v3, p1, -0x900

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    goto :goto_1

    .line 14
    :cond_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->standard:[B

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 11
    :goto_1
    invoke-virtual {v1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .local v3, "bytes":[B
    invoke-virtual {v1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 16
    .local v1, "normalized":I
    div-int/lit8 v4, v1, 0x8

    .line 17
    .local v4, "index":I
    if-ltz v4, :cond_3

    array-length v5, v3

    if-ge v4, v5, :cond_3

    move v5, v2

    goto :goto_2

    :cond_3
    move v5, v0

    :goto_2
    if-eqz v5, :cond_4

    aget-byte v5, v3, v4

    rem-int/lit8 v6, v1, 0x8

    shl-int v6, v2, v6

    and-int/2addr v5, v6

    if-eqz v5, :cond_4

    move v0, v2

    :cond_4
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->standard:[B

    invoke-static {v0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->expanded:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OdysseyFlagSnapshot(standard="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", expanded="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
