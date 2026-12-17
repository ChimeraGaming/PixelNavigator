.class public final Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;
.super Ljava/lang/Object;
.source "NationalDexCatalog.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0016\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001BC\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003JE\u0010\u0018\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0019\u001a\u00020\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001c\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001d\u001a\u00020\u001eH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000cR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000cR\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000c\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;",
        "",
        "hp",
        "",
        "attack",
        "defense",
        "spAttack",
        "spDefense",
        "speed",
        "<init>",
        "(IIIIII)V",
        "getHp",
        "()I",
        "getAttack",
        "getDefense",
        "getSpAttack",
        "getSpDefense",
        "getSpeed",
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
.field private final attack:I

.field private final defense:I

.field private final hp:I

.field private final spAttack:I

.field private final spDefense:I

.field private final speed:I


# direct methods
.method public constructor <init>()V
    .locals 9

    const/16 v7, 0x3f

    const/4 v8, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;-><init>(IIIIIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(IIIIII)V
    .locals 0
    .param p1, "hp"    # I
    .param p2, "attack"    # I
    .param p3, "defense"    # I
    .param p4, "spAttack"    # I
    .param p5, "spDefense"    # I
    .param p6, "speed"    # I

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->hp:I

    .line 35
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->attack:I

    .line 36
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->defense:I

    .line 37
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->spAttack:I

    .line 38
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->spDefense:I

    .line 39
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->speed:I

    .line 33
    return-void
.end method

.method public synthetic constructor <init>(IIIIIIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 5

    .line 33
    and-int/lit8 p8, p7, 0x1

    const/4 v0, 0x0

    if-eqz p8, :cond_0

    .line 34
    move p8, v0

    goto :goto_0

    .line 33
    :cond_0
    move p8, p1

    :goto_0
    and-int/lit8 p1, p7, 0x2

    if-eqz p1, :cond_1

    .line 35
    move v1, v0

    goto :goto_1

    .line 33
    :cond_1
    move v1, p2

    :goto_1
    and-int/lit8 p1, p7, 0x4

    if-eqz p1, :cond_2

    .line 36
    move v2, v0

    goto :goto_2

    .line 33
    :cond_2
    move v2, p3

    :goto_2
    and-int/lit8 p1, p7, 0x8

    if-eqz p1, :cond_3

    .line 37
    move v3, v0

    goto :goto_3

    .line 33
    :cond_3
    move v3, p4

    :goto_3
    and-int/lit8 p1, p7, 0x10

    if-eqz p1, :cond_4

    .line 38
    move v4, v0

    goto :goto_4

    .line 33
    :cond_4
    move v4, p5

    :goto_4
    and-int/lit8 p1, p7, 0x20

    if-eqz p1, :cond_5

    .line 39
    move p7, v0

    goto :goto_5

    .line 33
    :cond_5
    move p7, p6

    :goto_5
    move-object p1, p0

    move p2, p8

    move p3, v1

    move p4, v2

    move p5, v3

    move p6, v4

    invoke-direct/range {p1 .. p7}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;-><init>(IIIIII)V

    .line 40
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;IIIIIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->hp:I

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->attack:I

    :cond_1
    move p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->defense:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->spAttack:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->spDefense:I

    :cond_4
    move v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget p6, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->speed:I

    :cond_5
    move v3, p6

    move-object p2, p0

    move p3, p1

    move p4, p8

    move p5, v0

    move p6, v1

    move p7, v2

    move p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->copy(IIIIII)Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->hp:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->attack:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->defense:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->spAttack:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->spDefense:I

    return v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->speed:I

    return v0
.end method

.method public final copy(IIIIII)Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;
    .locals 8

    new-instance v7, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;

    move-object v0, v7

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;-><init>(IIIIII)V

    return-object v7
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->hp:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->hp:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->attack:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->attack:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->defense:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->defense:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->spAttack:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->spAttack:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->spDefense:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->spDefense:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->speed:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->speed:I

    if-eq v3, v1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getAttack()I
    .locals 1

    .line 35
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->attack:I

    return v0
.end method

.method public final getDefense()I
    .locals 1

    .line 36
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->defense:I

    return v0
.end method

.method public final getHp()I
    .locals 1

    .line 34
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->hp:I

    return v0
.end method

.method public final getSpAttack()I
    .locals 1

    .line 37
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->spAttack:I

    return v0
.end method

.method public final getSpDefense()I
    .locals 1

    .line 38
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->spDefense:I

    return v0
.end method

.method public final getSpeed()I
    .locals 1

    .line 39
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->speed:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->hp:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->attack:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->defense:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->spAttack:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->spDefense:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->speed:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->hp:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->attack:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->defense:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->spAttack:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->spDefense:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexStats;->speed:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "NationalDexStats(hp="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", attack="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", defense="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", spAttack="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", spDefense="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", speed="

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
