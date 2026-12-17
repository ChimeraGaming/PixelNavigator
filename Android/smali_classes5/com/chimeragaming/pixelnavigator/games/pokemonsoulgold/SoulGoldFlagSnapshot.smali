.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;
.super Ljava/lang/Object;
.source "SoulGoldFlagReader.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tJ\t\u0010\n\u001a\u00020\u0003H\u00c2\u0003J\u0013\u0010\u000b\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u000c\u001a\u00020\u00072\u0008\u0010\r\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000e\u001a\u00020\tH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;",
        "",
        "bytes",
        "",
        "<init>",
        "([B)V",
        "isSet",
        "",
        "flag",
        "",
        "component1",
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
.field private final bytes:[B


# direct methods
.method public constructor <init>([B)V
    .locals 1
    .param p1, "bytes"    # [B

    const-string v0, "bytes"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;->bytes:[B

    return-void
.end method

.method private final component1()[B
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;->bytes:[B

    return-object v0
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;[BILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;->bytes:[B

    :cond_0
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;->copy([B)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final copy([B)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;
    .locals 1

    const-string v0, "bytes"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;-><init>([B)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;->bytes:[B

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;->bytes:[B

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;->bytes:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0
.end method

.method public final isSet(I)Z
    .locals 5
    .param p1, "flag"    # I

    .line 7
    const/4 v0, 0x0

    if-gtz p1, :cond_0

    return v0

    .line 8
    :cond_0
    div-int/lit8 v1, p1, 0x8

    .line 9
    .local v1, "index":I
    const/4 v2, 0x1

    if-ltz v1, :cond_1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;->bytes:[B

    array-length v3, v3

    if-ge v1, v3, :cond_1

    move v3, v2

    goto :goto_0

    :cond_1
    move v3, v0

    :goto_0
    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;->bytes:[B

    aget-byte v3, v3, v1

    rem-int/lit8 v4, p1, 0x8

    shl-int v4, v2, v4

    and-int/2addr v3, v4

    if-eqz v3, :cond_2

    move v0, v2

    :cond_2
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;->bytes:[B

    invoke-static {v0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SoulGoldFlagSnapshot(bytes="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
