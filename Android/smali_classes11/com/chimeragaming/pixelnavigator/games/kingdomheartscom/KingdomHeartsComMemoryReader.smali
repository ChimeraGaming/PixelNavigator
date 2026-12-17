.class public final Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;
.super Ljava/lang/Object;
.source "KingdomHeartsComMemoryReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0010\u0005\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0002\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\r\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0008J\u0008\u0010\t\u001a\u0004\u0018\u00010\nJ\u000c\u0010\u000b\u001a\u00020\u000c*\u00020\rH\u0002J\u0014\u0010\u000e\u001a\u00020\u000c*\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000cH\u0002J\u0014\u0010\u0011\u001a\u00020\u000c*\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000cH\u0002J\u0014\u0010\u0012\u001a\u00020\u0013*\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000cH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "headerMatches",
        "",
        "()Ljava/lang/Boolean;",
        "read",
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;",
        "u8",
        "",
        "",
        "u16",
        "",
        "offset",
        "s32",
        "u32",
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
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader$Companion;

.field private static final EWRAM_END:J = 0x2040000L

.field private static final EWRAM_START:J = 0x2000000L

.field private static final FIELD_RUNTIME_POINTER:J = 0x203c7acL

.field private static final FIELD_STATE_POINTER:J = 0x2039ba0L

.field private static final FIELD_STATE_SIZE:I = 0x74

.field private static final FIELD_UI_FLAGS:J = 0x3000L

.field private static final GENERATED_MAP_STATE:J = 0x203c590L

.field private static final GENERATED_MAP_STATE_SIZE:I = 0x8

.field private static final MAP_GLOBALS:J = 0x2034f1cL

.field private static final MAP_GLOBALS_SIZE:I = 0x1c

.field private static final ROM_END:J = 0xa000000L

.field private static final ROM_HEADER:J = 0x80000a0L

.field private static final ROM_START:J = 0x8000000L

.field private static final RUNTIME_UI_FLAGS:J = 0x2084L

.field private static final WORLD_NAMES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader$Companion;

    .line 116
    nop

    .line 117
    const/16 v0, 0xe

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Unknown"

    aput-object v2, v0, v1

    .line 118
    const-string v1, "Agrabah"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 117
    nop

    .line 119
    const-string v1, "Atlantica"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 117
    nop

    .line 120
    const-string v1, "Olympus Coliseum"

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 117
    nop

    .line 121
    const-string v1, "Wonderland"

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 117
    nop

    .line 122
    const-string v1, "Monstro"

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 117
    nop

    .line 123
    const-string v1, "Halloween Town"

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 117
    nop

    .line 124
    const-string v1, "Never Land"

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 117
    nop

    .line 125
    const-string v1, "Hollow Bastion"

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 117
    nop

    .line 126
    const-string v1, "Destiny Islands"

    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 117
    nop

    .line 127
    const-string v1, "Traverse Town"

    const/16 v2, 0xa

    aput-object v1, v0, v2

    .line 117
    nop

    .line 128
    const-string v1, "Twilight Town"

    const/16 v2, 0xb

    aput-object v1, v0, v2

    .line 117
    nop

    .line 129
    const-string v1, "Castle Oblivion"

    const/16 v2, 0xc

    aput-object v1, v0, v2

    .line 117
    nop

    .line 130
    const-string v1, "100 Acre Wood"

    const/16 v2, 0xd

    aput-object v1, v0, v2

    .line 117
    nop

    .line 116
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->WORLD_NAMES:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method public static final synthetic access$getWORLD_NAMES$cp()Ljava/util/List;
    .locals 1

    .line 29
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->WORLD_NAMES:Ljava/util/List;

    return-object v0
.end method

.method private final s32([BI)I
    .locals 2
    .param p1, "$this$s32"    # [B
    .param p2, "offset"    # I

    .line 112
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u16([BI)I

    move-result v0

    add-int/lit8 v1, p2, 0x2

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u16([BI)I

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    return v0
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "$this$u16"    # [B
    .param p2, "offset"    # I

    .line 110
    aget-byte v0, p1, p2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u8(B)I

    move-result v0

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u8(B)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final u32([BI)J
    .locals 4
    .param p1, "$this$u32"    # [B
    .param p2, "offset"    # I

    .line 113
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->s32([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method private final u8(B)I
    .locals 1
    .param p1, "$this$u8"    # B

    .line 109
    and-int/lit16 v0, p1, 0xff

    return v0
.end method


# virtual methods
.method public final headerMatches()Ljava/lang/Boolean;
    .locals 8

    .line 31
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x80000a0

    const/16 v3, 0x1e

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 32
    .local v0, "header":[B
    :cond_0
    const/4 v1, 0x0

    const/16 v2, 0xc

    invoke-static {v0, v1, v2}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v3

    sget-object v4, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 v3, 0x2

    new-array v3, v3, [C

    fill-array-data v3, :array_0

    invoke-static {v5, v3}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v3

    .line 33
    .local v3, "title":Ljava/lang/String;
    const/16 v4, 0x10

    invoke-static {v0, v2, v4}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v2

    sget-object v5, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v2, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v2, v6

    .line 34
    .local v2, "code":Ljava/lang/String;
    const/16 v5, 0x12

    invoke-static {v0, v4, v5}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v4

    sget-object v6, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, v4, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v4, v7

    .line 35
    .local v4, "maker":Ljava/lang/String;
    const-string v6, "KINGDOMHEART"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, "B8CE"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, "GD"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 36
    aget-byte v5, v0, v5

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u8(B)I

    move-result v5

    const/16 v6, 0x96

    if-ne v5, v6, :cond_1

    const/16 v5, 0x1c

    aget-byte v5, v0, v5

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u8(B)I

    move-result v5

    if-nez v5, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    nop

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 35
    return-object v1

    nop

    :array_0
    .array-data 2
        0x0s
        0x20s
    .end array-data
.end method

.method public final read()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    .locals 54

    .line 40
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 42
    const/4 v2, 0x4

    .line 44
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 42
    new-array v4, v2, [Lkotlin/Pair;

    const-wide/32 v5, 0x2034f1c

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/16 v6, 0x1c

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v8, 0x0

    aput-object v7, v4, v8

    .line 43
    const-wide/32 v9, 0x203c590

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/16 v9, 0x8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v7, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/4 v10, 0x1

    aput-object v9, v4, v10

    .line 42
    nop

    .line 44
    const-wide/32 v11, 0x2039ba0

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v9, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    const/4 v12, 0x2

    aput-object v11, v4, v12

    .line 42
    nop

    .line 45
    const-wide/32 v13, 0x203c7ac

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-static {v11, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v13, 0x3

    aput-object v3, v4, v13

    .line 42
    nop

    .line 41
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 47
    nop

    .line 40
    const-wide/16 v13, 0xb4

    invoke-virtual {v1, v3, v13, v14}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v1

    .line 49
    .local v1, "first":Ljava/util/Map;
    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    const/4 v4, 0x0

    if-nez v3, :cond_0

    return-object v4

    .line 50
    .local v3, "globals":[B
    :cond_0
    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-nez v5, :cond_1

    return-object v4

    .line 51
    .local v5, "generated":[B
    :cond_1
    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->selected([B)Z
    move-result v2
    if-eqz v2, :not_wood_field
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->readState(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;[B)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    move-result-object v2
    return-object v2
    :not_wood_field
    const/4 v2, 0x4

    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    if-nez v7, :cond_2

    return-object v4

    :cond_2
    invoke-direct {v0, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u32([BI)J

    move-result-wide v13

    .line 52
    .local v13, "fieldStateAddress":J
    const-wide/32 v15, 0x2000000

    cmp-long v7, v15, v13

    const-wide/32 v17, 0x2040000

    if-gtz v7, :cond_3

    cmp-long v7, v13, v17

    if-gez v7, :cond_3

    move v7, v10

    goto :goto_0

    :cond_3
    move v7, v8

    :goto_0
    if-nez v7, :cond_4

    return-object v4

    .line 53
    :cond_4
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v9, 0x74

    const/16 v2, 0xe8

    invoke-static {v7, v13, v14, v2, v9}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFieldMemory;->read(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JII)[B

    move-result-object v7

    const/4 v2, 0x4

    if-nez v7, :cond_5

    return-object v4

    .line 54
    .local v7, "field":[B
    :cond_5
    invoke-interface {v1, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    if-nez v9, :cond_6

    return-object v4

    :cond_6
    move-wide/from16 v19, v13

    .end local v13    # "fieldStateAddress":J
    .local v19, "fieldStateAddress":J
    invoke-direct {v0, v9, v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u32([BI)J

    move-result-wide v12

    .line 55
    .local v12, "runtimeAddress":J
    cmp-long v9, v15, v12

    if-gtz v9, :cond_7

    cmp-long v9, v12, v17

    if-gez v9, :cond_7

    move v9, v10

    goto :goto_1

    :cond_7
    move v9, v8

    :goto_1
    const-wide/16 v21, 0x0

    if-eqz v9, :cond_9

    .line 56
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v4, 0x44

    invoke-static {v9, v12, v13, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFieldMemory;->read(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JII)[B

    move-result-object v9

    const/4 v4, 0x0

    if-nez v9, :active_field_runtime

    return-object v4

    :active_field_runtime
    invoke-direct {v0, v9, v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u32([BI)J

    move-result-wide v23

    goto :goto_2

    :cond_8
    move-wide/from16 v23, v21

    goto :goto_2

    .line 58
    :cond_9
    return-object v4

    .line 55
    :goto_2
    nop

    .line 61
    .local v23, "runtimeFlags":J
    const-wide/32 v26, 0x80000000
    and-long v26, v23, v26
    cmp-long v9, v26, v21
    if-eqz v9, :procedural_field
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    move-object v10, v7
    move-object v11, v5
    move-wide/from16 v12, v23
    invoke-static/range {v9 .. v13}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->readState(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;[B[BJ)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    move-result-object v9
    return-object v9
    :procedural_field

    invoke-direct {v0, v3, v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u32([BI)J

    move-result-wide v36

    .line 62
    .local v36, "mapCellsAddress":J
    const/16 v9, 0xc

    invoke-direct {v0, v3, v9}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u16([BI)I

    move-result v9

    .line 63
    .local v9, "width":I
    const/16 v14, 0xe

    invoke-direct {v0, v3, v14}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u16([BI)I

    move-result v14

    .line 64
    .local v14, "height":I
    const/16 v11, 0x18

    invoke-direct {v0, v3, v11}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u32([BI)J

    move-result-wide v38

    .line 65
    .local v38, "roomDefinitionAddress":J
    aget-byte v4, v5, v2

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u8(B)I

    move-result v4

    .line 66
    .local v4, "world":I
    const/16 v27, 0x5

    aget-byte v2, v5, v27

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u8(B)I

    move-result v2

    .line 67
    .local v2, "floor":I
    const/16 v27, 0x6

    aget-byte v8, v5, v27

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u8(B)I

    move-result v8

    .line 68
    .local v8, "room":I
    cmp-long v15, v15, v36

    if-gtz v15, :cond_a

    cmp-long v15, v36, v17

    if-gez v15, :cond_a

    move v15, v10

    goto :goto_3

    :cond_a
    const/4 v15, 0x0

    :goto_3
    if-eqz v15, :cond_18

    .line 69
    const-wide/32 v15, 0x8000000

    cmp-long v15, v15, v38

    if-gtz v15, :cond_b

    const-wide/32 v15, 0xa000000

    cmp-long v15, v38, v15

    if-gez v15, :cond_b

    move v15, v10

    goto :goto_4

    :cond_b
    const/4 v15, 0x0

    :goto_4
    if-eqz v15, :cond_17

    .line 70
    if-gt v10, v9, :cond_c

    const/16 v15, 0x41

    if-ge v9, v15, :cond_c

    move v15, v10

    goto :goto_5

    :cond_c
    const/4 v15, 0x0

    :goto_5
    if-eqz v15, :cond_16

    if-gt v10, v14, :cond_d

    const/16 v15, 0x81

    if-ge v14, v15, :cond_d

    move v15, v10

    goto :goto_6

    :cond_d
    const/4 v15, 0x0

    :goto_6
    if-eqz v15, :cond_16

    if-ltz v4, :cond_e

    sget-object v15, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->WORLD_NAMES:Ljava/util/List;

    check-cast v15, Ljava/util/Collection;

    invoke-interface {v15}, Ljava/util/Collection;->size()I

    move-result v15

    if-ge v4, v15, :cond_e

    move v15, v10

    goto :goto_7

    :cond_e
    const/4 v15, 0x0

    :goto_7
    if-nez v15, :cond_f

    move-object/from16 v18, v1

    move-object/from16 v17, v3

    const/4 v3, 0x0

    goto/16 :goto_d

    .line 73
    :cond_f
    invoke-direct {v0, v7, v11}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->s32([BI)I

    move-result v11

    int-to-float v11, v11

    const/high16 v15, 0x43800000    # 256.0f

    div-float/2addr v11, v15

    .line 74
    .local v11, "playerX":F
    invoke-direct {v0, v7, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->s32([BI)I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v15

    .line 75
    .local v6, "playerY":F
    const/16 v10, 0x20

    invoke-direct {v0, v7, v10}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->s32([BI)I

    move-result v10

    int-to-float v10, v10

    div-float/2addr v10, v15

    .line 76
    .local v10, "playerZ":F
    move-object/from16 v18, v1

    const/4 v15, 0x0

    .end local v1    # "first":Ljava/util/Map;
    .local v18, "first":Ljava/util/Map;
    invoke-direct {v0, v7, v15}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->s32([BI)I

    move-result v1

    int-to-float v1, v1

    const/high16 v17, 0x43800000    # 256.0f

    div-float v1, v1, v17

    .line 77
    .local v1, "cameraX":F
    const/4 v15, 0x4

    invoke-direct {v0, v7, v15}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->s32([BI)I

    move-result v15

    int-to-float v15, v15

    div-float v15, v15, v17

    .line 78
    .local v15, "cameraY":F
    move-object/from16 v17, v3

    .end local v3    # "globals":[B
    .local v17, "globals":[B
    const/16 v3, 0x70

    invoke-direct {v0, v7, v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u32([BI)J

    move-result-wide v49

    .line 79
    .local v49, "fieldFlags":J
    sub-float v3, v11, v1

    .line 80
    .local v3, "screenX":F
    add-float v27, v6, v10

    sub-float v51, v27, v15

    .line 83
    .local v51, "screenY":F
    const/high16 v27, -0x3d800000    # -64.0f

    cmpg-float v28, v27, v3

    if-gtz v28, :cond_10

    const/high16 v28, 0x43980000    # 304.0f

    cmpg-float v28, v3, v28

    if-gtz v28, :cond_10

    const/16 v28, 0x1

    goto :goto_8

    :cond_10
    const/16 v28, 0x0

    :goto_8
    if-eqz v28, :cond_15

    cmpg-float v27, v27, v51

    if-gtz v27, :cond_11

    const/high16 v27, 0x43600000    # 224.0f

    cmpg-float v27, v51, v27

    if-gtz v27, :cond_11

    const/16 v27, 0x1

    goto :goto_9

    :cond_11
    const/16 v27, 0x0

    :goto_9
    if-nez v27, :cond_12

    move/from16 v53, v3

    goto :goto_c

    .line 85
    :cond_12
    new-instance v52, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;

    .line 86
    new-instance v41, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    .line 87
    nop

    .line 88
    nop

    .line 89
    nop

    .line 90
    move/from16 v53, v3

    const/4 v3, 0x2

    .end local v3    # "screenX":F
    .local v53, "screenX":F
    invoke-direct {v0, v5, v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u16([BI)I

    move-result v29

    .line 91
    nop

    .line 92
    nop

    .line 93
    nop

    .line 94
    nop

    .line 86
    move-object/from16 v25, v41

    move/from16 v26, v4

    move/from16 v27, v2

    move/from16 v28, v8

    move-wide/from16 v30, v36

    move-wide/from16 v32, v38

    move/from16 v34, v9

    move/from16 v35, v14

    invoke-direct/range {v25 .. v35}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;-><init>(IIIIJJII)V

    .line 96
    nop

    .line 97
    nop

    .line 98
    nop

    .line 99
    nop

    .line 100
    nop

    .line 101
    const/16 v3, 0x2c

    aget-byte v3, v7, v3

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->u8(B)I

    move-result v47

    .line 104
    const-wide/16 v25, 0x3000

    and-long v25, v49, v25

    cmp-long v3, v25, v21

    if-nez v3, :cond_14

    .line 105
    const-wide/16 v25, 0x2084

    and-long v25, v23, v25

    cmp-long v3, v25, v21

    if-eqz v3, :cond_13

    goto :goto_a

    :cond_13
    const/16 v48, 0x0

    goto :goto_b

    :cond_14
    :goto_a
    const/16 v48, 0x1

    .line 85
    :goto_b
    move-object/from16 v40, v52

    move/from16 v42, v11

    move/from16 v43, v6

    move/from16 v44, v10

    move/from16 v45, v1

    move/from16 v46, v15

    invoke-direct/range {v40 .. v48}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;-><init>(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;FFFFFIZ)V

    return-object v52

    .line 83
    .end local v53    # "screenX":F
    .restart local v3    # "screenX":F
    :cond_15
    move/from16 v53, v3

    .end local v3    # "screenX":F
    .restart local v53    # "screenX":F
    :goto_c
    const/4 v3, 0x0

    return-object v3

    .line 70
    .end local v6    # "playerY":F
    .end local v10    # "playerZ":F
    .end local v11    # "playerX":F
    .end local v15    # "cameraY":F
    .end local v17    # "globals":[B
    .end local v18    # "first":Ljava/util/Map;
    .end local v49    # "fieldFlags":J
    .end local v51    # "screenY":F
    .end local v53    # "screenX":F
    .local v1, "first":Ljava/util/Map;
    .local v3, "globals":[B
    :cond_16
    move-object/from16 v18, v1

    move-object/from16 v17, v3

    const/4 v3, 0x0

    .end local v1    # "first":Ljava/util/Map;
    .end local v3    # "globals":[B
    .restart local v17    # "globals":[B
    .restart local v18    # "first":Ljava/util/Map;
    goto :goto_d

    .line 69
    .end local v17    # "globals":[B
    .end local v18    # "first":Ljava/util/Map;
    .restart local v1    # "first":Ljava/util/Map;
    .restart local v3    # "globals":[B
    :cond_17
    move-object/from16 v18, v1

    move-object/from16 v17, v3

    const/4 v3, 0x0

    .end local v1    # "first":Ljava/util/Map;
    .end local v3    # "globals":[B
    .restart local v17    # "globals":[B
    .restart local v18    # "first":Ljava/util/Map;
    goto :goto_d

    .line 68
    .end local v17    # "globals":[B
    .end local v18    # "first":Ljava/util/Map;
    .restart local v1    # "first":Ljava/util/Map;
    .restart local v3    # "globals":[B
    :cond_18
    move-object/from16 v18, v1

    move-object/from16 v17, v3

    const/4 v3, 0x0

    .line 71
    .end local v1    # "first":Ljava/util/Map;
    .end local v3    # "globals":[B
    .restart local v17    # "globals":[B
    .restart local v18    # "first":Ljava/util/Map;
    :goto_d
    return-object v3
.end method
