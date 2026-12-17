.class final Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;
.super Ljava/lang/Object;
.source "NationalDexCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EncounterSlot"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J1\u0010\u0014\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u0019\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\r\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;",
        "",
        "method",
        "",
        "minLevel",
        "",
        "maxLevel",
        "chance",
        "<init>",
        "(Ljava/lang/String;III)V",
        "getMethod",
        "()Ljava/lang/String;",
        "getMinLevel",
        "()I",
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

.field private final method:Ljava/lang/String;

.field private final minLevel:I


# direct methods
.method public constructor <init>(Ljava/lang/String;III)V
    .locals 1
    .param p1, "method"    # Ljava/lang/String;
    .param p2, "minLevel"    # I
    .param p3, "maxLevel"    # I
    .param p4, "chance"    # I

    const-string v0, "method"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 387
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->method:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->minLevel:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->maxLevel:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->chance:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;Ljava/lang/String;IIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->method:Ljava/lang/String;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->minLevel:I

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->maxLevel:I

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->chance:I

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->copy(Ljava/lang/String;III)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->method:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->minLevel:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->maxLevel:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->chance:I

    return v0
.end method

.method public final copy(Ljava/lang/String;III)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;
    .locals 1

    const-string v0, "method"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;-><init>(Ljava/lang/String;III)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->method:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->method:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->minLevel:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->minLevel:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->maxLevel:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->maxLevel:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->chance:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->chance:I

    if-eq v3, v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getChance()I
    .locals 1

    .line 387
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->chance:I

    return v0
.end method

.method public final getMaxLevel()I
    .locals 1

    .line 387
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->maxLevel:I

    return v0
.end method

.method public final getMethod()Ljava/lang/String;
    .locals 1

    .line 387
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->method:Ljava/lang/String;

    return-object v0
.end method

.method public final getMinLevel()I
    .locals 1

    .line 387
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->minLevel:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->method:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->minLevel:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->maxLevel:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->chance:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->method:Ljava/lang/String;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->minLevel:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->maxLevel:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCatalog$EncounterSlot;->chance:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EncounterSlot(method="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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
