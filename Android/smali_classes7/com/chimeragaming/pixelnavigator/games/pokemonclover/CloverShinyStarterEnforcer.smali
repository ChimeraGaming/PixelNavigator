.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;
.super Ljava/lang/Object;
.source "CloverShinyStarterEnforcer.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$StarterStatus;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCloverShinyStarterEnforcer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CloverShinyStarterEnforcer.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,132:1\n1734#2,3:133\n1#3:136\n13504#4,3:137\n13504#4,3:140\n*S KotlinDebug\n*F\n+ 1 CloverShinyStarterEnforcer.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer\n*L\n40#1:133,3\n80#1:137,3\n89#1:140,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0006\u0008\u0000\u0018\u0000 \u001f2\u00020\u0001:\u0003\u001d\u001e\u001fB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0018\u0010\u0008\u001a\u0004\u0018\u00010\t2\u0006\u0010\n\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\u000cJ\u0012\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0002J\u0012\u0010\u0011\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u000f\u001a\u00020\u0010H\u0002J-\u0010\u0012\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u00132\u0006\u0010\u0014\u001a\u00020\u00102\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0016H\u0002\u00a2\u0006\u0002\u0010\u0018J3\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u0014\u001a\u00020\u00102\u000c\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u00132\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0016H\u0002\u00a2\u0006\u0002\u0010\u001cR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006 "
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "reportedVerified",
        "",
        "poll",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;",
        "enabled",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
        "inspect",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$StarterStatus;",
        "pokemon",
        "",
        "makeShinyWithMaxEvs",
        "decryptSubstructures",
        "",
        "bytes",
        "personality",
        "",
        "trainerId",
        "([BJJ)[[B",
        "encryptSubstructures",
        "",
        "logical",
        "([B[[BJJ)V",
        "StarterStatus",
        "Result",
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
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Companion;

.field private static final MAXIMUM_STARTER_LEVEL:I = 0xf

.field private static final PARTY_LEVEL_OFFSET:I = 0x54

.field private static final SUBSTRUCTURE_ORDERS:[[I


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private reportedVerified:Z


# direct methods
.method static constructor <clinit>()V
    .locals 28

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Companion;

    .line 106
    nop

    .line 107
    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v3, 0x3

    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v4

    filled-new-array {v0, v1, v3, v2}, [I

    move-result-object v5

    filled-new-array {v0, v2, v1, v3}, [I

    move-result-object v6

    filled-new-array {v0, v2, v3, v1}, [I

    move-result-object v7

    .line 108
    filled-new-array {v0, v3, v1, v2}, [I

    move-result-object v8

    .line 107
    nop

    .line 108
    filled-new-array {v0, v3, v2, v1}, [I

    move-result-object v9

    .line 107
    nop

    .line 108
    filled-new-array {v1, v0, v2, v3}, [I

    move-result-object v10

    .line 107
    nop

    .line 108
    filled-new-array {v1, v0, v3, v2}, [I

    move-result-object v11

    .line 107
    nop

    .line 109
    filled-new-array {v1, v2, v0, v3}, [I

    move-result-object v12

    .line 107
    nop

    .line 109
    filled-new-array {v1, v2, v3, v0}, [I

    move-result-object v13

    .line 107
    nop

    .line 109
    filled-new-array {v1, v3, v0, v2}, [I

    move-result-object v14

    .line 107
    nop

    .line 109
    filled-new-array {v1, v3, v2, v0}, [I

    move-result-object v15

    .line 107
    nop

    .line 110
    filled-new-array {v2, v0, v1, v3}, [I

    move-result-object v16

    .line 107
    nop

    .line 110
    filled-new-array {v2, v0, v3, v1}, [I

    move-result-object v17

    .line 107
    nop

    .line 110
    filled-new-array {v2, v1, v0, v3}, [I

    move-result-object v18

    .line 107
    nop

    .line 110
    filled-new-array {v2, v1, v3, v0}, [I

    move-result-object v19

    .line 107
    nop

    .line 111
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v20

    .line 107
    nop

    .line 111
    filled-new-array {v2, v3, v1, v0}, [I

    move-result-object v21

    .line 107
    nop

    .line 111
    filled-new-array {v3, v0, v1, v2}, [I

    move-result-object v22

    .line 107
    nop

    .line 111
    filled-new-array {v3, v0, v2, v1}, [I

    move-result-object v23

    .line 107
    nop

    .line 112
    filled-new-array {v3, v1, v0, v2}, [I

    move-result-object v24

    .line 107
    nop

    .line 112
    filled-new-array {v3, v1, v2, v0}, [I

    move-result-object v25

    .line 107
    nop

    .line 112
    filled-new-array {v3, v2, v0, v1}, [I

    move-result-object v26

    .line 107
    nop

    .line 112
    filled-new-array {v3, v2, v1, v0}, [I

    move-result-object v27

    filled-new-array/range {v4 .. v27}, [[I

    move-result-object v0

    .line 107
    nop

    .line 106
    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->SUBSTRUCTURE_ORDERS:[[I

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method private final decryptSubstructures([BJJ)[[B
    .locals 19
    .param p1, "bytes"    # [B
    .param p2, "personality"    # J
    .param p4, "trainerId"    # J

    .line 70
    move-object/from16 v0, p1

    xor-long v1, p2, p4

    .line 71
    .local v1, "key":J
    const/4 v3, 0x4

    new-array v4, v3, [[B

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/16 v7, 0xc

    if-ge v6, v3, :cond_0

    new-array v7, v7, [B

    aput-object v7, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 72
    .local v4, "physical":[[B
    :cond_0
    const/4 v6, 0x0

    .local v6, "block":I
    :goto_1
    if-ge v6, v3, :cond_4

    .line 73
    invoke-static {v5, v7}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v8

    check-cast v8, Lkotlin/ranges/IntProgression;

    invoke-static {v8, v3}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v8

    invoke-virtual {v8}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result v9

    .local v9, "wordOffset":I
    invoke-virtual {v8}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v10

    invoke-virtual {v8}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v8

    if-lez v8, :cond_1

    if-le v9, v10, :cond_2

    :cond_1
    if-gez v8, :cond_3

    if-gt v10, v9, :cond_3

    .line 74
    :cond_2
    :goto_2
    mul-int/lit8 v11, v6, 0xc

    add-int/lit8 v11, v11, 0x20

    add-int/2addr v11, v9

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v11

    .line 75
    .local v11, "encrypted":J
    aget-object v13, v4, v6

    xor-long v14, v11, v1

    invoke-static {v13, v9, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcerKt;->access$putU32([BIJ)V

    .line 73
    .end local v11    # "encrypted":J
    if-eq v9, v10, :cond_3

    add-int/2addr v9, v8

    goto :goto_2

    .line 72
    .end local v9    # "wordOffset":I
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 78
    .end local v6    # "block":I
    :cond_4
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->SUBSTRUCTURE_ORDERS:[[I

    const/16 v8, 0x18

    int-to-long v8, v8

    rem-long v8, p2, v8

    long-to-int v8, v8

    aget-object v6, v6, v8

    .line 79
    .local v6, "order":[I
    new-array v8, v3, [[B

    move v9, v5

    :goto_3
    if-ge v9, v3, :cond_5

    new-array v10, v7, [B

    aput-object v10, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    :cond_5
    move-object v3, v8

    .line 80
    .local v3, "logical":[[B
    move-object v8, v6

    .local v8, "$this$forEachIndexed$iv":[I
    const/4 v9, 0x0

    .line 137
    .local v9, "$i$f$forEachIndexed":I
    const/4 v10, 0x0

    .line 138
    .local v10, "index$iv":I
    array-length v11, v8

    move v12, v5

    :goto_4
    if-ge v12, v11, :cond_6

    aget v13, v8, v12

    .local v13, "item$iv":I
    add-int/lit8 v14, v10, 0x1

    .local v10, "physicalIndex":I
    .local v14, "index$iv":I
    move v15, v13

    .local v15, "logicalIndex":I
    const/16 v16, 0x0

    .line 80
    .local v16, "$i$a$-forEachIndexed-CloverShinyStarterEnforcer$decryptSubstructures$1":I
    aget-object v17, v4, v10

    aput-object v17, v3, v15

    .line 138
    .end local v10    # "physicalIndex":I
    .end local v15    # "logicalIndex":I
    .end local v16    # "$i$a$-forEachIndexed-CloverShinyStarterEnforcer$decryptSubstructures$1":I
    nop

    .end local v13    # "item$iv":I
    add-int/lit8 v12, v12, 0x1

    move v10, v14

    goto :goto_4

    .line 139
    .end local v14    # "index$iv":I
    .local v10, "index$iv":I
    :cond_6
    nop

    .line 81
    .end local v8    # "$this$forEachIndexed$iv":[I
    .end local v9    # "$i$f$forEachIndexed":I
    .end local v10    # "index$iv":I
    const/16 v8, 0x1c

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v8

    .line 82
    .local v8, "expected":I
    move-object v9, v3

    check-cast v9, [Ljava/lang/Object;

    array-length v10, v9

    move v11, v5

    move v12, v11

    :goto_5
    if-ge v11, v10, :cond_8

    aget-object v13, v9, v11

    check-cast v13, [B

    .line 136
    nop

    .local v13, "block":[B
    const/4 v14, 0x0

    .line 82
    .local v14, "$i$a$-sumOfInt-CloverShinyStarterEnforcer$decryptSubstructures$actual$1":I
    invoke-static {v5, v7}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v15

    check-cast v15, Lkotlin/ranges/IntProgression;

    const/4 v5, 0x2

    invoke-static {v15, v5}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v15, 0x0

    :goto_6
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_7

    move-object/from16 v17, v5

    check-cast v17, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v17 .. v17}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v17

    .line 136
    move/from16 v18, v17

    .local v18, "it":I
    const/16 v17, 0x0

    .line 82
    .local v17, "$i$a$-sumOfInt-CloverShinyStarterEnforcer$decryptSubstructures$actual$1$1":I
    move/from16 v7, v18

    .end local v18    # "it":I
    .local v7, "it":I
    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v7

    .end local v7    # "it":I
    .end local v17    # "$i$a$-sumOfInt-CloverShinyStarterEnforcer$decryptSubstructures$actual$1$1":I
    add-int/2addr v15, v7

    const/16 v7, 0xc

    goto :goto_6

    .end local v13    # "block":[B
    .end local v14    # "$i$a$-sumOfInt-CloverShinyStarterEnforcer$decryptSubstructures$actual$1":I
    :cond_7
    add-int/2addr v12, v15

    add-int/lit8 v11, v11, 0x1

    const/4 v5, 0x0

    const/16 v7, 0xc

    goto :goto_5

    :cond_8
    const v5, 0xffff

    and-int/2addr v5, v12

    .line 83
    .local v5, "actual":I
    move-object v7, v3

    check-cast v7, [[B

    .line 136
    .local v7, "it":[[B
    const/4 v9, 0x0

    .line 83
    .local v9, "$i$a$-takeIf-CloverShinyStarterEnforcer$decryptSubstructures$2":I
    if-ne v8, v5, :cond_9

    const/4 v10, 0x1

    goto :goto_7

    :cond_9
    const/4 v10, 0x0

    .end local v7    # "it":[[B
    .end local v9    # "$i$a$-takeIf-CloverShinyStarterEnforcer$decryptSubstructures$2":I
    :goto_7
    if-eqz v10, :cond_a

    move-object v7, v3

    goto :goto_8

    :cond_a
    const/4 v7, 0x0

    :goto_8
    check-cast v7, [[B

    return-object v7
.end method

.method private final encryptSubstructures([B[[BJJ)V
    .locals 21
    .param p1, "bytes"    # [B
    .param p2, "logical"    # [[B
    .param p3, "personality"    # J
    .param p5, "trainerId"    # J

    .line 87
    xor-long v0, p3, p5

    .line 88
    .local v0, "key":J
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->SUBSTRUCTURE_ORDERS:[[I

    const/16 v3, 0x18

    int-to-long v3, v3

    rem-long v3, p3, v3

    long-to-int v3, v3

    aget-object v2, v2, v3

    .line 89
    .local v2, "order":[I
    move-object v3, v2

    .local v3, "$this$forEachIndexed$iv":[I
    const/4 v4, 0x0

    .line 140
    .local v4, "$i$f$forEachIndexed":I
    const/4 v5, 0x0

    .line 141
    .local v5, "index$iv":I
    array-length v6, v3

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, v6, :cond_4

    aget v9, v3, v8

    .local v9, "item$iv":I
    add-int/lit8 v10, v5, 0x1

    .local v5, "physicalIndex":I
    .local v10, "index$iv":I
    move v11, v9

    .local v11, "logicalIndex":I
    const/4 v12, 0x0

    .line 90
    .local v12, "$i$a$-forEachIndexed-CloverShinyStarterEnforcer$encryptSubstructures$1":I
    aget-object v13, p2, v11

    .line 91
    .local v13, "block":[B
    const/16 v14, 0xc

    invoke-static {v7, v14}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v14

    check-cast v14, Lkotlin/ranges/IntProgression;

    const/4 v15, 0x4

    invoke-static {v14, v15}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v14

    invoke-virtual {v14}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result v15

    .local v15, "wordOffset":I
    invoke-virtual {v14}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v7

    invoke-virtual {v14}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v14

    if-lez v14, :cond_0

    if-le v15, v7, :cond_1

    :cond_0
    if-gez v14, :cond_2

    if-gt v7, v15, :cond_2

    .line 92
    :cond_1
    :goto_1
    mul-int/lit8 v16, v5, 0xc

    add-int/lit8 v16, v16, 0x20

    move-object/from16 v17, v2

    .end local v2    # "order":[I
    .local v17, "order":[I
    add-int v2, v16, v15

    invoke-static {v13, v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v18

    move-object/from16 v16, v3

    move/from16 v20, v4

    .end local v3    # "$this$forEachIndexed$iv":[I
    .end local v4    # "$i$f$forEachIndexed":I
    .local v16, "$this$forEachIndexed$iv":[I
    .local v20, "$i$f$forEachIndexed":I
    xor-long v3, v18, v0

    move-wide/from16 v18, v0

    move-object/from16 v0, p1

    .end local v0    # "key":J
    .local v18, "key":J
    invoke-static {v0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcerKt;->access$putU32([BIJ)V

    .line 91
    if-eq v15, v7, :cond_3

    add-int/2addr v15, v14

    move-object/from16 v3, v16

    move-object/from16 v2, v17

    move-wide/from16 v0, v18

    move/from16 v4, v20

    goto :goto_1

    .end local v16    # "$this$forEachIndexed$iv":[I
    .end local v17    # "order":[I
    .end local v18    # "key":J
    .end local v20    # "$i$f$forEachIndexed":I
    .restart local v0    # "key":J
    .restart local v2    # "order":[I
    .restart local v3    # "$this$forEachIndexed$iv":[I
    .restart local v4    # "$i$f$forEachIndexed":I
    :cond_2
    move-wide/from16 v18, v0

    move-object/from16 v17, v2

    move-object/from16 v16, v3

    move/from16 v20, v4

    move-object/from16 v0, p1

    .line 94
    .end local v0    # "key":J
    .end local v2    # "order":[I
    .end local v3    # "$this$forEachIndexed$iv":[I
    .end local v4    # "$i$f$forEachIndexed":I
    .end local v15    # "wordOffset":I
    .restart local v16    # "$this$forEachIndexed$iv":[I
    .restart local v17    # "order":[I
    .restart local v18    # "key":J
    .restart local v20    # "$i$f$forEachIndexed":I
    :cond_3
    nop

    .line 141
    .end local v5    # "physicalIndex":I
    .end local v11    # "logicalIndex":I
    .end local v12    # "$i$a$-forEachIndexed-CloverShinyStarterEnforcer$encryptSubstructures$1":I
    .end local v13    # "block":[B
    nop

    .end local v9    # "item$iv":I
    add-int/lit8 v8, v8, 0x1

    move v5, v10

    move-object/from16 v3, v16

    move-object/from16 v2, v17

    move-wide/from16 v0, v18

    move/from16 v4, v20

    const/4 v7, 0x0

    goto :goto_0

    .line 142
    .end local v10    # "index$iv":I
    .end local v16    # "$this$forEachIndexed$iv":[I
    .end local v17    # "order":[I
    .end local v18    # "key":J
    .end local v20    # "$i$f$forEachIndexed":I
    .restart local v0    # "key":J
    .restart local v2    # "order":[I
    .restart local v3    # "$this$forEachIndexed$iv":[I
    .restart local v4    # "$i$f$forEachIndexed":I
    .local v5, "index$iv":I
    :cond_4
    nop

    .line 95
    .end local v3    # "$this$forEachIndexed$iv":[I
    .end local v4    # "$i$f$forEachIndexed":I
    .end local v5    # "index$iv":I
    return-void
.end method

.method private final inspect([B)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$StarterStatus;
    .locals 16
    .param p1, "pokemon"    # [B

    .line 32
    move-object/from16 v6, p1

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v8

    .line 33
    .local v8, "personality":J
    const/4 v0, 0x4

    invoke-static {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v10

    .line 34
    .local v10, "trainerId":J
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide v2, v8

    move-wide v4, v10

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->decryptSubstructures([BJJ)[[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 35
    .local v0, "logical":[[B
    :cond_0
    nop

    .line 39
    aget-object v1, v0, v7

    const/16 v2, 0xb

    aget-byte v1, v1, v2

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v7

    .line 40
    :goto_0
    const/4 v3, 0x6

    invoke-static {v7, v3}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$all$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 133
    .local v4, "$i$f$all":I
    instance-of v5, v3, Ljava/util/Collection;

    if-eqz v5, :cond_2

    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    move v7, v2

    goto :goto_3

    .line 134
    :cond_2
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    move-object v12, v5

    check-cast v12, Lkotlin/collections/IntIterator;

    invoke-virtual {v12}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v12

    .local v12, "element$iv":I
    move v13, v12

    .local v13, "it":I
    const/4 v14, 0x0

    .line 40
    .local v14, "$i$a$-all-CloverShinyStarterEnforcer$inspect$1":I
    const/4 v15, 0x2

    aget-object v15, v0, v15

    aget-byte v15, v15, v13

    const/16 v2, 0xff

    and-int/2addr v15, v2

    if-ne v15, v2, :cond_3

    const/4 v2, 0x1

    goto :goto_2

    :cond_3
    move v2, v7

    .line 134
    .end local v13    # "it":I
    .end local v14    # "$i$a$-all-CloverShinyStarterEnforcer$inspect$1":I
    :goto_2
    if-nez v2, :cond_4

    goto :goto_3

    :cond_4
    const/4 v2, 0x1

    goto :goto_1

    .line 135
    .end local v12    # "element$iv":I
    :cond_5
    const/4 v7, 0x1

    .line 35
    .end local v3    # "$this$all$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$all":I
    :goto_3
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$StarterStatus;

    invoke-direct {v2, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$StarterStatus;-><init>(ZZ)V

    return-object v2
.end method

.method private final makeShinyWithMaxEvs([B)[B
    .locals 19
    .param p1, "pokemon"    # [B

    .line 45
    move-object/from16 v6, p1

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v15

    .line 46
    .local v15, "personality":J
    const/4 v8, 0x4

    invoke-static {v6, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v17

    .line 47
    .local v17, "trainerId":J
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide v2, v15

    move-wide/from16 v4, v17

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->decryptSubstructures([BJJ)[[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 50
    .local v0, "logical":[[B
    :cond_0
    aget-object v1, v0, v7

    aget-object v2, v0, v7

    const/16 v3, 0xb

    aget-byte v2, v2, v3

    const/4 v4, 0x1

    or-int/2addr v2, v4

    int-to-byte v2, v2

    aput-byte v2, v1, v3

    .line 53
    const/4 v1, 0x2

    aget-object v2, v0, v1

    const/4 v3, -0x1

    aput-byte v3, v2, v7

    .line 54
    aget-object v2, v0, v1

    aput-byte v3, v2, v4

    .line 55
    aget-object v2, v0, v1

    aput-byte v3, v2, v1

    .line 56
    aget-object v2, v0, v1

    const/4 v4, 0x3

    aput-byte v3, v2, v4

    .line 57
    aget-object v2, v0, v1

    aput-byte v3, v2, v8

    .line 58
    aget-object v2, v0, v1

    const/4 v4, 0x5

    aput-byte v3, v2, v4

    .line 60
    array-length v2, v6

    invoke-static {v6, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    const-string v3, "copyOf(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    .local v2, "result":[B
    move-object v3, v0

    check-cast v3, [Ljava/lang/Object;

    array-length v4, v3

    move v5, v7

    move v8, v5

    :goto_0
    if-ge v5, v4, :cond_2

    aget-object v9, v3, v5

    check-cast v9, [B

    .local v9, "block":[B
    const/4 v10, 0x0

    .line 62
    .local v10, "$i$a$-sumOfInt-CloverShinyStarterEnforcer$makeShinyWithMaxEvs$checksum$1":I
    const/16 v11, 0xc

    invoke-static {v7, v11}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v11

    check-cast v11, Lkotlin/ranges/IntProgression;

    invoke-static {v11, v1}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v11

    check-cast v11, Ljava/lang/Iterable;

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    move v12, v7

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_1

    move-object v13, v11

    check-cast v13, Lkotlin/collections/IntIterator;

    invoke-virtual {v13}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v13

    .line 136
    nop

    .local v13, "offset":I
    const/4 v14, 0x0

    .line 62
    .local v14, "$i$a$-sumOfInt-CloverShinyStarterEnforcer$makeShinyWithMaxEvs$checksum$1$1":I
    invoke-static {v9, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v13

    .end local v13    # "offset":I
    .end local v14    # "$i$a$-sumOfInt-CloverShinyStarterEnforcer$makeShinyWithMaxEvs$checksum$1$1":I
    add-int/2addr v12, v13

    goto :goto_1

    .line 61
    .end local v9    # "block":[B
    .end local v10    # "$i$a$-sumOfInt-CloverShinyStarterEnforcer$makeShinyWithMaxEvs$checksum$1":I
    :cond_1
    add-int/2addr v8, v12

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 63
    :cond_2
    nop

    .line 61
    const v1, 0xffff

    and-int/2addr v1, v8

    .line 64
    .local v1, "checksum":I
    const/16 v3, 0x1c

    invoke-static {v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcerKt;->access$putU16([BII)V

    .line 65
    move-object/from16 v8, p0

    move-object v9, v2

    move-object v10, v0

    move-wide v11, v15

    move-wide/from16 v13, v17

    invoke-direct/range {v8 .. v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->encryptSubstructures([B[[BJJ)V

    .line 66
    return-object v2
.end method


# virtual methods
.method public final poll(ZLcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;
    .locals 10
    .param p1, "enabled"    # Z
    .param p2, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    const-string v0, "location"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    nop

    .line 11
    nop

    .line 10
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x2024029

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    .line 11
    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 10
    nop

    .line 11
    invoke-static {v0}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 10
    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    .line 11
    nop

    .line 10
    nop

    .line 11
    and-int/lit16 v0, v0, 0xff

    .line 10
    nop

    .line 12
    .local v0, "partyCount":I
    if-eqz p1, :cond_b

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v2

    const/4 v4, 0x4

    if-ne v2, v4, :cond_b

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v2

    const/4 v4, 0x3

    if-eq v2, v4, :cond_0

    goto :goto_2

    .line 13
    :cond_0
    if-eq v0, v3, :cond_1

    return-object v1

    .line 15
    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v4, 0x2024284

    const/16 v6, 0x64

    invoke-virtual {v2, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    if-nez v2, :cond_2

    .line 16
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;->FAILED:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;

    return-object v1

    .line 17
    .local v2, "original":[B
    :cond_2
    array-length v7, v2

    if-ge v7, v6, :cond_3

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;->FAILED:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;

    return-object v1

    .line 18
    :cond_3
    const/16 v6, 0x54

    aget-byte v6, v2, v6

    and-int/lit16 v6, v6, 0xff

    .line 19
    .local v6, "level":I
    const/4 v7, 0x0

    if-gt v3, v6, :cond_4

    const/16 v8, 0x10

    if-ge v6, v8, :cond_4

    move v8, v3

    goto :goto_0

    :cond_4
    move v8, v7

    :goto_0
    if-nez v8, :cond_5

    return-object v1

    .line 20
    :cond_5
    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->inspect([B)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$StarterStatus;

    move-result-object v8

    if-nez v8, :cond_6

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;->FAILED:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;

    return-object v1

    .line 21
    .local v8, "status":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$StarterStatus;
    :cond_6
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$StarterStatus;->isShiny()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$StarterStatus;->getHasMaxEvs()Z

    move-result v9

    if-eqz v9, :cond_8

    .line 22
    iget-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->reportedVerified:Z

    if-eqz v4, :cond_7

    return-object v1

    .line 23
    :cond_7
    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->reportedVerified:Z

    .line 24
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;->VERIFIED:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;

    return-object v1

    .line 26
    :cond_8
    iput-boolean v7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->reportedVerified:Z

    .line 27
    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->makeShinyWithMaxEvs([B)[B

    move-result-object v1

    if-nez v1, :cond_9

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;->FAILED:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;

    return-object v1

    .line 28
    .local v1, "updated":[B
    :cond_9
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v3, v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->write(J[B)Z

    move-result v3

    if-eqz v3, :cond_a

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;->APPLIED:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;

    goto :goto_1

    :cond_a
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;->FAILED:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;

    :goto_1
    return-object v3

    .line 12
    .end local v1    # "updated":[B
    .end local v2    # "original":[B
    .end local v6    # "level":I
    .end local v8    # "status":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$StarterStatus;
    :cond_b
    :goto_2
    return-object v1

    .line 11
    .end local v0    # "partyCount":I
    :cond_c
    return-object v1
.end method
