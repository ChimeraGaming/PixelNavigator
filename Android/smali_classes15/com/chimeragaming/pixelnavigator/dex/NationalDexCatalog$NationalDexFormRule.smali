.class final Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;
.super Ljava/lang/Object;
.source "NationalDexCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NationalDexFormRule"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0012\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0006H\u00c6\u0003J;\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0006H\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u0006H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000cR\u0011\u0010\u0008\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000f\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;",
        "",
        "speciesId",
        "",
        "nationalDex",
        "name",
        "",
        "baseSpeciesId",
        "method",
        "<init>",
        "(IILjava/lang/String;ILjava/lang/String;)V",
        "getSpeciesId",
        "()I",
        "getNationalDex",
        "getName",
        "()Ljava/lang/String;",
        "getBaseSpeciesId",
        "getMethod",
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
.field private final baseSpeciesId:I

.field private final method:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final nationalDex:I

.field private final speciesId:I


# direct methods
.method public constructor <init>(IILjava/lang/String;ILjava/lang/String;)V
    .locals 1
    .param p1, "speciesId"    # I
    .param p2, "nationalDex"    # I
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "baseSpeciesId"    # I
    .param p5, "method"    # Ljava/lang/String;

    const-string v0, "name"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "method"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 389
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 390
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->speciesId:I

    .line 391
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->nationalDex:I

    .line 392
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->name:Ljava/lang/String;

    .line 393
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->baseSpeciesId:I

    .line 394
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->method:Ljava/lang/String;

    .line 389
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;IILjava/lang/String;ILjava/lang/String;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->speciesId:I

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->nationalDex:I

    :cond_1
    move p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->name:Ljava/lang/String;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->baseSpeciesId:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->method:Ljava/lang/String;

    :cond_4
    move-object v2, p5

    move-object p2, p0

    move p3, p1

    move p4, p7

    move-object p5, v0

    move p6, v1

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->copy(IILjava/lang/String;ILjava/lang/String;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->speciesId:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->nationalDex:I

    return v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->baseSpeciesId:I

    return v0
.end method

.method public final component5()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->method:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(IILjava/lang/String;ILjava/lang/String;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;
    .locals 7

    const-string v0, "name"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "method"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;

    move-object v1, v0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;-><init>(IILjava/lang/String;ILjava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->speciesId:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->speciesId:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->nationalDex:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->nationalDex:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->name:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->name:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->baseSpeciesId:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->baseSpeciesId:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->method:Ljava/lang/String;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->method:Ljava/lang/String;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getBaseSpeciesId()I
    .locals 1

    .line 393
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->baseSpeciesId:I

    return v0
.end method

.method public final getMethod()Ljava/lang/String;
    .locals 1

    .line 394
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->method:Ljava/lang/String;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 392
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getNationalDex()I
    .locals 1

    .line 391
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->nationalDex:I

    return v0
.end method

.method public final getSpeciesId()I
    .locals 1

    .line 390
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->speciesId:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->speciesId:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->nationalDex:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->baseSpeciesId:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->method:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->speciesId:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->nationalDex:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->name:Ljava/lang/String;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->baseSpeciesId:I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$NationalDexFormRule;->method:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "NationalDexFormRule(speciesId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", nationalDex="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", baseSpeciesId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", method="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
