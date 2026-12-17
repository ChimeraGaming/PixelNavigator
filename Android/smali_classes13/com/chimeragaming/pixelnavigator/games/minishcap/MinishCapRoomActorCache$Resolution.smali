.class public final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;
.super Ljava/lang/Object;
.source "MinishCapRoomActorCache.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Resolution"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\t\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B#\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\u0015\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005H\u00c6\u0003J)\u0010\u0010\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0014\u0008\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005H\u00c6\u0001J\u0013\u0010\u0011\u001a\u00020\u00122\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001J\t\u0010\u0016\u001a\u00020\u0017H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u001d\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\r\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;",
        "",
        "state",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;",
        "sprites",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Ljava/util/Map;)V",
        "getState",
        "()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;",
        "getSprites",
        "()Ljava/util/Map;",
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
.field private final sprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;"
        }
    .end annotation
.end field

.field private final state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Ljava/util/Map;)V
    .locals 1
    .param p1, "state"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .param p2, "sprites"    # Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;)V"
        }
    .end annotation

    const-string v0, "state"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sprites"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    .line 17
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->sprites:Ljava/util/Map;

    .line 15
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Ljava/util/Map;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->sprites:Ljava/util/Map;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->copy(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Ljava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    return-object v0
.end method

.method public final component2()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->sprites:Ljava/util/Map;

    return-object v0
.end method

.method public final copy(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Ljava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;"
        }
    .end annotation

    const-string v0, "state"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sprites"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;

    invoke-direct {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Ljava/util/Map;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->sprites:Ljava/util/Map;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->sprites:Ljava/util/Map;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getSprites()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;"
        }
    .end annotation

    .line 17
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->sprites:Ljava/util/Map;

    return-object v0
.end method

.method public final getState()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->sprites:Ljava/util/Map;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->sprites:Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Resolution(state="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", sprites="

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
