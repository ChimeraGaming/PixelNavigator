.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;
.super Ljava/lang/Object;
.source "SoulGoldFlagReader.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSoulGoldFlagReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SoulGoldFlagReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,42:1\n1#2:43\n774#3:44\n865#3,2:45\n*S KotlinDebug\n*F\n+ 1 SoulGoldFlagReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader\n*L\n32#1:44\n32#1:45,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0012\n\u0000\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\"\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\t2\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010\u000c\u001a\u00020\u0007J\u0010\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "snapshot",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;",
        "unclaimed",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;",
        "items",
        "flags",
        "littleEndianInt",
        "",
        "bytes",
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
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method private final littleEndianInt([B)I
    .locals 2
    .param p1, "bytes"    # [B

    .line 37
    const/4 v0, 0x0

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    .line 38
    const/4 v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    .line 37
    or-int/2addr v0, v1

    .line 39
    const/4 v1, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    .line 37
    or-int/2addr v0, v1

    .line 40
    const/4 v1, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    .line 37
    or-int/2addr v0, v1

    .line 40
    return v0
.end method


# virtual methods
.method public final snapshot()Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;
    .locals 8

    .line 16
    nop

    .line 20
    nop

    .line 19
    nop

    .line 18
    nop

    .line 16
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x30040c4

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    .line 17
    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 16
    nop

    .line 17
    move-object v2, v0

    .line 43
    .local v2, "it":[B
    const/4 v4, 0x0

    .line 17
    .local v4, "$i$a$-takeIf-SoulGoldFlagReader$snapshot$saveBlock$1":I
    array-length v5, v2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-lt v5, v3, :cond_0

    move v2, v6

    goto :goto_0

    :cond_0
    move v2, v7

    .end local v2    # "it":[B
    .end local v4    # "$i$a$-takeIf-SoulGoldFlagReader$snapshot$saveBlock$1":I
    :goto_0
    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    .line 18
    :goto_1
    if-eqz v0, :cond_5

    .line 16
    nop

    .line 18
    nop

    .line 43
    .local v0, "p0":[B
    const/4 v2, 0x0

    .local v2, "$i$f$snapshot$stub_for_inlining":I
    const/4 v3, 0x0

    .line 18
    .local v3, "$i$a$-let-SoulGoldFlagReader$snapshot$saveBlock$2":I
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;->littleEndianInt([B)I

    move-result v0

    .line 19
    .end local v0    # "p0":[B
    .end local v2    # "$i$f$snapshot$stub_for_inlining":I
    .end local v3    # "$i$a$-let-SoulGoldFlagReader$snapshot$saveBlock$2":I
    nop

    .line 16
    nop

    .line 19
    int-to-long v2, v0

    .line 20
    nop

    .line 16
    nop

    .line 20
    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    .line 16
    nop

    .line 22
    .local v2, "saveBlock":J
    const-wide/32 v4, 0x2000000

    cmp-long v0, v4, v2

    if-gtz v0, :cond_2

    const-wide/32 v4, 0x2040000

    cmp-long v0, v2, v4

    if-gez v0, :cond_2

    goto :goto_2

    :cond_2
    move v6, v7

    :goto_2
    if-nez v6, :cond_3

    return-object v1

    .line 26
    :cond_3
    nop

    .line 23
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 24
    const-wide/16 v4, 0x1270

    add-long/2addr v4, v2

    .line 25
    nop

    .line 23
    const/16 v6, 0x2a9

    invoke-virtual {v0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    .line 26
    if-eqz v0, :cond_4

    .line 23
    nop

    .line 26
    nop

    .line 43
    .restart local v0    # "p0":[B
    const/4 v1, 0x0

    .local v1, "$i$f$snapshot$stub_for_inlining$1":I
    const/4 v4, 0x0

    .line 26
    .local v4, "$i$a$-let-SoulGoldFlagReader$snapshot$1":I
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;

    invoke-direct {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;-><init>([B)V

    move-object v1, v5

    .line 23
    .end local v0    # "p0":[B
    .end local v1    # "$i$f$snapshot$stub_for_inlining$1":I
    .end local v4    # "$i$a$-let-SoulGoldFlagReader$snapshot$1":I
    :cond_4
    return-object v1

    .line 21
    .end local v2    # "saveBlock":J
    :cond_5
    return-object v1
.end method

.method public final unclaimed(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;)Ljava/util/List;
    .locals 10
    .param p1, "items"    # Ljava/util/List;
    .param p2, "flags"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;",
            ">;"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "flags"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 44
    .local v1, "$i$f$filter":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 45
    .local v4, "$i$f$filterTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;

    .local v7, "item":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    const/4 v8, 0x0

    .line 33
    .local v8, "$i$a$-filter-SoulGoldFlagReader$unclaimed$1":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getFlag()I

    move-result v9

    if-lez v9, :cond_2

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getFlag()I

    move-result v9

    invoke-virtual {p2, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;->isSet(I)Z

    move-result v9

    if-nez v9, :cond_1

    goto :goto_1

    :cond_1
    const/4 v9, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v9, 0x1

    .line 45
    .end local v7    # "item":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    .end local v8    # "$i$a$-filter-SoulGoldFlagReader$unclaimed$1":I
    :goto_2
    if-eqz v9, :cond_0

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 46
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterTo":I
    check-cast v2, Ljava/util/List;

    .line 44
    nop

    .line 34
    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter":I
    return-object v2
.end method
