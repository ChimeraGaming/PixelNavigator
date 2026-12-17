.class public final Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;
.super Ljava/lang/Object;
.source "PokemonLiveContract.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\tH\u00c6\u0003J1\u0010\u0018\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\tH\u00c6\u0001J\u0013\u0010\u0019\u001a\u00020\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001c\u001a\u00020\u001dH\u00d6\u0001J\t\u0010\u001e\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;",
        "",
        "gameId",
        "",
        "party",
        "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;",
        "badges",
        "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;",
        "battle",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;",
        "<init>",
        "(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V",
        "getGameId",
        "()Ljava/lang/String;",
        "getParty",
        "()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;",
        "getBadges",
        "()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;",
        "getBattle",
        "()Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;",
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
.field private final badges:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;

.field private final battle:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

.field private final gameId:Ljava/lang/String;

.field private final party:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V
    .locals 1
    .param p1, "gameId"    # Ljava/lang/String;
    .param p2, "party"    # Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;
    .param p3, "badges"    # Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;
    .param p4, "battle"    # Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    const-string v0, "gameId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "party"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "badges"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "battle"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->gameId:Ljava/lang/String;

    .line 11
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->party:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;

    .line 12
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->badges:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;

    .line 13
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->battle:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    .line 9
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->gameId:Ljava/lang/String;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->party:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->badges:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->battle:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->copy(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->gameId:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->party:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;

    return-object v0
.end method

.method public final component3()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->badges:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;

    return-object v0
.end method

.method public final component4()Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->battle:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;
    .locals 1

    const-string v0, "gameId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "party"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "badges"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "battle"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;-><init>(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->gameId:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->gameId:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->party:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->party:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->badges:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->badges:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->battle:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->battle:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getBadges()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->badges:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;

    return-object v0
.end method

.method public final getBattle()Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->battle:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    return-object v0
.end method

.method public final getGameId()Ljava/lang/String;
    .locals 1

    .line 10
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->gameId:Ljava/lang/String;

    return-object v0
.end method

.method public final getParty()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->party:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->gameId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->party:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->badges:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->battle:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->gameId:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->party:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->badges:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->battle:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PokemonLiveContract(gameId="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", party="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", badges="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", battle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
