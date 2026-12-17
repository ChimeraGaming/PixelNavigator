.class public final Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
.super Ljava/lang/Object;
.source "NationalDexCaughtReader.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\"\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u000e\u0010\r\u001a\u00020\u00062\u0006\u0010\u000e\u001a\u00020\u000fJ\u000f\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0006H\u00c6\u0003J#\u0010\u0012\u001a\u00020\u00002\u000e\u0008\u0002\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006H\u00c6\u0001J\u0013\u0010\u0013\u001a\u00020\u00062\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0004H\u00d6\u0001J\t\u0010\u0016\u001a\u00020\u0017H\u00d6\u0001R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;",
        "",
        "values",
        "",
        "",
        "usesNationalNumbers",
        "",
        "<init>",
        "(Ljava/util/Set;Z)V",
        "getValues",
        "()Ljava/util/Set;",
        "getUsesNationalNumbers",
        "()Z",
        "contains",
        "entry",
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;",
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
.field private final usesNationalNumbers:Z

.field private final values:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Set;Z)V
    .locals 1
    .param p1, "values"    # Ljava/util/Set;
    .param p2, "usesNationalNumbers"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    const-string v0, "values"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->values:Ljava/util/Set;

    .line 12
    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->usesNationalNumbers:Z

    .line 10
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;Ljava/util/Set;ZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->values:Ljava/util/Set;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->usesNationalNumbers:Z

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->copy(Ljava/util/Set;Z)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->values:Ljava/util/Set;

    return-object v0
.end method

.method public final component2()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->usesNationalNumbers:Z

    return v0
.end method

.method public final contains(Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;)Z
    .locals 2
    .param p1, "entry"    # Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;

    const-string v0, "entry"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->usesNationalNumbers:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->values:Ljava/util/Set;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;->getNumber()I

    move-result v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->values:Ljava/util/Set;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;->getSpeciesId()I

    move-result v1

    :goto_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public final copy(Ljava/util/Set;Z)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;Z)",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;"
        }
    .end annotation

    const-string v0, "values"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    invoke-direct {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;-><init>(Ljava/util/Set;Z)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->values:Ljava/util/Set;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->values:Ljava/util/Set;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->usesNationalNumbers:Z

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->usesNationalNumbers:Z

    if-eq v3, v1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getUsesNationalNumbers()Z
    .locals 1

    .line 12
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->usesNationalNumbers:Z

    return v0
.end method

.method public final getValues()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 11
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->values:Ljava/util/Set;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->values:Ljava/util/Set;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->usesNationalNumbers:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->values:Ljava/util/Set;

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;->usesNationalNumbers:Z

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NationalDexCaughtSnapshot(values="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", usesNationalNumbers="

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
