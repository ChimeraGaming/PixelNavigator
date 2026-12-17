.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;
.super Ljava/lang/Object;
.source "SoulGoldLiveObjectReader.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0010\u0008\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B#\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u000f\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\u000f\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006H\u00c6\u0003J)\u0010\u0010\u001a\u00020\u00002\u000e\u0008\u0002\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u000e\u0008\u0002\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006H\u00c6\u0001J\u0013\u0010\u0011\u001a\u00020\u00122\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0014\u001a\u00020\u0007H\u00d6\u0001J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0017\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\r\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;",
        "",
        "sprites",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;",
        "activeLocalIds",
        "",
        "",
        "<init>",
        "(Ljava/util/List;Ljava/util/Set;)V",
        "getSprites",
        "()Ljava/util/List;",
        "getActiveLocalIds",
        "()Ljava/util/Set;",
        "component1",
        "component2",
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
.field private final activeLocalIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final sprites:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/Set;)V
    .locals 1
    .param p1, "sprites"    # Ljava/util/List;
    .param p2, "activeLocalIds"    # Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    const-string v0, "sprites"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "activeLocalIds"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->sprites:Ljava/util/List;

    .line 21
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->activeLocalIds:Ljava/util/Set;

    .line 19
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;Ljava/util/List;Ljava/util/Set;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->sprites:Ljava/util/List;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->activeLocalIds:Ljava/util/Set;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->copy(Ljava/util/List;Ljava/util/Set;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;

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
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->sprites:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->activeLocalIds:Ljava/util/Set;

    return-object v0
.end method

.method public final copy(Ljava/util/List;Ljava/util/Set;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;"
        }
    .end annotation

    const-string v0, "sprites"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "activeLocalIds"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;

    invoke-direct {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;-><init>(Ljava/util/List;Ljava/util/Set;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->sprites:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->sprites:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->activeLocalIds:Ljava/util/Set;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->activeLocalIds:Ljava/util/Set;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getActiveLocalIds()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 21
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->activeLocalIds:Ljava/util/Set;

    return-object v0
.end method

.method public final getSprites()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;",
            ">;"
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->sprites:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->sprites:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->activeLocalIds:Ljava/util/Set;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->sprites:Ljava/util/List;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->activeLocalIds:Ljava/util/Set;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SoulGoldLiveObjectScene(sprites="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", activeLocalIds="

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
