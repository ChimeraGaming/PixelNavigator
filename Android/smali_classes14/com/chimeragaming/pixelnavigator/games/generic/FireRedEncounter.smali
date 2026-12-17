.class public final Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;
.super Ljava/lang/Object;
.source "FireRedAssetCatalog.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J1\u0010\u0012\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0013\u001a\u00020\u00142\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0017\u001a\u00020\u0018H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\n\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;",
        "",
        "species",
        "",
        "minLevel",
        "maxLevel",
        "chance",
        "<init>",
        "(IIII)V",
        "getSpecies",
        "()I",
        "getMinLevel",
        "getMaxLevel",
        "getChance",
        "component1",
        "component2",
        "component3",
        "component4",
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
.field private final chance:I

.field private final maxLevel:I

.field private minChance:I

.field private final minLevel:I

.field private final species:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 0
    .param p1, "species"    # I
    .param p2, "minLevel"    # I
    .param p3, "maxLevel"    # I
    .param p4, "chance"    # I

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->species:I

    .line 50
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->minLevel:I

    .line 51
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->maxLevel:I

    .line 52
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->chance:I

    const/4 p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->minChance:I

    .line 48
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;IIIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->species:I

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->minLevel:I

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->maxLevel:I

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->chance:I

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->copy(IIII)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->species:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->minLevel:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->maxLevel:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->chance:I

    return v0
.end method

.method public final copy(IIII)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;-><init>(IIII)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->species:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->species:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->minLevel:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->minLevel:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->maxLevel:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->maxLevel:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->chance:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->chance:I

    if-eq v3, v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getChance()I
    .locals 1

    .line 52
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->chance:I

    return v0
.end method

.method public final getMinChance()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->minChance:I

    return v0
.end method

.method public final setMinChance(I)V
    .locals 0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->minChance:I

    return-void
.end method

.method public final getMaxLevel()I
    .locals 1

    .line 51
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->maxLevel:I

    return v0
.end method

.method public final getMinLevel()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->minLevel:I

    return v0
.end method

.method public final getSpecies()I
    .locals 1

    .line 49
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->species:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->species:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->minLevel:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->maxLevel:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->chance:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->species:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->minLevel:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->maxLevel:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->chance:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "FireRedEncounter(species="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", minLevel="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
