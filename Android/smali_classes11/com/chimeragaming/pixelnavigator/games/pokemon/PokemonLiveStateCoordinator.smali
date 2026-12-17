.class public final Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;
.super Ljava/lang/Object;
.source "PokemonLiveStateCoordinator.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<",
        "Location:Ljava/lang/Object;",
        "Opponent:",
        "Ljava/lang/Object;",
        "PartyMember:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0008\u0007\n\u0002\u0010\u0018\n\u0000\u0018\u0000*\u0004\u0008\u0000\u0010\u0001*\u0004\u0008\u0001\u0010\u0002*\u0004\u0008\u0002\u0010\u00032\u00020\u0004B\u0017\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\u0018\u0010\r\u001a\u0014\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u0001\u0012\u0004\u0012\u00028\u00020\u000cJ\u001d\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00028\u00002\u0008\u0008\u0002\u0010\u0011\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\u0012J\u001e\u0010\u0013\u001a\u00020\u000f2\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00028\u00010\u00152\u0008\u0008\u0002\u0010\u0011\u001a\u00020\u0006J\u000e\u0010\u0016\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u0006J\u0010\u0010\u0017\u001a\u00020\u000f2\u0008\u0008\u0002\u0010\u0011\u001a\u00020\u0006J\u000e\u0010\u0018\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u0006J\u0014\u0010\u0019\u001a\u00020\u000f2\u000c\u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00028\u00020\u0015J\u000e\u0010\u001b\u001a\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u001dR \u0010\u000b\u001a\u0014\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u0001\u0012\u0004\u0012\u00028\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;",
        "Location",
        "Opponent",
        "PartyMember",
        "",
        "waitingStatus",
        "",
        "badgeCount",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "current",
        "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;",
        "snapshot",
        "confirmOverworld",
        "",
        "location",
        "status",
        "(Ljava/lang/Object;Ljava/lang/String;)V",
        "enterBattle",
        "opponents",
        "",
        "holdTransient",
        "retainMapDuringTransition",
        "updateStatus",
        "updateParty",
        "party",
        "updateBadges",
        "badges",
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
.field private volatile current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot<",
            "T",
            "Location;",
            "TOpponent;TPartyMember;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 9
    .param p1, "waitingStatus"    # Ljava/lang/String;
    .param p2, "badgeCount"    # I

    const-string v0, "waitingStatus"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    .line 26
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;->WAITING:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    .line 27
    nop

    .line 28
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    .line 29
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v5

    .line 30
    new-array v6, p2, [Z

    .line 31
    nop

    .line 32
    nop

    .line 25
    const/4 v3, 0x0

    const/4 v8, 0x0

    move-object v1, v0

    move-object v7, p1

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;Ljava/lang/Object;Ljava/util/List;Ljava/util/List;[ZLjava/lang/String;Z)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    .line 20
    return-void
.end method

.method public static synthetic confirmOverworld$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;Ljava/lang/Object;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    .line 37
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 38
    const-string p2, "Live"

    .line 37
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->confirmOverworld(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic enterBattle$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;Ljava/util/List;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    .line 48
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 49
    const-string p2, "Battle Dex"

    .line 48
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->enterBattle(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic retainMapDuringTransition$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    .line 76
    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 77
    const-string p1, "Transition"

    .line 76
    :cond_0
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->retainMapDuringTransition(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final declared-synchronized confirmOverworld(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 11
    .param p1, "location"    # Ljava/lang/Object;
    .param p2, "status"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(T",
            "Location;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    const-string v0, "status"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    .line 40
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;->OVERWORLD:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    .line 41
    nop

    .line 42
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    .line 39
    nop

    .line 43
    nop

    .line 44
    nop

    .line 39
    const/16 v9, 0x18

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x1

    move-object v3, p1

    move-object v7, p2

    invoke-static/range {v1 .. v10}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;Ljava/lang/Object;Ljava/util/List;Ljava/util/List;[ZLjava/lang/String;ZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    monitor-exit p0

    return-void

    .line 38
    .end local p0    # "this":Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;
    .end local p1    # "location":Ljava/lang/Object;
    .end local p2    # "status":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized enterBattle(Ljava/util/List;Ljava/lang/String;)V
    .locals 11
    .param p1, "opponents"    # Ljava/util/List;
    .param p2, "status"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+TOpponent;>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    const-string v0, "opponents"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "status"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    .line 51
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    .line 52
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;->BATTLE:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    .line 51
    nop

    .line 53
    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    .line 51
    nop

    .line 54
    nop

    .line 55
    nop

    .line 51
    const/16 v9, 0x1a

    const/4 v10, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x1

    move-object v7, p2

    invoke-static/range {v1 .. v10}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;Ljava/lang/Object;Ljava/util/List;Ljava/util/List;[ZLjava/lang/String;ZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 57
    monitor-exit p0

    return-void

    .line 49
    .end local p0    # "this":Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;
    .end local p1    # "opponents":Ljava/util/List;
    .end local p2    # "status":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final declared-synchronized holdTransient(Ljava/lang/String;)V
    .locals 12
    .param p1, "status"    # Ljava/lang/String;

    monitor-enter p0

    :try_start_0
    const-string v0, "status"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->getMode()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;->BATTLE:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    if-ne v0, v1, :cond_0

    .line 62
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->getStatus()Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0x5f

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-static/range {v2 .. v11}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;Ljava/lang/Object;Ljava/util/List;Ljava/util/List;[ZLjava/lang/String;ZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    goto :goto_1

    .line 64
    .end local p0    # "this":Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    .line 65
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->getHasSeenGameplay()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;->TRANSIENT:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;->WAITING:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    .line 64
    :goto_0
    nop

    .line 66
    nop

    .line 64
    const/16 v8, 0x5e

    const/4 v9, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v6, p1

    invoke-static/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;Ljava/lang/Object;Ljava/util/List;Ljava/util/List;[ZLjava/lang/String;ZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    :goto_1
    monitor-exit p0

    return-void

    .line 60
    .end local p1    # "status":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized retainMapDuringTransition(Ljava/lang/String;)V
    .locals 11
    .param p1, "status"    # Ljava/lang/String;

    monitor-enter p0

    :try_start_0
    const-string v0, "status"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    .line 79
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->getLocation()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;->TRANSIENT:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    move-object v2, v0

    goto :goto_0

    .end local p0    # "this":Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;
    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;->WAITING:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    move-object v2, v0

    .line 78
    :goto_0
    nop

    .line 80
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    .line 78
    nop

    .line 81
    nop

    .line 78
    const/16 v9, 0x5a

    const/4 v10, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v7, p1

    invoke-static/range {v1 .. v10}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;Ljava/lang/Object;Ljava/util/List;Ljava/util/List;[ZLjava/lang/String;ZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    monitor-exit p0

    return-void

    .line 77
    .end local p1    # "status":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final snapshot()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot<",
            "T",
            "Location;",
            "TOpponent;TPartyMember;>;"
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    return-object v0
.end method

.method public final declared-synchronized updateBadges([Z)V
    .locals 11
    .param p1, "badges"    # [Z

    monitor-enter p0

    :try_start_0
    const-string v0, "badges"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 97
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    array-length v0, p1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object v6

    const-string v0, "copyOf(...)"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v9, 0x6f

    const/4 v10, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v1 .. v10}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;Ljava/lang/Object;Ljava/util/List;Ljava/util/List;[ZLjava/lang/String;ZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    monitor-exit p0

    return-void

    .line 96
    .end local p0    # "this":Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;
    .end local p1    # "badges":[Z
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized updateParty(Ljava/util/List;)V
    .locals 11
    .param p1, "party"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+TPartyMember;>;)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    const-string v0, "party"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 92
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5

    const/16 v9, 0x77

    const/4 v10, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v1 .. v10}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;Ljava/lang/Object;Ljava/util/List;Ljava/util/List;[ZLjava/lang/String;ZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    monitor-exit p0

    return-void

    .line 91
    .end local p0    # "this":Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;
    .end local p1    # "party":Ljava/util/List;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized updateStatus(Ljava/lang/String;)V
    .locals 11
    .param p1, "status"    # Ljava/lang/String;

    monitor-enter p0

    :try_start_0
    const-string v0, "status"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    const/16 v9, 0x5f

    const/4 v10, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v7, p1

    invoke-static/range {v1 .. v10}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;Ljava/lang/Object;Ljava/util/List;Ljava/util/List;[ZLjava/lang/String;ZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->current:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    monitor-exit p0

    return-void

    .line 86
    .end local p0    # "this":Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;
    .end local p1    # "status":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
