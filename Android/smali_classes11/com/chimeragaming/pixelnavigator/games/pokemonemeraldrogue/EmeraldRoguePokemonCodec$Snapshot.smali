.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;
.super Ljava/lang/Object;
.source "EmeraldRoguePokemonCodec.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0012\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0005H\u00c6\u0003J1\u0010\u0013\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0014\u001a\u00020\u00052\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0017\u001a\u00020\u0018H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000bR\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000c\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;",
        "",
        "speciesId",
        "",
        "isShiny",
        "",
        "level",
        "hasMaxIvs",
        "<init>",
        "(IZIZ)V",
        "getSpeciesId",
        "()I",
        "()Z",
        "getLevel",
        "getHasMaxIvs",
        "component1",
        "component2",
        "component3",
        "component4",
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
.field private final hasMaxIvs:Z

.field private final isShiny:Z

.field private final level:I

.field private final speciesId:I


# direct methods
.method public constructor <init>(IZIZ)V
    .locals 0
    .param p1, "speciesId"    # I
    .param p2, "isShiny"    # Z
    .param p3, "level"    # I
    .param p4, "hasMaxIvs"    # Z

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->speciesId:I

    .line 7
    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->isShiny:Z

    .line 8
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->level:I

    .line 9
    iput-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->hasMaxIvs:Z

    .line 5
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;IZIZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->speciesId:I

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->isShiny:Z

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->level:I

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->hasMaxIvs:Z

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->copy(IZIZ)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->speciesId:I

    return v0
.end method

.method public final component2()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->isShiny:Z

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->level:I

    return v0
.end method

.method public final component4()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->hasMaxIvs:Z

    return v0
.end method

.method public final copy(IZIZ)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;-><init>(IZIZ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->speciesId:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->speciesId:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->isShiny:Z

    iget-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->isShiny:Z

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->level:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->level:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->hasMaxIvs:Z

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->hasMaxIvs:Z

    if-eq v3, v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getHasMaxIvs()Z
    .locals 1

    .line 9
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->hasMaxIvs:Z

    return v0
.end method

.method public final getLevel()I
    .locals 1

    .line 8
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->level:I

    return v0
.end method

.method public final getSpeciesId()I
    .locals 1

    .line 6
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->speciesId:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->speciesId:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->isShiny:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->level:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->hasMaxIvs:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public final isShiny()Z
    .locals 1

    .line 7
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->isShiny:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->speciesId:I

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->isShiny:Z

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->level:I

    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->hasMaxIvs:Z

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Snapshot(speciesId="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", isShiny="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", level="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hasMaxIvs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
