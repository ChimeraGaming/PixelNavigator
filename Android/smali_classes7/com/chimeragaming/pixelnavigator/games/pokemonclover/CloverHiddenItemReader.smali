.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader;
.super Ljava/lang/Object;
.source "CloverHiddenItemReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCloverHiddenItemReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CloverHiddenItemReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,53:1\n1611#2,9:54\n1863#2:63\n1864#2:66\n1620#2:67\n1#3:64\n1#3:65\n*S KotlinDebug\n*F\n+ 1 CloverHiddenItemReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader\n*L\n21#1:54,9\n21#1:63\n21#1:66\n21#1:67\n21#1:65\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0004\u0018\u0000 \u000f2\u00020\u0001:\u0001\u000fB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007J\u0018\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\nH\u0002J\u0018\u0010\u000e\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\nH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "read",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItem;",
        "littleEndianShort",
        "",
        "bytes",
        "",
        "offset",
        "littleEndianInt",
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
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader$Companion;

.field private static final FLAGS_OFFSET:J = 0xee0L

.field private static final FLAGS_SIZE:I = 0x200

.field private static final HIDDEN_ITEM_FLAG_START:I = 0x3e8


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method private final littleEndianInt([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 42
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    .line 43
    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    .line 42
    or-int/2addr v0, v1

    .line 44
    add-int/lit8 v1, p2, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    .line 42
    or-int/2addr v0, v1

    .line 45
    add-int/lit8 v1, p2, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    .line 42
    or-int/2addr v0, v1

    .line 45
    return v0
.end method

.method private final littleEndianShort([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 39
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method


# virtual methods
.method public final read()Ljava/util/List;
    .locals 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItem;",
            ">;"
        }
    .end annotation

    .line 9
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v2, 0x2036dfc

    const/16 v4, 0x8

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-nez v1, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 10
    .local v1, "header":[B
    :cond_0
    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader;->littleEndianInt([BI)I

    move-result v3

    int-to-long v5, v3

    const-wide v7, 0xffffffffL

    and-long/2addr v5, v7

    .line 11
    .local v5, "eventsAddress":J
    const-wide/32 v9, 0x8000000

    cmp-long v3, v9, v5

    const-wide/32 v11, 0xa000000

    const/4 v14, 0x0

    if-gtz v3, :cond_1

    cmp-long v3, v5, v11

    if-gez v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    move v3, v14

    :goto_0
    if-nez v3, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 12
    :cond_2
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v15, 0x14

    invoke-virtual {v3, v5, v6, v15}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v3

    if-nez v3, :cond_3

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 13
    .local v3, "events":[B
    :cond_3
    const/4 v15, 0x3

    aget-byte v15, v3, v15

    and-int/lit16 v15, v15, 0xff

    .line 14
    .local v15, "count":I
    const/16 v13, 0x10

    invoke-direct {v0, v3, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader;->littleEndianInt([BI)I

    move-result v13

    move-wide/from16 v17, v5

    .end local v5    # "eventsAddress":J
    .local v17, "eventsAddress":J
    int-to-long v4, v13

    and-long/2addr v4, v7

    .line 15
    .local v4, "backgroundEventsAddress":J
    if-eqz v15, :cond_15

    cmp-long v9, v9, v4

    if-gtz v9, :cond_4

    cmp-long v9, v4, v11

    if-gez v9, :cond_4

    const/4 v9, 0x1

    goto :goto_1

    :cond_4
    move v9, v14

    :goto_1
    if-nez v9, :cond_5

    move-object/from16 v28, v1

    move-object/from16 v29, v3

    move-wide/from16 v33, v4

    goto/16 :goto_b

    .line 16
    :cond_5
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    mul-int/lit8 v10, v15, 0xc

    invoke-virtual {v9, v4, v5, v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v9

    if-nez v9, :cond_6

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 17
    .local v9, "entries":[B
    :cond_6
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v11, 0x3005008

    invoke-virtual {v10, v11, v12, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v10

    const-wide/16 v11, 0x0

    if-eqz v10, :cond_8

    .local v10, "it":[B
    const/4 v13, 0x0

    .line 18
    .local v13, "$i$a$-let-CloverHiddenItemReader$read$saveBlockPointer$1":I
    array-length v6, v10

    if-ge v6, v2, :cond_7

    goto :goto_2

    :cond_7
    invoke-direct {v0, v10, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader;->littleEndianInt([BI)I

    move-result v2

    int-to-long v11, v2

    and-long v6, v11, v7

    move-wide v11, v6

    .line 17
    .end local v10    # "it":[B
    .end local v13    # "$i$a$-let-CloverHiddenItemReader$read$saveBlockPointer$1":I
    :goto_2
    goto :goto_3

    .line 19
    :cond_8
    nop

    .line 17
    :goto_3
    move-wide v6, v11

    .line 20
    .local v6, "saveBlockPointer":J
    const-wide/32 v10, 0x2000000

    cmp-long v2, v10, v6

    if-gtz v2, :cond_9

    const-wide/32 v10, 0x2040000

    cmp-long v2, v6, v10

    if-gez v2, :cond_9

    const/4 v2, 0x1

    goto :goto_4

    :cond_9
    move v2, v14

    :goto_4
    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v10, 0xee0

    add-long/2addr v10, v6

    const/16 v12, 0x200

    invoke-virtual {v2, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    goto :goto_5

    :cond_a
    const/4 v2, 0x0

    .line 21
    .local v2, "flags":[B
    :goto_5
    invoke-static {v14, v15}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v10

    check-cast v10, Ljava/lang/Iterable;

    .local v10, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 54
    .local v11, "$i$f$mapNotNull":I
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    check-cast v12, Ljava/util/Collection;

    .local v12, "destination$iv$iv":Ljava/util/Collection;
    move-object v13, v10

    .local v13, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/16 v19, 0x0

    .line 62
    .local v19, "$i$f$mapNotNullTo":I
    move-object/from16 v20, v13

    .local v20, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v21, 0x0

    .line 63
    .local v21, "$i$f$forEach":I
    invoke-interface/range {v20 .. v20}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v22

    :goto_6
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_14

    move-object/from16 v23, v22

    check-cast v23, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v23 .. v23}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v23

    .local v23, "element$iv$iv$iv":I
    move/from16 v24, v23

    .local v24, "element$iv$iv":I
    const/16 v25, 0x0

    .line 62
    .local v25, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v26, v24

    .local v26, "index":I
    const/16 v27, 0x0

    .line 22
    .local v27, "$i$a$-mapNotNull-CloverHiddenItemReader$read$1":I
    mul-int/lit8 v8, v26, 0xc

    .line 23
    .local v8, "offset":I
    add-int/lit8 v28, v8, 0x5

    aget-byte v14, v9, v28

    and-int/lit16 v14, v14, 0xff

    .line 24
    .local v14, "kind":I
    move-object/from16 v28, v1

    .end local v1    # "header":[B
    .local v28, "header":[B
    add-int/lit8 v1, v8, 0xb

    move-object/from16 v29, v3

    .end local v3    # "events":[B
    .local v29, "events":[B
    array-length v3, v9

    if-ge v1, v3, :cond_12

    const/4 v1, 0x5

    if-gt v1, v14, :cond_b

    const/16 v1, 0x8

    if-ge v14, v1, :cond_c

    const/4 v3, 0x1

    goto :goto_7

    :cond_b
    const/16 v1, 0x8

    :cond_c
    const/4 v3, 0x0

    :goto_7
    if-nez v3, :cond_d

    move-object/from16 v32, v2

    move-wide/from16 v33, v4

    const/16 v16, 0x1

    goto :goto_9

    .line 25
    :cond_d
    add-int/lit8 v3, v8, 0xa

    aget-byte v3, v9, v3

    and-int/lit16 v3, v3, 0xff

    .line 26
    .local v3, "hiddenId":I
    add-int/lit16 v1, v3, 0x3e8

    .line 27
    .local v1, "flag":I
    if-eqz v2, :cond_10

    move-object/from16 v30, v2

    .line 64
    .local v30, "it":[B
    const/16 v31, 0x0

    .line 27
    .local v31, "$i$a$-let-CloverHiddenItemReader$read$1$claimed$1":I
    move-object/from16 v32, v2

    .end local v2    # "flags":[B
    .local v32, "flags":[B
    div-int/lit8 v2, v1, 0x8

    move-wide/from16 v33, v4

    move-object/from16 v4, v30

    .end local v30    # "it":[B
    .local v4, "it":[B
    .local v33, "backgroundEventsAddress":J
    array-length v5, v4

    if-ge v2, v5, :cond_e

    div-int/lit8 v2, v1, 0x8

    aget-byte v2, v4, v2

    rem-int/lit8 v5, v1, 0x8

    const/16 v16, 0x1

    shl-int v5, v16, v5

    and-int/2addr v2, v5

    if-eqz v2, :cond_f

    move/from16 v2, v16

    goto :goto_8

    :cond_e
    const/16 v16, 0x1

    :cond_f
    const/4 v2, 0x0

    goto :goto_8

    .end local v31    # "$i$a$-let-CloverHiddenItemReader$read$1$claimed$1":I
    .end local v32    # "flags":[B
    .end local v33    # "backgroundEventsAddress":J
    .restart local v2    # "flags":[B
    .local v4, "backgroundEventsAddress":J
    :cond_10
    move-object/from16 v32, v2

    move-wide/from16 v33, v4

    const/16 v16, 0x1

    .end local v2    # "flags":[B
    .end local v4    # "backgroundEventsAddress":J
    .restart local v32    # "flags":[B
    .restart local v33    # "backgroundEventsAddress":J
    const/4 v2, 0x0

    .line 28
    .local v2, "claimed":Z
    :goto_8
    if-eqz v2, :cond_11

    const/4 v4, 0x0

    goto :goto_a

    .line 29
    :cond_11
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItem;

    .line 30
    invoke-direct {v0, v9, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader;->littleEndianShort([BI)I

    move-result v5

    .line 31
    move/from16 v30, v1

    .end local v1    # "flag":I
    .local v30, "flag":I
    add-int/lit8 v1, v8, 0x2

    invoke-direct {v0, v9, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader;->littleEndianShort([BI)I

    move-result v1

    .line 32
    move/from16 v31, v2

    .end local v2    # "claimed":Z
    .local v31, "claimed":Z
    add-int/lit8 v2, v8, 0x8

    invoke-direct {v0, v9, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItemReader;->littleEndianShort([BI)I

    move-result v2

    .line 33
    nop

    .line 29
    invoke-direct {v4, v5, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverHiddenItem;-><init>(IIII)V

    .line 34
    goto :goto_a

    .line 24
    .end local v3    # "hiddenId":I
    .end local v30    # "flag":I
    .end local v31    # "claimed":Z
    .end local v32    # "flags":[B
    .end local v33    # "backgroundEventsAddress":J
    .local v2, "flags":[B
    .restart local v4    # "backgroundEventsAddress":J
    :cond_12
    move-object/from16 v32, v2

    move-wide/from16 v33, v4

    const/16 v16, 0x1

    .end local v2    # "flags":[B
    .end local v4    # "backgroundEventsAddress":J
    .restart local v32    # "flags":[B
    .restart local v33    # "backgroundEventsAddress":J
    :goto_9
    const/4 v4, 0x0

    .line 62
    .end local v8    # "offset":I
    .end local v14    # "kind":I
    .end local v26    # "index":I
    .end local v27    # "$i$a$-mapNotNull-CloverHiddenItemReader$read$1":I
    :goto_a
    if-eqz v4, :cond_13

    move-object v1, v4

    .line 65
    .local v1, "it$iv$iv":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 62
    .local v2, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v12, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 63
    .end local v1    # "it$iv$iv":Ljava/lang/Object;
    .end local v2    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v24    # "element$iv$iv":I
    .end local v25    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_13
    move-object/from16 v1, v28

    move-object/from16 v3, v29

    move-object/from16 v2, v32

    move-wide/from16 v4, v33

    const/4 v14, 0x0

    .end local v23    # "element$iv$iv$iv":I
    goto/16 :goto_6

    .line 66
    .end local v28    # "header":[B
    .end local v29    # "events":[B
    .end local v32    # "flags":[B
    .end local v33    # "backgroundEventsAddress":J
    .local v1, "header":[B
    .local v2, "flags":[B
    .local v3, "events":[B
    .restart local v4    # "backgroundEventsAddress":J
    :cond_14
    move-object/from16 v28, v1

    .line 67
    .end local v1    # "header":[B
    .end local v20    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$forEach":I
    .restart local v28    # "header":[B
    nop

    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .end local v13    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$mapNotNullTo":I
    move-object v1, v12

    check-cast v1, Ljava/util/List;

    .line 54
    nop

    .line 21
    .end local v10    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$mapNotNull":I
    return-object v1

    .line 15
    .end local v2    # "flags":[B
    .end local v6    # "saveBlockPointer":J
    .end local v9    # "entries":[B
    .end local v28    # "header":[B
    .restart local v1    # "header":[B
    :cond_15
    move-object/from16 v28, v1

    move-object/from16 v29, v3

    move-wide/from16 v33, v4

    .end local v1    # "header":[B
    .end local v3    # "events":[B
    .end local v4    # "backgroundEventsAddress":J
    .restart local v28    # "header":[B
    .restart local v29    # "events":[B
    .restart local v33    # "backgroundEventsAddress":J
    :goto_b
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1
.end method
