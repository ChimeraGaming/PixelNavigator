.class public final Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;
.super Ljava/lang/Object;
.source "NationalDexCatalog.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B#\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0003\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u000f\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\u000f\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0003H\u00c6\u0003J)\u0010\u000e\u001a\u00020\u00002\u000e\u0008\u0002\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u000e\u0008\u0002\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0003H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0017\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\n\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;",
        "",
        "stages",
        "",
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;",
        "transitions",
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolution;",
        "<init>",
        "(Ljava/util/List;Ljava/util/List;)V",
        "getStages",
        "()Ljava/util/List;",
        "getTransitions",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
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
.field private final stages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final transitions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolution;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .locals 1
    .param p1, "stages"    # Ljava/util/List;
    .param p2, "transitions"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolution;",
            ">;)V"
        }
    .end annotation

    const-string v0, "stages"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitions"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->stages:Ljava/util/List;

    .line 51
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->transitions:Ljava/util/List;

    .line 49
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;Ljava/util/List;Ljava/util/List;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->stages:Ljava/util/List;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->transitions:Ljava/util/List;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->copy(Ljava/util/List;Ljava/util/List;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->stages:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolution;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->transitions:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;Ljava/util/List;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolution;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;"
        }
    .end annotation

    const-string v0, "stages"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitions"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;

    invoke-direct {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;-><init>(Ljava/util/List;Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->stages:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->stages:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->transitions:Ljava/util/List;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->transitions:Ljava/util/List;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getStages()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;",
            ">;"
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->stages:Ljava/util/List;

    return-object v0
.end method

.method public final getTransitions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolution;",
            ">;"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->transitions:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->stages:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->transitions:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->stages:Ljava/util/List;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEvolutionLine;->transitions:Ljava/util/List;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NationalDexEvolutionLine(stages="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", transitions="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
