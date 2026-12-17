.class public final Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;
.super Ljava/lang/Object;
.source "Gen3BattleDexReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGen3BattleDexReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Gen3BattleDexReader.kt\ncom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,130:1\n1#2:131\n1#2:142\n1611#3,9:132\n1863#3:141\n1864#3:143\n1620#3:144\n*S KotlinDebug\n*F\n+ 1 Gen3BattleDexReader.kt\ncom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader\n*L\n61#1:142\n61#1:132,9\n61#1:141\n61#1:143\n61#1:144\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001:\u0001\u0012B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000bJ\u000e\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010J\n\u0010\u0011\u001a\u0004\u0018\u00010\tH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "layout",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V",
        "caughtLayout",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;",
        "read",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;",
        "isCaught",
        "",
        "species",
        "",
        "readCaughtLayout",
        "CaughtLayout",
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
.field public gameId:Ljava/lang/String;

.field private caughtLayout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    .param p2, "layout"    # Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "layout"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 43
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    .line 41
    return-void
.end method

.method private final readCaughtLayout()Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;
    .locals 14

    .line 105
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getDirectCaughtPlaneOffset()Ljava/lang/Long;

    move-result-object v0

    const-wide/32 v1, 0x10001

    const-wide/16 v3, 0x100

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v0, :cond_2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    .local v8, "offset":J
    const/4 v0, 0x0

    .line 106
    .local v0, "$i$a$-let-Gen3BattleDexReader$readCaughtLayout$1":I
    cmp-long v3, v3, v8

    if-gtz v3, :cond_0

    cmp-long v1, v8, v1

    if-gez v1, :cond_0

    goto :goto_0

    :cond_0
    move v6, v7

    :goto_0
    if-nez v6, :cond_1

    return-object v5

    .line 107
    :cond_1
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getMaxSpecies()I

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getDirectCaughtBitAdjustment()I

    move-result v3

    invoke-direct {v1, v8, v9, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;-><init>(JII)V

    return-object v1

    .line 109
    .end local v0    # "$i$a$-let-Gen3BattleDexReader$readCaughtLayout$1":I
    .end local v8    # "offset":J
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getRomHeaderAddress()J

    move-result-wide v8

    const/16 v10, 0x74

    invoke-virtual {v0, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-eqz v0, :cond_a

    move-object v8, v0

    .line 131
    .local v8, "it":[B
    const/4 v9, 0x0

    .line 109
    .local v9, "$i$a$-takeIf-Gen3BattleDexReader$readCaughtLayout$header$1":I
    array-length v11, v8

    if-lt v11, v10, :cond_3

    move v8, v6

    goto :goto_1

    :cond_3
    move v8, v7

    .end local v8    # "it":[B
    .end local v9    # "$i$a$-takeIf-Gen3BattleDexReader$readCaughtLayout$header$1":I
    :goto_1
    if-eqz v8, :cond_4

    goto :goto_2

    :cond_4
    move-object v0, v5

    :goto_2
    if-nez v0, :cond_5

    goto :goto_6

    .line 110
    .local v0, "header":[B
    :cond_5
    const/16 v8, 0x5c

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReaderKt;->access$u32([BI)J

    move-result-wide v8

    .line 111
    .local v8, "seenOffset":J
    const/16 v10, 0x60

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReaderKt;->access$u32([BI)J

    move-result-wide v10

    .line 112
    .local v10, "secondSeenOffset":J
    const/16 v12, 0x70

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReaderKt;->access$u32([BI)J

    move-result-wide v12

    long-to-int v12, v12

    .line 113
    .local v12, "speciesCount":I
    cmp-long v13, v8, v10

    if-nez v13, :cond_9

    cmp-long v3, v3, v8

    if-gtz v3, :cond_6

    cmp-long v1, v8, v1

    if-gez v1, :cond_6

    move v1, v6

    goto :goto_3

    :cond_6
    move v1, v7

    :goto_3
    if-eqz v1, :cond_9

    if-gt v6, v12, :cond_7

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getMaxSpecies()I

    move-result v1

    if-gt v12, v1, :cond_7

    goto :goto_4

    :cond_7
    move v6, v7

    :goto_4
    if-nez v6, :cond_8

    goto :goto_5

    .line 114
    :cond_8
    add-int/lit8 v1, v12, 0x1

    add-int/lit8 v1, v1, 0x7

    div-int/lit8 v1, v1, 0x8

    .line 115
    .local v1, "seenBytes":I
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;

    int-to-long v3, v1

    add-long/2addr v3, v8

    const/4 v5, -0x1

    invoke-direct {v2, v3, v4, v12, v5}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;-><init>(JII)V

    return-object v2

    .line 113
    .end local v1    # "seenBytes":I
    :cond_9
    :goto_5
    return-object v5

    .line 109
    .end local v0    # "header":[B
    .end local v8    # "seenOffset":J
    .end local v10    # "secondSeenOffset":J
    .end local v12    # "speciesCount":I
    :cond_a
    :goto_6
    return-object v5
.end method


# virtual methods
.method public final isCaught(I)Z
    .locals 12
    .param p1, "species"    # I
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->gameId:Ljava/lang/String;
    const-string v1, "pokemon_monomyth"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :monomyth_caught_done
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->isCaught(Ljava/lang/Object;I)Z
    move-result v0
    return v0
    :monomyth_caught_done
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->gameId:Ljava/lang/String;
    const-string v1, "pokemon_unbound"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :other_caught_layout
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundCaughtFlags;->isCaught(Ljava/lang/Object;I)Z
    move-result v0
    return v0
    :other_caught_layout


    .line 87
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-gt v1, p1, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getMaxSpecies()I

    move-result v2

    if-gt p1, v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-nez v2, :cond_1

    return v0

    .line 88
    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getCaughtSpeciesRedirect()Lkotlin/jvm/functions/Function1;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 89
    .local v2, "caughtSpecies":I
    if-gt v1, v2, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getMaxSpecies()I

    move-result v3

    if-gt v2, v3, :cond_2

    move v3, v1

    goto :goto_1

    :cond_2
    move v3, v0

    :goto_1
    if-nez v3, :cond_3

    return v0

    .line 93
    :cond_3
    nop

    .line 94
    nop

    .line 93
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getSaveBlock1Pointer()J

    move-result-wide v4

    const/4 v6, 0x4

    invoke-virtual {v3, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v3

    .line 94
    if-eqz v3, :cond_f

    .line 93
    nop

    .line 94
    move-object v4, v3

    .line 131
    .local v4, "it":[B
    const/4 v5, 0x0

    .line 94
    .local v5, "$i$a$-takeIf-Gen3BattleDexReader$isCaught$pointer$1":I
    array-length v7, v4

    if-lt v7, v6, :cond_4

    move v4, v1

    goto :goto_2

    :cond_4
    move v4, v0

    .end local v4    # "it":[B
    .end local v5    # "$i$a$-takeIf-Gen3BattleDexReader$isCaught$pointer$1":I
    :goto_2
    const/4 v5, 0x0

    if-eqz v4, :cond_5

    goto :goto_3

    :cond_5
    move-object v3, v5

    :goto_3
    if-eqz v3, :cond_f

    .line 93
    nop

    .line 94
    invoke-static {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReaderKt;->access$u32([BI)J

    move-result-wide v3

    .line 93
    nop

    .line 95
    .local v3, "pointer":J
    const-wide/32 v6, 0x2000000

    cmp-long v6, v6, v3

    if-gtz v6, :cond_6

    const-wide/32 v6, 0x2040000

    cmp-long v6, v3, v6

    if-gez v6, :cond_6

    move v6, v1

    goto :goto_4

    :cond_6
    move v6, v0

    :goto_4
    if-nez v6, :cond_7

    return v0

    .line 96
    :cond_7
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->caughtLayout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;

    if-nez v6, :cond_a

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->readCaughtLayout()Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;

    move-result-object v6

    if-eqz v6, :cond_8

    move-object v5, v6

    .line 131
    .local v5, "it":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;
    const/4 v7, 0x0

    .line 96
    .local v7, "$i$a$-also-Gen3BattleDexReader$isCaught$caught$1":I
    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->caughtLayout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;

    .end local v5    # "it":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;
    .end local v7    # "$i$a$-also-Gen3BattleDexReader$isCaught$caught$1":I
    :cond_8
    if-nez v5, :cond_9

    return v0

    :cond_9
    move-object v6, v5

    :cond_a
    move-object v5, v6

    .line 97
    .local v5, "caught":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;->getSpeciesCount()I

    move-result v6

    if-le v2, v6, :cond_b

    return v0

    .line 98
    :cond_b
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;->getBitAdjustment()I

    move-result v6

    add-int/2addr v6, v2

    .line 99
    .local v6, "bit":I
    if-gez v6, :cond_c

    return v0

    .line 100
    :cond_c
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;->getOffset()J

    move-result-wide v8

    add-long/2addr v8, v3

    div-int/lit8 v10, v6, 0x8

    int-to-long v10, v10

    add-long/2addr v8, v10

    invoke-virtual {v7, v8, v9, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v7

    if-eqz v7, :cond_e

    invoke-static {v7}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v7

    if-eqz v7, :cond_e

    invoke-virtual {v7}, Ljava/lang/Byte;->byteValue()B

    move-result v7

    .line 101
    .local v7, "value":I
    rem-int/lit8 v8, v6, 0x8

    shl-int v8, v1, v8

    and-int/2addr v8, v7

    if-eqz v8, :cond_d

    move v0, v1

    :cond_d
    return v0

    .line 100
    .end local v7    # "value":I
    :cond_e
    return v0

    .line 94
    .end local v3    # "pointer":J
    .end local v5    # "caught":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader$CaughtLayout;
    .end local v6    # "bit":I
    :cond_f
    return v0
.end method

.method public final read()Ljava/util/List;
    .locals 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;",
            ">;"
        }
    .end annotation

    .line 48
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->gameId:Ljava/lang/String;
    const-string v2, "pokemon_monomyth"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :monomyth_battle_gate_done
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->inBattle(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :monomyth_battle_gate_done
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;
    move-result-object v1
    return-object v1
    :monomyth_battle_gate_done

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->gameId:Ljava/lang/String;

    const-string v2, "pokemon_team_rocket_edition_dragonsden"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :tre_battle_gate_done

    # TRE keeps stale BattleMon records after a fight; gMain bit 1 gates them.
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v6, 0x3003719

    const/4 v3, 0x1

    invoke-virtual {v1, v6, v7, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-eqz v1, :tre_battle_gate_inactive

    array-length v2, v1

    if-eqz v2, :tre_battle_gate_inactive

    const/4 v2, 0x0

    aget-byte v1, v1, v2

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :tre_battle_gate_done

    :tre_battle_gate_inactive
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    :tre_battle_gate_done

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getActiveStateAddress()Ljava/lang/Long;

    move-result-object v1

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_4

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    .local v6, "address":J
    const/4 v1, 0x0

    .line 49
    .local v1, "$i$a$-let-Gen3BattleDexReader$read$1":I
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v8, v6, v7, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v8

    if-eqz v8, :cond_3

    move-object v9, v8

    .line 131
    .local v9, "it":[B
    const/4 v10, 0x0

    .line 49
    .local v10, "$i$a$-takeIf-Gen3BattleDexReader$read$1$state$1":I
    array-length v11, v9

    if-lt v11, v3, :cond_0

    move v9, v4

    goto :goto_0

    :cond_0
    move v9, v5

    .end local v9    # "it":[B
    .end local v10    # "$i$a$-takeIf-Gen3BattleDexReader$read$1$state$1":I
    :goto_0
    if-eqz v9, :cond_1

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    :goto_1
    if-eqz v8, :cond_3

    invoke-static {v8, v5}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReaderKt;->access$u16([BI)I

    move-result v8

    .line 50
    .local v8, "state":I
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getActiveStateValue()I

    move-result v9

    const/4 v10, -0x1

    if-ne v9, v10, :battle_state_exact

    if-nez v8, :cond_2

    goto :battle_state_inactive

    :battle_state_exact
    if-eq v8, v9, :cond_2

    :battle_state_inactive
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 51
    :cond_2
    nop

    .line 48
    .end local v1    # "$i$a$-let-Gen3BattleDexReader$read$1":I
    .end local v6    # "address":J
    .end local v8    # "state":I
    goto :goto_2

    .line 49
    .restart local v1    # "$i$a$-let-Gen3BattleDexReader$read$1":I
    .restart local v6    # "address":J
    :cond_3
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 52
    .end local v1    # "$i$a$-let-Gen3BattleDexReader$read$1":I
    .end local v6    # "address":J
    :cond_4
    :goto_2
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getBattleSubstateAddress()Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_9

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    .restart local v6    # "address":J
    const/4 v1, 0x0

    .line 53
    .local v1, "$i$a$-let-Gen3BattleDexReader$read$2":I
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v8, v6, v7, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v8

    if-eqz v8, :cond_8

    move-object v9, v8

    .line 131
    .restart local v9    # "it":[B
    const/4 v10, 0x0

    .line 53
    .local v10, "$i$a$-takeIf-Gen3BattleDexReader$read$2$substate$1":I
    array-length v11, v9

    if-lt v11, v3, :cond_5

    move v9, v4

    goto :goto_3

    :cond_5
    move v9, v5

    .end local v9    # "it":[B
    .end local v10    # "$i$a$-takeIf-Gen3BattleDexReader$read$2$substate$1":I
    :goto_3
    if-eqz v9, :cond_6

    goto :goto_4

    :cond_6
    const/4 v8, 0x0

    :goto_4
    if-eqz v8, :cond_8

    invoke-static {v8, v5}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReaderKt;->access$u16([BI)I

    move-result v8

    .line 54
    .local v8, "substate":I
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getExcludedBattleSubstates()[I

    move-result-object v9

    invoke-static {v9, v8}, Lkotlin/collections/ArraysKt;->contains([II)Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 55
    :cond_7
    nop

    .line 52
    .end local v1    # "$i$a$-let-Gen3BattleDexReader$read$2":I
    .end local v6    # "address":J
    .end local v8    # "substate":I
    goto :goto_5

    .line 53
    .restart local v1    # "$i$a$-let-Gen3BattleDexReader$read$2":I
    .restart local v6    # "address":J
    :cond_8
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 56
    .end local v1    # "$i$a$-let-Gen3BattleDexReader$read$2":I
    .end local v6    # "address":J
    :cond_9
    :goto_5
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getBattlersCountAddress()Ljava/lang/Long;

    move-result-object v1

    const/4 v6, 0x4

    if-eqz v1, :cond_b

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    .local v7, "address":J
    const/4 v1, 0x0

    .line 57
    .local v1, "$i$a$-let-Gen3BattleDexReader$read$count$1":I
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v9, v7, v8, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v9

    if-eqz v9, :cond_a

    invoke-static {v9}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v9

    if-eqz v9, :cond_a

    invoke-virtual {v9}, Ljava/lang/Byte;->byteValue()B

    move-result v9

    and-int/lit16 v9, v9, 0xff

    .line 56
    .end local v1    # "$i$a$-let-Gen3BattleDexReader$read$count$1":I
    .end local v7    # "address":J
    goto :goto_6

    .line 57
    .restart local v1    # "$i$a$-let-Gen3BattleDexReader$read$count$1":I
    .restart local v7    # "address":J
    :cond_a
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 58
    .end local v1    # "$i$a$-let-Gen3BattleDexReader$read$count$1":I
    .end local v7    # "address":J
    :cond_b
    move v9, v6

    .line 56
    :goto_6
    move v1, v9

    .line 59
    .local v1, "count":I
    if-gt v3, v1, :cond_c

    const/4 v7, 0x5

    if-ge v1, v7, :cond_c

    move v7, v4

    goto :goto_7

    :cond_c
    move v7, v5

    :goto_7
    if-nez v7, :cond_d

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 60
    :cond_d
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getBattleMonsAddress()J

    move-result-wide v8

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getBattleMonSize()I

    move-result v10

    mul-int/2addr v10, v6

    invoke-virtual {v7, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v6

    if-nez v6, :cond_e

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 61
    .local v6, "bytes":[B
    :cond_e
    new-array v3, v3, [Ljava/lang/Integer;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v5

    const/4 v7, 0x3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v4

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 132
    .local v7, "$i$f$mapNotNull":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v3

    .local v9, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 140
    .local v10, "$i$f$mapNotNullTo":I
    move-object v11, v9

    .local v11, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 141
    .local v12, "$i$f$forEach":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_8
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_17

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v15, v14

    .local v15, "element$iv$iv":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 140
    .local v16, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v17, v15

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->intValue()I

    move-result v2

    .local v2, "battler":I
    const/16 v17, 0x0

    .line 62
    .local v17, "$i$a$-mapNotNull-Gen3BattleDexReader$read$3":I
    if-lt v2, v1, :cond_f

    move/from16 v24, v1

    move-object/from16 v26, v3

    move v1, v5

    const/4 v3, 0x0

    goto/16 :goto_e

    .line 63
    :cond_f
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getBattleMonSize()I

    move-result v5

    mul-int/2addr v5, v2

    .line 64
    .local v5, "offset":I
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getSpeciesOffset()I

    move-result v4

    add-int/2addr v4, v5

    invoke-static {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReaderKt;->access$u16([BI)I

    move-result v4

    .line 65
    .local v4, "species":I
    move/from16 v24, v1

    .end local v1    # "count":I
    .local v24, "count":I
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getMaxHpOffset()I

    move-result v1

    add-int/2addr v1, v5

    invoke-static {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReaderKt;->access$u16([BI)I

    move-result v1

    .line 66
    .local v1, "maxHp":I
    move/from16 v25, v2

    .end local v2    # "battler":I
    .local v25, "battler":I
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getLevelOffset()I

    move-result v2

    add-int/2addr v2, v5

    aget-byte v2, v6, v2

    and-int/lit16 v2, v2, 0xff

    .line 67
    .local v2, "level":I
    move-object/from16 v26, v3

    const/4 v3, 0x1

    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v26, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    if-gt v3, v4, :cond_10

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getMaxSpecies()I

    move-result v3

    if-gt v4, v3, :cond_10

    const/4 v3, 0x1

    goto :goto_9

    :cond_10
    const/4 v3, 0x0

    :goto_9
    if-eqz v3, :cond_15

    if-eqz v1, :cond_15

    const/4 v3, 0x1

    if-gt v3, v2, :cond_11

    const/16 v3, 0x65

    if-ge v2, v3, :cond_11

    const/4 v3, 0x1

    goto :goto_a

    :cond_11
    const/4 v3, 0x0

    :goto_a
    if-nez v3, :cond_12

    move/from16 v27, v1

    move/from16 v28, v5

    const/4 v1, 0x0

    goto/16 :goto_d

    .line 68
    :cond_12
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getType1Offset()I

    move-result v3

    add-int/2addr v3, v5

    aget-byte v3, v6, v3

    and-int/lit16 v3, v3, 0xff

    .line 69
    .local v3, "rawType1":I
    move/from16 v27, v1

    .end local v1    # "maxHp":I
    .local v27, "maxHp":I
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getType2Offset()I

    move-result v1

    add-int/2addr v1, v5

    aget-byte v1, v6, v1

    and-int/lit16 v1, v1, 0xff

    .line 70
    .local v1, "rawType2":I
    move/from16 v28, v5

    .end local v5    # "offset":I
    .local v28, "offset":I
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getTypeAdjustment()I

    move-result v5

    add-int/2addr v5, v3

    move/from16 v29, v3

    const/4 v3, 0x0

    .end local v3    # "rawType1":I
    .local v29, "rawType1":I
    invoke-static {v5, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    .line 71
    .local v5, "type1":I
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getType2NoneValue()Ljava/lang/Integer;

    move-result-object v3

    if-nez v3, :cond_13

    goto :goto_b

    :cond_13
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v1, v3, :cond_14

    .line 72
    move/from16 v30, v1

    move/from16 v21, v5

    const/4 v1, 0x0

    goto :goto_c

    .line 74
    :cond_14
    :goto_b
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->layout:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->getTypeAdjustment()I

    move-result v3

    add-int/2addr v3, v1

    move/from16 v30, v1

    const/4 v1, 0x0

    .end local v1    # "rawType2":I
    .local v30, "rawType2":I
    invoke-static {v3, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    move/from16 v21, v3

    .line 71
    :goto_c
    nop

    .line 76
    .local v21, "type2":I
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;

    .line 77
    nop

    .line 78
    nop

    .line 79
    nop

    .line 80
    nop

    .line 81
    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->isCaught(I)Z

    move-result v23

    .line 76
    move-object/from16 v18, v3

    move/from16 v19, v4

    move/from16 v20, v5

    move/from16 v22, v2

    invoke-direct/range {v18 .. v23}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;-><init>(IIIIZ)V

    move/from16 v1, v25
    invoke-static {v0, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->attachOpponent(Ljava/lang/Object;Ljava/lang/Object;I)V
    const/4 v1, 0x0

    .line 82
    goto :goto_e

    .line 67
    .end local v21    # "type2":I
    .end local v27    # "maxHp":I
    .end local v28    # "offset":I
    .end local v29    # "rawType1":I
    .end local v30    # "rawType2":I
    .local v1, "maxHp":I
    .local v5, "offset":I
    :cond_15
    move/from16 v27, v1

    move/from16 v28, v5

    const/4 v1, 0x0

    .end local v1    # "maxHp":I
    .end local v5    # "offset":I
    .restart local v27    # "maxHp":I
    .restart local v28    # "offset":I
    :goto_d
    const/4 v3, 0x0

    .line 140
    .end local v2    # "level":I
    .end local v4    # "species":I
    .end local v17    # "$i$a$-mapNotNull-Gen3BattleDexReader$read$3":I
    .end local v25    # "battler":I
    .end local v27    # "maxHp":I
    .end local v28    # "offset":I
    :goto_e
    if-eqz v3, :cond_16

    move-object v2, v3

    .line 142
    .local v2, "it$iv$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 140
    .local v3, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v8, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 141
    .end local v2    # "it$iv$iv":Ljava/lang/Object;
    .end local v3    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v15    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_16
    move v5, v1

    move/from16 v1, v24

    move-object/from16 v3, v26

    const/4 v4, 0x1

    .end local v14    # "element$iv$iv$iv":Ljava/lang/Object;
    goto/16 :goto_8

    .line 143
    .end local v24    # "count":I
    .end local v26    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v1, "count":I
    .local v3, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_17
    move/from16 v24, v1

    .line 144
    .end local v1    # "count":I
    .end local v11    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$forEach":I
    .restart local v24    # "count":I
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapNotNullTo":I
    move-object v1, v8

    check-cast v1, Ljava/util/List;

    .line 132
    nop

    .line 61
    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapNotNull":I
    return-object v1
.end method
