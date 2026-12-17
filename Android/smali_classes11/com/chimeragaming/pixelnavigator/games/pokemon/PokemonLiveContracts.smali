.class public final Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContracts;
.super Ljava/lang/Object;
.source "PokemonLiveContract.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPokemonLiveContract.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PokemonLiveContract.kt\ncom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContracts\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,77:1\n1202#2,2:78\n1230#2,4:80\n*S KotlinDebug\n*F\n+ 1 PokemonLiveContract.kt\ncom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContracts\n*L\n73#1:78,2\n73#1:80,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0008\u001a\u0004\u0018\u00010\u00072\u0006\u0010\t\u001a\u00020\u0006R\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContracts;",
        "",
        "<init>",
        "()V",
        "contracts",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;",
        "find",
        "gameId",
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


# static fields
.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContracts;

.field private static final contracts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 34

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContracts;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContracts;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContracts;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContracts;

    .line 73
    nop

    .line 46
    nop

    .line 47
    nop

    .line 48
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;

    .line 49
    nop

    .line 50
    nop

    .line 51
    nop

    .line 54
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->EXPANSION_COMPRESSED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    .line 48
    const-wide/32 v2, 0x2024029

    const-wide/32 v4, 0x2024284

    const/16 v6, 0x64

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;-><init>(JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;)V

    .line 56
    nop

    .line 57
    nop

    .line 58
    nop

    .line 59
    const/16 v1, 0x8

    new-array v7, v1, [I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    add-int/lit16 v3, v2, 0x820

    aput v3, v7, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 56
    :cond_0
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;

    const-wide/32 v3, 0x3005008

    const-wide/16 v5, 0xee0

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;-><init>(JJ[I)V

    .line 61
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v8, v2

    .line 62
    nop

    .line 63
    nop

    .line 64
    nop

    .line 65
    nop

    .line 66
    nop

    .line 67
    nop

    .line 68
    nop

    .line 69
    const-wide/32 v3, 0x2023bcc

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v17

    .line 70
    nop

    .line 61
    const v32, 0xffe00

    const/16 v33, 0x0

    const-wide/32 v9, 0x2023be4

    const/16 v11, 0x58

    const/4 v12, 0x0

    const/16 v13, 0x15

    const/16 v14, 0x16

    const/16 v15, 0x2a

    const/16 v16, 0x2c

    const-wide/32 v18, 0x3005008

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    invoke-direct/range {v8 .. v33}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 46
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;

    const-string v4, "pokemon_unbound"

    invoke-direct {v3, v4, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;-><init>(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    .line 45
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 73
    nop

    .local v0, "$this$associateBy$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 78
    .local v1, "$i$f$associateBy":I
    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-static {v2}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    .line 79
    .local v2, "capacity$iv":I
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v3, Ljava/util/Map;

    .local v3, "destination$iv$iv":Ljava/util/Map;
    move-object v4, v0

    .local v4, "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 80
    .local v5, "$i$f$associateByTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 81
    .local v7, "element$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;

    .local v8, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;
    const/4 v9, 0x0

    .local v9, "$i$a$-associateBy-PokemonLiveContracts$contracts$2":I
    const/4 v10, 0x0

    .line 73
    .local v10, "$i$f$contracts$stub_for_inlining":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->getGameId()Ljava/lang/String;

    move-result-object v8

    .line 81
    .end local v8    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;
    .end local v9    # "$i$a$-associateBy-PokemonLiveContracts$contracts$2":I
    .end local v10    # "$i$f$contracts$stub_for_inlining":I
    invoke-interface {v3, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 83
    .end local v7    # "element$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .line 79
    .end local v3    # "destination$iv$iv":Ljava/util/Map;
    .end local v4    # "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$associateByTo":I
    nop

    .line 73
    .end local v0    # "$this$associateBy$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$associateBy":I
    .end local v2    # "capacity$iv":I
    sput-object v3, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContracts;->contracts:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final find(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;
    .locals 1
    .param p1, "gameId"    # Ljava/lang/String;

    const-string v0, "gameId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContracts;->contracts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;

    return-object v0
.end method
