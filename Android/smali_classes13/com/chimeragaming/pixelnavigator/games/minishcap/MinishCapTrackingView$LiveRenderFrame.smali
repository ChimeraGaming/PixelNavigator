.class final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;
.super Ljava/lang/Object;
.source "MinishCapTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LiveRenderFrame"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B9\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u0012\u000c\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\t\u0012\u0006\u0010\u000b\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\u0015\u0010\u0017\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005H\u00c6\u0003J\u000f\u0010\u0018\u001a\u0008\u0012\u0004\u0012\u00020\n0\tH\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0006H\u00c6\u0003JC\u0010\u001a\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0014\u0008\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u00052\u000e\u0008\u0002\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\t2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u0006H\u00c6\u0001J\u0013\u0010\u001b\u001a\u00020\u001c2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001e\u001a\u00020\u001fH\u00d6\u0001J\t\u0010 \u001a\u00020!H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u001d\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0017\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u000b\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\u00a8\u0006\""
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;",
        "",
        "state",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;",
        "actorSprites",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
        "livePieces",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;",
        "generation",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Ljava/util/Map;Ljava/util/List;J)V",
        "getState",
        "()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;",
        "getActorSprites",
        "()Ljava/util/Map;",
        "getLivePieces",
        "()Ljava/util/List;",
        "getGeneration",
        "()J",
        "component1",
        "component2",
        "component3",
        "component4",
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
.field private final actorSprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;"
        }
    .end annotation
.end field

.field private final generation:J

.field private final livePieces:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;",
            ">;"
        }
    .end annotation
.end field

.field private final state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Ljava/util/Map;Ljava/util/List;J)V
    .locals 1
    .param p1, "state"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .param p2, "actorSprites"    # Ljava/util/Map;
    .param p3, "livePieces"    # Ljava/util/List;
    .param p4, "generation"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;",
            ">;J)V"
        }
    .end annotation

    const-string v0, "state"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "actorSprites"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "livePieces"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 618
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 619
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    .line 620
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->actorSprites:Ljava/util/Map;

    .line 621
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->livePieces:Ljava/util/List;

    .line 622
    iput-wide p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->generation:J

    .line 618
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Ljava/util/Map;Ljava/util/List;JILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->actorSprites:Ljava/util/Map;

    :cond_1
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->livePieces:Ljava/util/List;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget-wide p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->generation:J

    :cond_3
    move-wide v1, p4

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-object p5, v0

    move-wide p6, v1

    invoke-virtual/range {p2 .. p7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->copy(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Ljava/util/Map;Ljava/util/List;J)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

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

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->actorSprites:Ljava/util/Map;

    return-object v0
.end method

.method public final component3()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->livePieces:Ljava/util/List;

    return-object v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->generation:J

    return-wide v0
.end method

.method public final copy(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Ljava/util/Map;Ljava/util/List;J)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;",
            ">;J)",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;"
        }
    .end annotation

    const-string v0, "state"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "actorSprites"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "livePieces"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-wide v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Ljava/util/Map;Ljava/util/List;J)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->actorSprites:Ljava/util/Map;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->actorSprites:Ljava/util/Map;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->livePieces:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->livePieces:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->generation:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->generation:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getActorSprites()Ljava/util/Map;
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

    .line 620
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->actorSprites:Ljava/util/Map;

    return-object v0
.end method

.method public final getGeneration()J
    .locals 2

    .line 622
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->generation:J

    return-wide v0
.end method

.method public final getLivePieces()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;",
            ">;"
        }
    .end annotation

    .line 621
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->livePieces:Ljava/util/List;

    return-object v0
.end method

.method public final getState()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .locals 1

    .line 619
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    return-object v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->actorSprites:Ljava/util/Map;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->livePieces:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->generation:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->actorSprites:Ljava/util/Map;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->livePieces:Ljava/util/List;

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->generation:J

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "LiveRenderFrame(state="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", actorSprites="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", livePieces="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", generation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
