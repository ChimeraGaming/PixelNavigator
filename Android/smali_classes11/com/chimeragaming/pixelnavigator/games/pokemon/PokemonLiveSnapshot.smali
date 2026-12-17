.class public final Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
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
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0008\u0002\n\u0002\u0010\u0018\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u001c\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u0000*\u0004\u0008\u0000\u0010\u0001*\u0004\u0008\u0001\u0010\u0002*\u0004\u0008\u0002\u0010\u00032\u00020\u0004BM\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00018\u0000\u0012\u000c\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00028\u00010\t\u0012\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00028\u00020\t\u0012\u0006\u0010\u000b\u001a\u00020\u000c\u0012\u0006\u0010\r\u001a\u00020\u000e\u0012\u0006\u0010\u000f\u001a\u00020\u0010\u00a2\u0006\u0004\u0008\u0011\u0010\u0012J\t\u0010!\u001a\u00020\u0006H\u00c6\u0003J\u0010\u0010\"\u001a\u0004\u0018\u00018\u0000H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0016J\u000f\u0010#\u001a\u0008\u0012\u0004\u0012\u00028\u00010\tH\u00c6\u0003J\u000f\u0010$\u001a\u0008\u0012\u0004\u0012\u00028\u00020\tH\u00c6\u0003J\t\u0010%\u001a\u00020\u000cH\u00c6\u0003J\t\u0010&\u001a\u00020\u000eH\u00c6\u0003J\t\u0010\'\u001a\u00020\u0010H\u00c6\u0003Jt\u0010(\u001a\u0014\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u0001\u0012\u0004\u0012\u00028\u00020\u00002\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00018\u00002\u000e\u0008\u0002\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00028\u00010\t2\u000e\u0008\u0002\u0010\n\u001a\u0008\u0012\u0004\u0012\u00028\u00020\t2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u000c2\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e2\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u0010H\u00c6\u0001\u00a2\u0006\u0002\u0010)J\u0013\u0010*\u001a\u00020\u00102\u0008\u0010+\u001a\u0004\u0018\u00010\u0004H\u00d6\u0003J\t\u0010,\u001a\u00020-H\u00d6\u0001J\t\u0010.\u001a\u00020\u000eH\u00d6\u0001R\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0015\u0010\u0007\u001a\u0004\u0018\u00018\u0000\u00a2\u0006\n\n\u0002\u0010\u0017\u001a\u0004\u0008\u0015\u0010\u0016R\u0017\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00028\u00010\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019R\u0017\u0010\n\u001a\u0008\u0012\u0004\u0012\u00028\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0019R\u0011\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001cR\u0011\u0010\r\u001a\u00020\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001eR\u0011\u0010\u000f\u001a\u00020\u0010\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010 \u00a8\u0006/"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;",
        "Location",
        "Opponent",
        "PartyMember",
        "",
        "mode",
        "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;",
        "location",
        "opponents",
        "",
        "party",
        "badges",
        "",
        "status",
        "",
        "hasSeenGameplay",
        "",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;Ljava/lang/Object;Ljava/util/List;Ljava/util/List;[ZLjava/lang/String;Z)V",
        "getMode",
        "()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;",
        "getLocation",
        "()Ljava/lang/Object;",
        "Ljava/lang/Object;",
        "getOpponents",
        "()Ljava/util/List;",
        "getParty",
        "getBadges",
        "()[Z",
        "getStatus",
        "()Ljava/lang/String;",
        "getHasSeenGameplay",
        "()Z",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "copy",
        "(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;Ljava/lang/Object;Ljava/util/List;Ljava/util/List;[ZLjava/lang/String;Z)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;",
        "equals",
        "other",
        "hashCode",
        "",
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
.field private final badges:[Z

.field private final hasSeenGameplay:Z

.field private final location:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "T",
            "Location;"
        }
    .end annotation
.end field

.field private final mode:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

.field private final opponents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TOpponent;>;"
        }
    .end annotation
.end field

.field private final party:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TPartyMember;>;"
        }
    .end annotation
.end field

.field private final status:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;Ljava/lang/Object;Ljava/util/List;Ljava/util/List;[ZLjava/lang/String;Z)V
    .locals 1
    .param p1, "mode"    # Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;
    .param p2, "location"    # Ljava/lang/Object;
    .param p3, "opponents"    # Ljava/util/List;
    .param p4, "party"    # Ljava/util/List;
    .param p5, "badges"    # [Z
    .param p6, "status"    # Ljava/lang/String;
    .param p7, "hasSeenGameplay"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;",
            "T",
            "Location;",
            "Ljava/util/List<",
            "+TOpponent;>;",
            "Ljava/util/List<",
            "+TPartyMember;>;[Z",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    const-string v0, "mode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "opponents"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "party"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "badges"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "status"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->mode:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    .line 12
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->location:Ljava/lang/Object;

    .line 13
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->opponents:Ljava/util/List;

    .line 14
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->party:Ljava/util/List;

    .line 15
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->badges:[Z

    .line 16
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->status:Ljava/lang/String;

    .line 17
    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->hasSeenGameplay:Z

    .line 10
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;Ljava/lang/Object;Ljava/util/List;Ljava/util/List;[ZLjava/lang/String;ZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
    .locals 5

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->mode:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->location:Ljava/lang/Object;

    :cond_1
    move-object p9, p2

    and-int/lit8 p2, p8, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->opponents:Ljava/util/List;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p8, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->party:Ljava/util/List;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p8, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->badges:[Z

    :cond_4
    move-object v2, p5

    and-int/lit8 p2, p8, 0x20

    if-eqz p2, :cond_5

    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->status:Ljava/lang/String;

    :cond_5
    move-object v3, p6

    and-int/lit8 p2, p8, 0x40

    if-eqz p2, :cond_6

    iget-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->hasSeenGameplay:Z

    :cond_6
    move v4, p7

    move-object p2, p0

    move-object p3, p1

    move-object p4, p9

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    move-object p8, v3

    move p9, v4

    invoke-virtual/range {p2 .. p9}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->copy(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;Ljava/lang/Object;Ljava/util/List;Ljava/util/List;[ZLjava/lang/String;Z)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->mode:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    return-object v0
.end method

.method public final component2()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()T",
            "Location;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->location:Ljava/lang/Object;

    return-object v0
.end method

.method public final component3()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TOpponent;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->opponents:Ljava/util/List;

    return-object v0
.end method

.method public final component4()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TPartyMember;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->party:Ljava/util/List;

    return-object v0
.end method

.method public final component5()[Z
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->badges:[Z

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->status:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->hasSeenGameplay:Z

    return v0
.end method

.method public final copy(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;Ljava/lang/Object;Ljava/util/List;Ljava/util/List;[ZLjava/lang/String;Z)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;",
            "T",
            "Location;",
            "Ljava/util/List<",
            "+TOpponent;>;",
            "Ljava/util/List<",
            "+TPartyMember;>;[Z",
            "Ljava/lang/String;",
            "Z)",
            "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot<",
            "T",
            "Location;",
            "TOpponent;TPartyMember;>;"
        }
    .end annotation

    const-string v0, "mode"

    move-object v9, p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "opponents"

    move-object/from16 v10, p3

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "party"

    move-object/from16 v11, p4

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "badges"

    move-object/from16 v12, p5

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "status"

    move-object/from16 v13, p6

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    move-object v1, v0

    move-object v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;Ljava/lang/Object;Ljava/util/List;Ljava/util/List;[ZLjava/lang/String;Z)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->mode:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->mode:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->location:Ljava/lang/Object;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->location:Ljava/lang/Object;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->opponents:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->opponents:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->party:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->party:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->badges:[Z

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->badges:[Z

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    return v2

    :cond_6
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->status:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->status:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v2

    :cond_7
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->hasSeenGameplay:Z

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->hasSeenGameplay:Z

    if-eq v3, v1, :cond_8

    return v2

    :cond_8
    return v0
.end method

.method public final getBadges()[Z
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->badges:[Z

    return-object v0
.end method

.method public final getHasSeenGameplay()Z
    .locals 1

    .line 17
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->hasSeenGameplay:Z

    return v0
.end method

.method public final getLocation()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()T",
            "Location;"
        }
    .end annotation

    .line 12
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->location:Ljava/lang/Object;

    return-object v0
.end method

.method public final getMode()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->mode:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    return-object v0
.end method

.method public final getOpponents()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TOpponent;>;"
        }
    .end annotation

    .line 13
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->opponents:Ljava/util/List;

    return-object v0
.end method

.method public final getParty()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TPartyMember;>;"
        }
    .end annotation

    .line 14
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->party:Ljava/util/List;

    return-object v0
.end method

.method public final getStatus()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->status:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->mode:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->location:Ljava/lang/Object;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->location:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->opponents:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->party:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->badges:[Z

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->status:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->hasSeenGameplay:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->mode:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonRuntimeMode;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->location:Ljava/lang/Object;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->opponents:Ljava/util/List;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->party:Ljava/util/List;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->badges:[Z

    invoke-static {v4}, Ljava/util/Arrays;->toString([Z)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->status:Ljava/lang/String;

    iget-boolean v6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->hasSeenGameplay:Z

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "PokemonLiveSnapshot(mode="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ", location="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", opponents="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", party="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", badges="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hasSeenGameplay="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
