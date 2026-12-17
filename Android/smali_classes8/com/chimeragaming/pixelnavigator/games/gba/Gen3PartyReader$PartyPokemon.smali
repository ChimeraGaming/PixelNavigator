.class public final Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
.super Ljava/lang/Object;
.source "Gen3PartyReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PartyPokemon"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u000c\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000b\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000c\u001a\u00020\u0005H\u00c6\u0003J\u001d\u0010\r\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u000e\u001a\u00020\u00052\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0010\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0011\u001a\u00020\u0012H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\n\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
        "",
        "speciesId",
        "",
        "isShiny",
        "",
        "<init>",
        "(IZ)V",
        "getSpeciesId",
        "()I",
        "()Z",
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
.field private final isShiny:Z

.field private final speciesId:I

.field public nickname:Ljava/lang/String;

.field public egg:Z

# Read-only Monomyth snapshot used to choose the coat palette.
.field public nativeRecord:[B


# direct methods
.method public constructor <init>(IZ)V
    .locals 0
    .param p1, "speciesId"    # I
    .param p2, "isShiny"    # Z

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->speciesId:I

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;IZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->speciesId:I

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny:Z

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->copy(IZ)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->speciesId:I

    return v0
.end method

.method public final component2()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny:Z

    return v0
.end method

.method public final copy(IZ)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    invoke-direct {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;-><init>(IZ)V

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->egg:Z
    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->egg:Z
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->nickname:Ljava/lang/String;
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->nickname:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->nativeRecord:[B
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->nativeRecord:[B

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->nativeRecord:[B
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->nativeRecord:[B
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z
    move-result v3
    if-nez v3, :native_record_equal
    return v2
    :native_record_equal

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->speciesId:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->speciesId:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny:Z

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny:Z

    if-eq v3, v1, :cond_3

    return v2

    :cond_3
    move-object v1, p1
    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->egg:Z
    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->egg:Z
    if-eq v3, v1, :egg_equal
    return v2
    :egg_equal
    return v0
.end method

.method public final getSpeciesId()I
    .locals 1

    .line 25
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->speciesId:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->speciesId:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->egg:Z
    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I
    move-result v2
    add-int/2addr v1, v2

    return v1
.end method

.method public final isShiny()Z
    .locals 1

    .line 25
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->speciesId:I

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny:Z

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PartyPokemon(speciesId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", isShiny="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getNickname()Ljava/lang/String;
    .locals 1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->nickname:Ljava/lang/String;
    return-object v0
.end method
