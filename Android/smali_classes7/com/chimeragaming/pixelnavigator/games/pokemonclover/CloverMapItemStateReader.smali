.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;
.super Ljava/lang/Object;
.source "CloverMapItemStateReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCloverMapItemStateReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CloverMapItemStateReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,45:1\n1#2:46\n1#2:57\n1611#3,9:47\n1863#3:56\n1864#3:58\n1620#3:59\n774#3:60\n865#3,2:61\n774#3:63\n865#3,2:64\n*S KotlinDebug\n*F\n+ 1 CloverMapItemStateReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader\n*L\n17#1:57\n17#1:47,9\n17#1:56\n17#1:58\n17#1:59\n17#1:60\n17#1:61,2\n21#1:63\n21#1:64,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u0012\n\u0002\u0008\u0002\u0018\u0000 \u00112\u00020\u0001:\u0001\u0011B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u001a\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007J\u0017\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u000c\u001a\u00020\u0008H\u0002\u00a2\u0006\u0002\u0010\rJ\u0010\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u000f\u001a\u00020\u0010H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "unclaimed",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;",
        "items",
        "flagFor",
        "",
        "item",
        "(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;)Ljava/lang/Integer;",
        "littleEndianInt",
        "bytes",
        "",
        "Companion",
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
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader$Companion;

.field private static final FLAGS_OFFSET:J = 0xee0L

.field private static final HIDDEN_ITEM_FLAG_START:I = 0x3e8


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method private final flagFor(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;)Ljava/lang/Integer;
    .locals 6
    .param p1, "item"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    .line 28
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v0

    .line 29
    const-string v1, "pickup"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getFlag()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 46
    .local v1, "it":I
    const/4 v5, 0x0

    .line 29
    .local v5, "$i$a$-takeIf-CloverMapItemStateReader$flagFor$1":I
    if-ltz v1, :cond_0

    goto :goto_0

    :cond_0
    move v2, v3

    .end local v1    # "it":I
    .end local v5    # "$i$a$-takeIf-CloverMapItemStateReader$flagFor$1":I
    :goto_0
    if-eqz v2, :cond_5

    move-object v4, v0

    goto :goto_3

    .line 30
    :cond_1
    const-string v1, "hidden"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getHiddenId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 46
    .restart local v1    # "it":I
    const/4 v5, 0x0

    .line 30
    .local v5, "$i$a$-takeIf-CloverMapItemStateReader$flagFor$2":I
    if-ltz v1, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    .end local v1    # "it":I
    .end local v5    # "$i$a$-takeIf-CloverMapItemStateReader$flagFor$2":I
    :goto_1
    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    move-object v0, v4

    :goto_2
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit16 v0, v0, 0x3e8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_3

    .line 31
    :cond_4
    nop

    .line 32
    :cond_5
    :goto_3
    return-object v4
.end method

.method private final littleEndianInt([B)I
    .locals 2
    .param p1, "bytes"    # [B

    .line 35
    const/4 v0, 0x0

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    .line 36
    const/4 v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    .line 35
    or-int/2addr v0, v1

    .line 37
    const/4 v1, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    .line 35
    or-int/2addr v0, v1

    .line 38
    const/4 v1, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    .line 35
    or-int/2addr v0, v1

    .line 38
    return v0
.end method


# virtual methods
.method public final unclaimed(Ljava/util/List;)Ljava/util/List;
    .locals 20
    .param p1, "items"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "items"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 9
    :cond_0
    nop

    .line 13
    nop

    .line 12
    nop

    .line 11
    nop

    .line 9
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v3, 0x3005008

    const/4 v5, 0x4

    invoke-virtual {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    .line 10
    if-eqz v2, :cond_14

    .line 9
    nop

    .line 10
    move-object v3, v2

    .line 46
    .local v3, "it":[B
    const/4 v4, 0x0

    .line 10
    .local v4, "$i$a$-takeIf-CloverMapItemStateReader$unclaimed$saveBlock$1":I
    array-length v6, v3

    const/4 v8, 0x1

    if-lt v6, v5, :cond_1

    move v3, v8

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .end local v3    # "it":[B
    .end local v4    # "$i$a$-takeIf-CloverMapItemStateReader$unclaimed$saveBlock$1":I
    :goto_0
    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    .line 11
    :goto_1
    if-eqz v2, :cond_14

    .line 9
    nop

    .line 11
    nop

    .line 46
    .local v2, "p0":[B
    const/4 v3, 0x0

    .local v3, "$i$f$unclaimed$stub_for_inlining":I
    const/4 v4, 0x0

    .line 11
    .local v4, "$i$a$-let-CloverMapItemStateReader$unclaimed$saveBlock$2":I
    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;->littleEndianInt([B)I

    move-result v2

    .line 12
    .end local v2    # "p0":[B
    .end local v3    # "$i$f$unclaimed$stub_for_inlining":I
    .end local v4    # "$i$a$-let-CloverMapItemStateReader$unclaimed$saveBlock$2":I
    nop

    .line 9
    nop

    .line 12
    int-to-long v2, v2

    .line 13
    nop

    .line 9
    nop

    .line 13
    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    .line 9
    nop

    .line 15
    .local v2, "saveBlock":J
    const-wide/32 v4, 0x2000000

    cmp-long v4, v4, v2

    if-gtz v4, :cond_3

    const-wide/32 v4, 0x2040000

    cmp-long v4, v2, v4

    if-gez v4, :cond_3

    move v4, v8

    goto :goto_2

    :cond_3
    const/4 v4, 0x0

    :goto_2
    if-nez v4, :cond_4

    return-object v1

    .line 17
    :cond_4
    move-object v4, v1

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 47
    .local v5, "$i$f$mapNotNull":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v4

    .local v9, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 55
    .local v10, "$i$f$mapNotNullTo":I
    move-object v11, v9

    .local v11, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 56
    .local v12, "$i$f$forEach":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_6

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v15, v14

    .local v15, "element$iv$iv":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 55
    .local v16, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object v7, v15

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    .local v7, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    const/16 v17, 0x0

    .local v17, "$i$f$unclaimed$stub_for_inlining$1":I
    const/16 v18, 0x0

    .line 17
    .local v18, "$i$a$-mapNotNull-CloverMapItemStateReader$unclaimed$flagsToCheck$1":I
    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;->flagFor(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;)Ljava/lang/Integer;

    move-result-object v7

    .line 55
    .end local v7    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    .end local v17    # "$i$f$unclaimed$stub_for_inlining$1":I
    .end local v18    # "$i$a$-mapNotNull-CloverMapItemStateReader$unclaimed$flagsToCheck$1":I
    if-eqz v7, :cond_5

    .line 57
    .local v7, "it$iv$iv":Ljava/lang/Object;
    const/16 v17, 0x0

    .line 55
    .local v17, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v6, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 56
    .end local v7    # "it$iv$iv":Ljava/lang/Object;
    .end local v15    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v17    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_5
    nop

    .end local v14    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_3

    .line 58
    :cond_6
    nop

    .line 59
    .end local v11    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$forEach":I
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapNotNullTo":I
    check-cast v6, Ljava/util/List;

    .line 47
    nop

    .end local v4    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapNotNull":I
    check-cast v6, Ljava/lang/Iterable;

    .line 17
    move-object v4, v6

    .local v4, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 60
    .local v5, "$i$f$filter":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .restart local v6    # "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 61
    .local v9, "$i$f$filterTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_7
    :goto_4
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    .local v12, "it":I
    const/4 v13, 0x0

    .line 17
    .local v13, "$i$a$-filter-CloverMapItemStateReader$unclaimed$flagsToCheck$2":I
    if-ltz v12, :cond_8

    move v12, v8

    goto :goto_5

    :cond_8
    const/4 v12, 0x0

    .line 61
    .end local v12    # "it":I
    .end local v13    # "$i$a$-filter-CloverMapItemStateReader$unclaimed$flagsToCheck$2":I
    :goto_5
    if-eqz v12, :cond_7

    invoke-interface {v6, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 62
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    :cond_9
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$filterTo":I
    check-cast v6, Ljava/util/List;

    .line 60
    nop

    .line 17
    .end local v4    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filter":I
    move-object v4, v6

    .line 18
    .local v4, "flagsToCheck":Ljava/util/List;
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_a

    return-object v1

    .line 19
    :cond_a
    move-object v5, v4

    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_13

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    .line 46
    .local v6, "it":I
    const/4 v7, 0x0

    .line 19
    .local v7, "$i$a$-maxOf-CloverMapItemStateReader$unclaimed$bytesNeeded$1":I
    div-int/lit8 v6, v6, 0x8

    .end local v6    # "it":I
    .end local v7    # "$i$a$-maxOf-CloverMapItemStateReader$unclaimed$bytesNeeded$1":I
    :cond_b
    :goto_6
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 46
    .local v7, "it":I
    const/4 v9, 0x0

    .line 19
    .local v9, "$i$a$-maxOf-CloverMapItemStateReader$unclaimed$bytesNeeded$1":I
    div-int/lit8 v7, v7, 0x8

    .end local v7    # "it":I
    .end local v9    # "$i$a$-maxOf-CloverMapItemStateReader$unclaimed$bytesNeeded$1":I
    if-ge v6, v7, :cond_b

    move v6, v7

    goto :goto_6

    :cond_c
    add-int/2addr v6, v8

    .line 20
    .local v6, "bytesNeeded":I
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v9, 0xee0

    add-long/2addr v9, v2

    invoke-virtual {v5, v9, v10, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v5

    if-nez v5, :cond_d

    return-object v1

    .line 21
    .local v5, "flags":[B
    :cond_d
    move-object v7, v1

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 63
    .local v9, "$i$f$filter":I
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/Collection;

    .local v10, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v7

    .local v11, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 64
    .local v12, "$i$f$filterTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_7
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_12

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    .local v15, "item":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    const/16 v16, 0x0

    .line 22
    .local v16, "$i$a$-filter-CloverMapItemStateReader$unclaimed$1":I
    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;->flagFor(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;)Ljava/lang/Integer;

    move-result-object v17

    if-eqz v17, :cond_10

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v17

    .line 23
    .local v17, "flag":I
    div-int/lit8 v8, v17, 0x8

    .line 24
    .local v8, "byteIndex":I
    array-length v0, v5

    if-ge v8, v0, :cond_f

    aget-byte v0, v5, v8

    rem-int/lit8 v19, v17, 0x8

    const/16 v18, 0x1

    shl-int v19, v18, v19

    and-int v0, v0, v19

    if-nez v0, :cond_e

    goto :goto_8

    :cond_e
    const/4 v0, 0x0

    goto :goto_9

    :cond_f
    const/16 v18, 0x1

    :goto_8
    move/from16 v0, v18

    goto :goto_9

    .line 22
    .end local v8    # "byteIndex":I
    .end local v17    # "flag":I
    :cond_10
    move/from16 v18, v8

    move/from16 v0, v18

    .line 64
    .end local v15    # "item":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    .end local v16    # "$i$a$-filter-CloverMapItemStateReader$unclaimed$1":I
    :goto_9
    if-eqz v0, :cond_11

    invoke-interface {v10, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_11
    move-object/from16 v0, p0

    move/from16 v8, v18

    goto :goto_7

    .line 65
    .end local v14    # "element$iv$iv":Ljava/lang/Object;
    :cond_12
    nop

    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$filterTo":I
    move-object v0, v10

    check-cast v0, Ljava/util/List;

    .line 63
    nop

    .line 21
    .end local v7    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$filter":I
    return-object v0

    .line 19
    .end local v5    # "flags":[B
    .end local v6    # "bytesNeeded":I
    :cond_13
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    .line 14
    .end local v2    # "saveBlock":J
    .end local v4    # "flagsToCheck":Ljava/util/List;
    :cond_14
    return-object v1
.end method
