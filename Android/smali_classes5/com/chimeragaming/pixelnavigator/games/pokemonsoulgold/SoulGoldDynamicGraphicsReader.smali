.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader;
.super Ljava/lang/Object;
.source "SoulGoldDynamicGraphicsReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSoulGoldDynamicGraphicsReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SoulGoldDynamicGraphicsReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,30:1\n1#2:31\n1187#3,2:32\n1261#3,4:34\n503#4,7:38\n*S KotlinDebug\n*F\n+ 1 SoulGoldDynamicGraphicsReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader\n*L\n13#1:32,2\n13#1:34,4\n15#1:38,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0018\u0000 \t2\u00020\u0001:\u0001\tB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00080\u0007R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "read",
        "",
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
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader$Companion;

.field private static final DYNAMIC_GRAPHICS_COUNT:I = 0x10

.field private static final DYNAMIC_GRAPHICS_START:I = 0x14b

.field private static final OBJECT_GFX_VARS_OFFSET:J = 0x13bcL


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method


# virtual methods
.method public final read()Ljava/util/Map;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 8
    move-object/from16 v0, p0

    .line 9
    nop

    .line 8
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v2, 0x30040c4

    const/4 v4, 0x4

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    .line 9
    if-eqz v1, :cond_b

    .line 8
    nop

    .line 9
    move-object v2, v1

    .line 31
    .local v2, "it":[B
    const/4 v3, 0x0

    .line 9
    .local v3, "$i$a$-takeIf-SoulGoldDynamicGraphicsReader$read$pointer$1":I
    array-length v5, v2

    const/4 v7, 0x0

    if-lt v5, v4, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v7

    .end local v2    # "it":[B
    .end local v3    # "$i$a$-takeIf-SoulGoldDynamicGraphicsReader$read$pointer$1":I
    :goto_0
    const/4 v3, 0x0

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v3

    :goto_1
    if-eqz v1, :cond_b

    .line 8
    nop

    .line 9
    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReaderKt;->access$u32([BI)J

    move-result-wide v1

    .line 8
    nop

    .line 9
    const-wide v4, 0xffffffffL

    and-long/2addr v1, v4

    .line 8
    nop

    .line 10
    .local v1, "pointer":J
    const-wide/32 v4, 0x2000000

    cmp-long v4, v4, v1

    if-gtz v4, :cond_2

    const-wide/32 v4, 0x2040000

    cmp-long v4, v1, v4

    if-gez v4, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    move v4, v7

    :goto_2
    if-nez v4, :cond_3

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v3

    return-object v3

    .line 11
    :cond_3
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v8, 0x13bc

    add-long/2addr v8, v1

    const/16 v5, 0x20

    invoke-virtual {v4, v8, v9, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v4

    .line 12
    if-eqz v4, :cond_a

    .line 11
    nop

    .line 12
    move-object v8, v4

    .line 31
    .local v8, "it":[B
    const/4 v9, 0x0

    .line 12
    .local v9, "$i$a$-takeIf-SoulGoldDynamicGraphicsReader$read$bytes$1":I
    array-length v10, v8

    if-lt v10, v5, :cond_4

    const/4 v5, 0x1

    goto :goto_3

    :cond_4
    move v5, v7

    .end local v8    # "it":[B
    .end local v9    # "$i$a$-takeIf-SoulGoldDynamicGraphicsReader$read$bytes$1":I
    :goto_3
    if-eqz v5, :cond_5

    move-object v3, v4

    .line 11
    :cond_5
    if-eqz v3, :cond_a

    .line 13
    .local v3, "bytes":[B
    const/16 v4, 0x10

    invoke-static {v7, v4}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$associate$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 32
    .local v8, "$i$f$associate":I
    const/16 v9, 0xa

    invoke-static {v5, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-static {v9}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v9

    invoke-static {v9, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v4

    .line 33
    .local v4, "capacity$iv":I
    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-direct {v9, v4}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v9, Ljava/util/Map;

    .local v9, "destination$iv$iv":Ljava/util/Map;
    move-object v10, v5

    .local v10, "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 34
    .local v11, "$i$f$associateTo":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_4
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_6

    move-object v13, v12

    check-cast v13, Lkotlin/collections/IntIterator;

    invoke-virtual {v13}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v13

    .line 35
    .local v13, "element$iv$iv":I
    move v14, v13

    .local v14, "index":I
    const/4 v15, 0x0

    .line 14
    .local v15, "$i$a$-associate-SoulGoldDynamicGraphicsReader$read$1":I
    add-int/lit16 v6, v14, 0x14b

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    mul-int/lit8 v7, v14, 0x2

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReaderKt;->access$u16([BI)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    .line 35
    .end local v14    # "index":I
    .end local v15    # "$i$a$-associate-SoulGoldDynamicGraphicsReader$read$1":I
    invoke-virtual {v6}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v9, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v7, 0x0

    goto :goto_4

    .line 37
    .end local v13    # "element$iv$iv":I
    :cond_6
    nop

    .line 33
    .end local v9    # "destination$iv$iv":Ljava/util/Map;
    .end local v10    # "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$associateTo":I
    nop

    .line 15
    .end local v4    # "capacity$iv":I
    .end local v5    # "$this$associate$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$associate":I
    move-object v4, v9

    .local v4, "$this$filterValues$iv":Ljava/util/Map;
    const/4 v5, 0x0

    .line 38
    .local v5, "$i$f$filterValues":I
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    .line 39
    .local v6, "result$iv":Ljava/util/LinkedHashMap;
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_7
    :goto_5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 40
    .local v8, "entry$iv":Ljava/util/Map$Entry;
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    .local v9, "it":I
    const/4 v10, 0x0

    .line 15
    .local v10, "$i$a$-filterValues-SoulGoldDynamicGraphicsReader$read$2":I
    if-ltz v9, :cond_8

    const/16 v11, 0x14b

    if-ge v9, v11, :cond_8

    const/4 v9, 0x1

    goto :goto_6

    :cond_8
    const/4 v9, 0x0

    .line 40
    .end local v9    # "it":I
    .end local v10    # "$i$a$-filterValues-SoulGoldDynamicGraphicsReader$read$2":I
    :goto_6
    if-eqz v9, :cond_7

    .line 41
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v6, v9, v10}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 44
    .end local v8    # "entry$iv":Ljava/util/Map$Entry;
    :cond_9
    move-object v4, v6

    check-cast v4, Ljava/util/Map;

    .line 13
    .end local v4    # "$this$filterValues$iv":Ljava/util/Map;
    .end local v5    # "$i$f$filterValues":I
    .end local v6    # "result$iv":Ljava/util/LinkedHashMap;
    return-object v4

    .line 12
    .end local v3    # "bytes":[B
    :cond_a
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v3

    return-object v3

    .line 9
    .end local v1    # "pointer":J
    :cond_b
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    return-object v1
.end method
