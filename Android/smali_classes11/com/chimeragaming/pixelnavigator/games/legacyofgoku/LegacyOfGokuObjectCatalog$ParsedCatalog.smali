.class final Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;
.super Ljava/lang/Object;
.source "LegacyOfGokuObjectCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ParsedCatalog"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010$\n\u0002\u0010\u0008\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B5\u0012\u0018\u0010\u0002\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00060\u00050\u0003\u0012\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00080\u0003\u00a2\u0006\u0004\u0008\t\u0010\nJ\u001b\u0010\u000e\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00060\u00050\u0003H\u00c6\u0003J\u0015\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00080\u0003H\u00c6\u0003J;\u0010\u0010\u001a\u00020\u00002\u001a\u0008\u0002\u0010\u0002\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00060\u00050\u00032\u0014\u0008\u0002\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00080\u0003H\u00c6\u0001J\u0013\u0010\u0011\u001a\u00020\u00122\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0014\u001a\u00020\u0004H\u00d6\u0001J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001R#\u0010\u0002\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00060\u00050\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u001d\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00080\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000c\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;",
        "",
        "objectsByMap",
        "",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
        "actorArtwork",
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActorArtwork;",
        "<init>",
        "(Ljava/util/Map;Ljava/util/Map;)V",
        "getObjectsByMap",
        "()Ljava/util/Map;",
        "getActorArtwork",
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
.field private final actorArtwork:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActorArtwork;",
            ">;"
        }
    .end annotation
.end field

.field private final objectsByMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .param p1, "objectsByMap"    # Ljava/util/Map;
    .param p2, "actorArtwork"    # Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "+",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActorArtwork;",
            ">;)V"
        }
    .end annotation

    const-string v0, "objectsByMap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "actorArtwork"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->objectsByMap:Ljava/util/Map;

    .line 71
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->actorArtwork:Ljava/util/Map;

    .line 69
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;Ljava/util/Map;Ljava/util/Map;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->objectsByMap:Ljava/util/Map;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->actorArtwork:Ljava/util/Map;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->copy(Ljava/util/Map;Ljava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->objectsByMap:Ljava/util/Map;

    return-object v0
.end method

.method public final component2()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActorArtwork;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->actorArtwork:Ljava/util/Map;

    return-object v0
.end method

.method public final copy(Ljava/util/Map;Ljava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "+",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActorArtwork;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;"
        }
    .end annotation

    const-string v0, "objectsByMap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "actorArtwork"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;

    invoke-direct {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;-><init>(Ljava/util/Map;Ljava/util/Map;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->objectsByMap:Ljava/util/Map;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->objectsByMap:Ljava/util/Map;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->actorArtwork:Ljava/util/Map;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->actorArtwork:Ljava/util/Map;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getActorArtwork()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActorArtwork;",
            ">;"
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->actorArtwork:Ljava/util/Map;

    return-object v0
.end method

.method public final getObjectsByMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
            ">;>;"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->objectsByMap:Ljava/util/Map;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->objectsByMap:Ljava/util/Map;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->actorArtwork:Ljava/util/Map;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->objectsByMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->actorArtwork:Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ParsedCatalog(objectsByMap="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", actorArtwork="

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
