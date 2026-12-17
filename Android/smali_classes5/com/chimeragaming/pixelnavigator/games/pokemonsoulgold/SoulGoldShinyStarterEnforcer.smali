.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;
.super Ljava/lang/Object;
.source "SoulGoldShinyStarterEnforcer.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSoulGoldShinyStarterEnforcer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SoulGoldShinyStarterEnforcer.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,201:1\n1734#2,3:202\n1863#2,2:206\n1#3:205\n*S KotlinDebug\n*F\n+ 1 SoulGoldShinyStarterEnforcer.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer\n*L\n36#1:202,3\n110#1:206,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\u0008\u0000\u0018\u0000 \u001b2\u00020\u0001:\u0002\u001a\u001bB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u000c\u001a\u00020\u0007J\n\u0010\r\u001a\u0004\u0018\u00010\u000bH\u0002J\u000f\u0010\u000e\u001a\u0004\u0018\u00010\tH\u0002\u00a2\u0006\u0002\u0010\u000fJ\u0012\u0010\u0010\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u0011\u001a\u00020\tH\u0002J\u0018\u0010\u0012\u001a\u00020\u00072\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0016H\u0002J\u0018\u0010\u0017\u001a\u00020\u00162\u0006\u0010\u0018\u001a\u00020\t2\u0006\u0010\u0019\u001a\u00020\tH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "reportedVerified",
        "",
        "scanAddress",
        "",
        "poll",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;",
        "enabled",
        "enforceStarterCaseMons",
        "starterCaseAddress",
        "()Ljava/lang/Long;",
        "enforceStarterRecords",
        "starterAddress",
        "makeShinyAndMaxEvs",
        "records",
        "",
        "offset",
        "",
        "shinyValue",
        "personality",
        "trainerId",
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
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Companion;

.field private static final EV_COUNT:I = 0x6

.field private static final EV_OFFSET:I = 0x38

.field private static final EWRAM_END:J = 0x2040000L

.field private static final EWRAM_START:J = 0x2000000L

.field private static final LEVEL_OFFSET:I = 0x50

.field private static final MAXIMUM_STARTER_LEVEL:I = 0xf

.field private static final POKEMON_SIZE:I = 0x60

.field private static final SCAN_CHUNKS_PER_POLL:I = 0x10

.field private static final SCAN_CHUNK_SIZE:I = 0x400

.field private static final SCAN_OVERLAP:I = 0x340

.field private static final SHINY_MODIFIER_MASK:I = 0x4000

.field private static final SHINY_MODIFIER_WORD_OFFSET:I = 0x1e

.field private static final SPECIES_MASK:I = 0x7ff

.field private static final SPECIES_OFFSET:I = 0x20

.field private static final STARTER_CASE_POINTER:J = 0x203e2a4L

.field private static final STARTER_COUNT:I = 0x9

.field private static final STARTER_MONS_OFFSET:J = 0x1cL

.field private static final STARTER_SPECIES:[I


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private reportedVerified:Z

.field private scanAddress:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Companion;

    .line 158
    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->STARTER_SPECIES:[I

    return-void

    :array_0
    .array-data 4
        0x28a
        0x28d
        0x98
        0x9b
        0x290
        0x509
        0x9e
        0xff
        0x2d8
    .end array-data
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 2
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 8
    const-wide/32 v0, 0x2000000

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->scanAddress:J

    .line 6
    return-void
.end method

.method public static final synthetic access$getSTARTER_SPECIES$cp()[I
    .locals 1

    .line 6
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->STARTER_SPECIES:[I

    return-object v0
.end method

.method private final enforceStarterCaseMons()Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;
    .locals 14

    .line 70
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->starterCaseAddress()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .local v0, "starterAddress":J
    const/4 v2, 0x0

    .line 71
    .local v2, "$i$a$-let-SoulGoldShinyStarterEnforcer$enforceStarterCaseMons$1":I
    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->enforceStarterRecords(J)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;

    move-result-object v3

    .line 72
    .local v3, "directResult":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;
    if-eqz v3, :cond_0

    return-object v3

    .line 73
    :cond_0
    nop

    .line 70
    .end local v0    # "starterAddress":J
    .end local v2    # "$i$a$-let-SoulGoldShinyStarterEnforcer$enforceStarterCaseMons$1":I
    .end local v3    # "directResult":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;
    nop

    .line 74
    :cond_1
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x10

    if-ge v0, v1, :cond_6

    move v1, v0

    .local v1, "it":I
    const/4 v2, 0x0

    .line 75
    .local v2, "$i$a$-repeat-SoulGoldShinyStarterEnforcer$enforceStarterCaseMons$2":I
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->scanAddress:J

    const-wide/32 v5, 0x2040000

    sub-long v3, v5, v3

    long-to-int v3, v3

    .line 76
    .local v3, "remaining":I
    const-wide/32 v7, 0x2000000

    if-gtz v3, :cond_2

    .line 77
    iput-wide v7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->scanAddress:J

    .line 78
    goto :goto_1

    .line 80
    :cond_2
    const/16 v4, 0x400

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 81
    .local v4, "size":I
    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v10, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->scanAddress:J

    invoke-virtual {v9, v10, v11, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v9

    .line 82
    .local v9, "memory":[B
    if-eqz v9, :cond_4

    .line 83
    sget-object v10, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Companion;

    invoke-virtual {v10, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Companion;->findStarterBlock$app_debug([B)I

    move-result v10

    .line 84
    .local v10, "relativeStarter":I
    if-ltz v10, :cond_4

    .line 85
    iget-wide v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->scanAddress:J

    int-to-long v11, v10

    add-long/2addr v5, v11

    .line 86
    .local v5, "starterAddress":J
    iput-wide v7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->scanAddress:J

    .line 87
    invoke-direct {p0, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->enforceStarterRecords(J)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;

    move-result-object v0

    if-nez v0, :cond_3

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;->FAILED:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;

    :cond_3
    return-object v0

    .line 90
    .end local v5    # "starterAddress":J
    .end local v10    # "relativeStarter":I
    :cond_4
    iget-wide v10, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->scanAddress:J

    add-int/lit16 v12, v4, -0x340

    const/4 v13, 0x4

    invoke-static {v12, v13}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v12

    int-to-long v12, v12

    add-long/2addr v10, v12

    iput-wide v10, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->scanAddress:J

    .line 91
    iget-wide v10, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->scanAddress:J

    cmp-long v5, v10, v5

    if-ltz v5, :cond_5

    iput-wide v7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->scanAddress:J

    .line 92
    :cond_5
    nop

    .line 74
    .end local v1    # "it":I
    .end local v2    # "$i$a$-repeat-SoulGoldShinyStarterEnforcer$enforceStarterCaseMons$2":I
    .end local v3    # "remaining":I
    .end local v4    # "size":I
    .end local v9    # "memory":[B
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 93
    :cond_6
    const/4 v0, 0x0

    return-object v0
.end method

.method private final enforceStarterRecords(J)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;
    .locals 13
    .param p1, "starterAddress"    # J

    .line 103
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v1, 0x360

    invoke-virtual {v0, p1, p2, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 104
    .local v0, "records":[B
    :cond_0
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Companion;

    invoke-virtual {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Companion;->findStarterBlock$app_debug([B)I

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    .line 105
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 106
    .local v1, "changedRecords":Ljava/util/List;
    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x9

    if-ge v2, v3, :cond_3

    move v3, v2

    .local v3, "index":I
    const/4 v4, 0x0

    .line 107
    .local v4, "$i$a$-repeat-SoulGoldShinyStarterEnforcer$enforceStarterRecords$1":I
    mul-int/lit8 v5, v3, 0x60

    invoke-direct {p0, v0, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->makeShinyAndMaxEvs([BI)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object v6, v1

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 108
    :cond_2
    nop

    .line 106
    .end local v3    # "index":I
    .end local v4    # "$i$a$-repeat-SoulGoldShinyStarterEnforcer$enforceStarterRecords$1":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 109
    :cond_3
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;->VERIFIED:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;

    return-object v2

    .line 110
    :cond_4
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 206
    .local v3, "$i$f$forEach":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    .local v6, "index":I
    const/4 v7, 0x0

    .line 111
    .local v7, "$i$a$-forEach-SoulGoldShinyStarterEnforcer$enforceStarterRecords$2":I
    mul-int/lit8 v8, v6, 0x60

    .line 112
    .local v8, "offset":I
    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 113
    int-to-long v10, v8

    add-long/2addr v10, p1

    .line 114
    add-int/lit8 v12, v8, 0x60

    invoke-static {v0, v8, v12}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v12

    .line 112
    invoke-virtual {v9, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->write(J[B)Z

    move-result v9

    if-nez v9, :cond_5

    .line 116
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;->FAILED:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;

    return-object v4

    .line 117
    :cond_5
    nop

    .line 206
    .end local v6    # "index":I
    .end local v7    # "$i$a$-forEach-SoulGoldShinyStarterEnforcer$enforceStarterRecords$2":I
    .end local v8    # "offset":I
    nop

    .end local v5    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 207
    :cond_6
    nop

    .line 118
    .end local v2    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$forEach":I
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;->APPLIED:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;

    return-object v2
.end method

.method private final makeShinyAndMaxEvs([BI)Z
    .locals 18
    .param p1, "records"    # [B
    .param p2, "offset"    # I

    .line 122
    move-object/from16 v0, p1

    invoke-static/range {p1 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v1

    .line 123
    .local v1, "personality":J
    add-int/lit8 v3, p2, 0x4

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v3

    .line 124
    .local v3, "trainerId":J
    move-object/from16 v5, p0

    invoke-direct {v5, v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->shinyValue(JJ)I

    move-result v6

    const/16 v7, 0x8

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-ge v6, v7, :cond_0

    move v6, v8

    goto :goto_0

    :cond_0
    move v6, v9

    .line 125
    .local v6, "naturallyShiny":Z
    :goto_0
    add-int/lit8 v7, p2, 0x1e

    .line 126
    .local v7, "modifierOffset":I
    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v10

    .line 127
    .local v10, "modifiers":I
    if-eqz v6, :cond_1

    .line 128
    and-int/lit16 v11, v10, -0x4001

    goto :goto_1

    .line 130
    :cond_1
    or-int/lit16 v11, v10, 0x4000

    .line 127
    :goto_1
    nop

    .line 132
    .local v11, "wantedModifiers":I
    const/4 v12, 0x0

    .local v12, "changed":Z
    if-eq v10, v11, :cond_2

    goto :goto_2

    :cond_2
    move v8, v9

    .line 133
    .end local v12    # "changed":Z
    .local v8, "changed":Z
    :goto_2
    invoke-static {v0, v7, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcerKt;->access$putU16([BII)V

    .line 134
    nop

    :goto_3
    const/4 v12, 0x6

    if-ge v9, v12, :cond_4

    move v12, v9

    .local v12, "index":I
    const/4 v13, 0x0

    .line 135
    .local v13, "$i$a$-repeat-SoulGoldShinyStarterEnforcer$makeShinyAndMaxEvs$1":I
    add-int/lit8 v14, p2, 0x38

    add-int/2addr v14, v12

    .line 136
    .local v14, "evOffset":I
    aget-byte v15, v0, v14

    move-wide/from16 v16, v1

    .end local v1    # "personality":J
    .local v16, "personality":J
    const/16 v1, 0xff

    and-int/lit16 v2, v15, 0xff

    if-eq v2, v1, :cond_3

    const/4 v1, 0x1

    move v8, v1

    .line 137
    :cond_3
    const/4 v1, -0x1

    aput-byte v1, v0, v14

    .line 138
    nop

    .line 134
    .end local v12    # "index":I
    .end local v13    # "$i$a$-repeat-SoulGoldShinyStarterEnforcer$makeShinyAndMaxEvs$1":I
    .end local v14    # "evOffset":I
    add-int/lit8 v9, v9, 0x1

    move-wide/from16 v1, v16

    goto :goto_3

    .line 139
    .end local v16    # "personality":J
    .restart local v1    # "personality":J
    :cond_4
    return v8
.end method

.method private final shinyValue(JJ)I
    .locals 3
    .param p1, "personality"    # J
    .param p3, "trainerId"    # J

    .line 143
    long-to-int v0, p3

    const v1, 0xffff

    and-int/2addr v0, v1

    long-to-int v2, p3

    ushr-int/lit8 v2, v2, 0x10

    xor-int/2addr v0, v2

    .line 144
    long-to-int v2, p1

    and-int/2addr v1, v2

    .line 143
    xor-int/2addr v0, v1

    .line 144
    long-to-int v1, p1

    ushr-int/lit8 v1, v1, 0x10

    .line 143
    xor-int/2addr v0, v1

    .line 144
    return v0
.end method

.method private final starterCaseAddress()Ljava/lang/Long;
    .locals 11

    .line 97
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x203e2a4

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 98
    .local v0, "pointer":[B
    :cond_0
    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v3

    const-wide/16 v5, 0x1c

    add-long/2addr v3, v5

    .line 99
    .local v3, "address":J
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    .line 205
    .local v6, "it":J
    const/4 v8, 0x0

    .line 99
    .local v8, "$i$a$-takeIf-SoulGoldShinyStarterEnforcer$starterCaseAddress$1":I
    const-wide/32 v9, 0x2000000

    cmp-long v9, v9, v6

    if-gtz v9, :cond_1

    const-wide/32 v9, 0x2040000

    cmp-long v9, v6, v9

    if-gez v9, :cond_1

    const/4 v2, 0x1

    .end local v6    # "it":J
    .end local v8    # "$i$a$-takeIf-SoulGoldShinyStarterEnforcer$starterCaseAddress$1":I
    :cond_1
    if-eqz v2, :cond_2

    move-object v1, v5

    :cond_2
    return-object v1
.end method


# virtual methods
.method public final poll(Z)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;
    .locals 26
    .param p1, "enabled"    # Z

    .line 11
    move-object/from16 v0, p0

    const-wide/32 v1, 0x2000000

    const/4 v3, 0x0

    if-nez p1, :cond_0

    .line 12
    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->scanAddress:J

    .line 13
    return-object v3

    .line 15
    :cond_0
    nop

    .line 16
    nop

    .line 15
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v5, 0x2038dd5

    const/4 v7, 0x1

    invoke-virtual {v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v4

    .line 16
    if-eqz v4, :cond_13

    .line 15
    nop

    .line 16
    invoke-static {v4}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v4

    if-eqz v4, :cond_13

    .line 15
    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    .line 16
    nop

    .line 15
    nop

    .line 16
    const/16 v5, 0xff

    and-int/2addr v4, v5

    .line 15
    nop

    .line 17
    .local v4, "partyCount":I
    if-nez v4, :cond_1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->enforceStarterCaseMons()Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;

    move-result-object v1

    return-object v1

    .line 18
    :cond_1
    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->scanAddress:J

    .line 19
    if-eq v4, v7, :cond_2

    return-object v3

    .line 20
    :cond_2
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 21
    nop

    .line 22
    nop

    .line 20
    const-wide/32 v8, 0x203901c

    const/16 v2, 0x60

    invoke-virtual {v1, v8, v9, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-nez v1, :cond_3

    .line 23
    return-object v3

    .line 24
    .local v1, "original":[B
    :cond_3
    array-length v6, v1

    if-ge v6, v2, :cond_4

    return-object v3

    .line 25
    :cond_4
    const/16 v2, 0x50

    aget-byte v2, v1, v2

    and-int/2addr v2, v5

    .line 26
    .local v2, "level":I
    const/4 v6, 0x0

    if-gt v7, v2, :cond_5

    const/16 v10, 0x10

    if-ge v2, v10, :cond_5

    move v10, v7

    goto :goto_0

    :cond_5
    move v10, v6

    :goto_0
    if-nez v10, :cond_6

    return-object v3

    .line 27
    :cond_6
    const/16 v10, 0x20

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v10

    and-int/lit16 v10, v10, 0x7ff

    .line 28
    .local v10, "species":I
    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->STARTER_SPECIES:[I

    invoke-static {v11, v10}, Lkotlin/collections/ArraysKt;->contains([II)Z

    move-result v11

    if-nez v11, :cond_7

    return-object v3

    .line 30
    :cond_7
    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v11

    .line 31
    .local v11, "personality":J
    const/4 v13, 0x4

    invoke-static {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v13

    .line 32
    .local v13, "trainerId":J
    invoke-direct {v0, v11, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->shinyValue(JJ)I

    move-result v15

    const/16 v8, 0x8

    if-ge v15, v8, :cond_8

    move v8, v7

    goto :goto_1

    :cond_8
    move v8, v6

    .line 33
    .local v8, "naturallyShiny":Z
    :goto_1
    const/16 v9, 0x1e

    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v15

    .line 34
    .local v15, "modifiers":I
    and-int/lit16 v9, v15, 0x4000

    if-eqz v9, :cond_9

    move v9, v7

    goto :goto_2

    :cond_9
    move v9, v6

    .line 35
    .local v9, "modifierEnabled":Z
    :goto_2
    xor-int v17, v8, v9

    .line 36
    .local v17, "isShiny":Z
    const/4 v7, 0x6

    invoke-static {v6, v7}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v19

    move-object/from16 v7, v19

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$all$iv":Ljava/lang/Iterable;
    const/16 v19, 0x0

    .line 202
    .local v19, "$i$f$all":I
    instance-of v6, v7, Ljava/util/Collection;

    if-eqz v6, :cond_a

    move-object v6, v7

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_a

    const/4 v3, 0x1

    goto :goto_5

    .line 203
    :cond_a
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_d

    move-object/from16 v22, v6

    check-cast v22, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v22 .. v22}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v22

    .local v22, "element$iv":I
    move/from16 v23, v22

    .local v23, "index":I
    const/16 v24, 0x0

    .line 37
    .local v24, "$i$a$-all-SoulGoldShinyStarterEnforcer$poll$hasMaxEvs$1":I
    add-int/lit8 v25, v23, 0x38

    aget-byte v3, v1, v25

    and-int/2addr v3, v5

    if-ne v3, v5, :cond_b

    const/4 v3, 0x1

    goto :goto_4

    :cond_b
    const/4 v3, 0x0

    .line 203
    .end local v23    # "index":I
    .end local v24    # "$i$a$-all-SoulGoldShinyStarterEnforcer$poll$hasMaxEvs$1":I
    :goto_4
    if-nez v3, :cond_c

    const/4 v3, 0x0

    goto :goto_5

    :cond_c
    const/4 v3, 0x0

    goto :goto_3

    .line 204
    .end local v22    # "element$iv":I
    :cond_d
    const/4 v3, 0x1

    .line 36
    .end local v7    # "$this$all$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$all":I
    :goto_5
    nop

    .line 39
    .local v3, "hasMaxEvs":Z
    if-eqz v17, :cond_f

    if-eqz v3, :cond_f

    .line 40
    iget-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->reportedVerified:Z

    if-eqz v5, :cond_e

    const/4 v5, 0x0

    return-object v5

    .line 41
    :cond_e
    const/4 v5, 0x1

    iput-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->reportedVerified:Z

    .line 42
    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;->VERIFIED:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;

    return-object v5

    .line 45
    :cond_f
    const/4 v5, 0x0

    iput-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->reportedVerified:Z

    .line 46
    array-length v6, v1

    invoke-static {v1, v6}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v6

    const-string v7, "copyOf(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    .local v6, "updated":[B
    if-eqz v8, :cond_10

    .line 48
    and-int/lit16 v7, v15, -0x4001

    goto :goto_6

    .line 50
    :cond_10
    or-int/lit16 v7, v15, 0x4000

    .line 47
    :goto_6
    nop

    .line 52
    .local v7, "updatedModifiers":I
    const/16 v5, 0x1e

    invoke-static {v6, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcerKt;->access$putU16([BII)V

    .line 53
    const/4 v5, 0x0

    :goto_7
    move-object/from16 v16, v1

    const/4 v1, 0x6

    .end local v1    # "original":[B
    .local v16, "original":[B
    if-ge v5, v1, :cond_11

    move/from16 v18, v5

    .line 205
    .local v18, "index":I
    const/16 v19, 0x0

    .line 53
    .local v19, "$i$a$-repeat-SoulGoldShinyStarterEnforcer$poll$1":I
    add-int/lit8 v20, v18, 0x38

    const/16 v21, -0x1

    aput-byte v21, v6, v20

    .end local v18    # "index":I
    .end local v19    # "$i$a$-repeat-SoulGoldShinyStarterEnforcer$poll$1":I
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, v16

    goto :goto_7

    .line 54
    :cond_11
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    move v5, v2

    move/from16 v18, v3

    const-wide/32 v2, 0x203901c

    .end local v2    # "level":I
    .end local v3    # "hasMaxEvs":Z
    .local v5, "level":I
    .local v18, "hasMaxEvs":Z
    invoke-virtual {v1, v2, v3, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->write(J[B)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 55
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;->APPLIED:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;

    goto :goto_8

    .line 57
    :cond_12
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;->FAILED:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;

    .line 54
    :goto_8
    return-object v1

    .line 16
    .end local v4    # "partyCount":I
    .end local v5    # "level":I
    .end local v6    # "updated":[B
    .end local v7    # "updatedModifiers":I
    .end local v8    # "naturallyShiny":Z
    .end local v9    # "modifierEnabled":Z
    .end local v10    # "species":I
    .end local v11    # "personality":J
    .end local v13    # "trainerId":J
    .end local v15    # "modifiers":I
    .end local v16    # "original":[B
    .end local v17    # "isShiny":Z
    .end local v18    # "hasMaxEvs":Z
    :cond_13
    const/4 v1, 0x0

    return-object v1
.end method
