.class public final Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;
.super Ljava/lang/Object;
.source "NationalDexCatalog.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0013\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0086\u0008\u0018\u00002\u00020\u0001B5\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u0012\u0006\u0010\t\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\u000f\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0005H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0007H\u00c6\u0003JA\u0010\u0019\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u000e\u0008\u0002\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00072\u0008\u0008\u0002\u0010\t\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001d\u001a\u00020\u0007H\u00d6\u0001J\t\u0010\u001e\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0011R\u0011\u0010\t\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0011\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;",
        "",
        "name",
        "",
        "methods",
        "",
        "minLevel",
        "",
        "maxLevel",
        "chance",
        "<init>",
        "(Ljava/lang/String;Ljava/util/List;III)V",
        "getName",
        "()Ljava/lang/String;",
        "getMethods",
        "()Ljava/util/List;",
        "getMinLevel",
        "()I",
        "getMaxLevel",
        "getChance",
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
.field private final chance:I

.field private final maxLevel:I

.field private final methods:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final minLevel:I

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/List;III)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "methods"    # Ljava/util/List;
    .param p3, "minLevel"    # I
    .param p4, "maxLevel"    # I
    .param p5, "chance"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;III)V"
        }
    .end annotation

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "methods"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->name:Ljava/lang/String;

    .line 56
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->methods:Ljava/util/List;

    .line 57
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->minLevel:I

    .line 58
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->maxLevel:I

    .line 59
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->chance:I

    .line 54
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;Ljava/lang/String;Ljava/util/List;IIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->name:Ljava/lang/String;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->methods:Ljava/util/List;

    :cond_1
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->minLevel:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->maxLevel:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->chance:I

    :cond_4
    move v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move p5, v0

    move p6, v1

    move p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->copy(Ljava/lang/String;Ljava/util/List;III)Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->methods:Ljava/util/List;

    return-object v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->minLevel:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->maxLevel:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->chance:I

    return v0
.end method

.method public final copy(Ljava/lang/String;Ljava/util/List;III)Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;III)",
            "Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;"
        }
    .end annotation

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "methods"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;-><init>(Ljava/lang/String;Ljava/util/List;III)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->name:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->name:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->methods:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->methods:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->minLevel:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->minLevel:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->maxLevel:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->maxLevel:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->chance:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->chance:I

    if-eq v3, v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getChance()I
    .locals 1

    .line 59
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->chance:I

    return v0
.end method

.method public final getMaxLevel()I
    .locals 1

    .line 58
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->maxLevel:I

    return v0
.end method

.method public final getMethods()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->methods:Ljava/util/List;

    return-object v0
.end method

.method public final getMinLevel()I
    .locals 1

    .line 57
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->minLevel:I

    return v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->name:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->methods:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->minLevel:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->maxLevel:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->chance:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->name:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->methods:Ljava/util/List;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->minLevel:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->maxLevel:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/dex/DexEncounterLocation;->chance:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "DexEncounterLocation(name="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", methods="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", minLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", chance="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
