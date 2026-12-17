.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;
.super Ljava/lang/Object;
.source "SoulGoldEncounterCatalog.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0013\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0008H\u00c6\u0003J;\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008H\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00082\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001a\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000cR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;",
        "",
        "species",
        "",
        "minLevel",
        "maxLevel",
        "chance",
        "caught",
        "",
        "<init>",
        "(IIIIZ)V",
        "getSpecies",
        "()I",
        "getMinLevel",
        "getMaxLevel",
        "getChance",
        "getCaught",
        "()Z",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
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
.field private final caught:Z

.field private final chance:I

.field private final maxLevel:I

.field private final minLevel:I

.field private final species:I


# direct methods
.method public constructor <init>(IIIIZ)V
    .locals 0
    .param p1, "species"    # I
    .param p2, "minLevel"    # I
    .param p3, "maxLevel"    # I
    .param p4, "chance"    # I
    .param p5, "caught"    # Z

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->species:I

    .line 10
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->minLevel:I

    .line 11
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->maxLevel:I

    .line 12
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->chance:I

    .line 13
    iput-boolean p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->caught:Z

    .line 8
    return-void
.end method

.method public synthetic constructor <init>(IIIIZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 6

    .line 8
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    .line 13
    const/4 p5, 0x0

    move v5, p5

    goto :goto_0

    .line 8
    :cond_0
    move v5, p5

    :goto_0
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;-><init>(IIIIZ)V

    .line 14
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;IIIIZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->species:I

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->minLevel:I

    :cond_1
    move p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->maxLevel:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->chance:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget-boolean p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->caught:Z

    :cond_4
    move v2, p5

    move-object p2, p0

    move p3, p1

    move p4, p7

    move p5, v0

    move p6, v1

    move p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->copy(IIIIZ)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->species:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->minLevel:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->maxLevel:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->chance:I

    return v0
.end method

.method public final component5()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->caught:Z

    return v0
.end method

.method public final copy(IIIIZ)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;
    .locals 7

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;

    move-object v0, v6

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;-><init>(IIIIZ)V

    return-object v6
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->species:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->species:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->minLevel:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->minLevel:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->maxLevel:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->maxLevel:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->chance:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->chance:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->caught:Z

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->caught:Z

    if-eq v3, v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getCaught()Z
    .locals 1

    .line 13
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->caught:Z

    return v0
.end method

.method public final getChance()I
    .locals 1

    .line 12
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->chance:I

    return v0
.end method

.method public final getMaxLevel()I
    .locals 1

    .line 11
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->maxLevel:I

    return v0
.end method

.method public final getMinLevel()I
    .locals 1

    .line 10
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->minLevel:I

    return v0
.end method

.method public final getSpecies()I
    .locals 1

    .line 9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->species:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->species:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->minLevel:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->maxLevel:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->chance:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->caught:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->species:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->minLevel:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->maxLevel:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->chance:I

    iget-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->caught:Z

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SoulGoldEncounter(species="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", minLevel="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", chance="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", caught="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
