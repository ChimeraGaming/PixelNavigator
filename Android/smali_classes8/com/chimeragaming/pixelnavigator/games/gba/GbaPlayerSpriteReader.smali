.class public final Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;
.super Ljava/lang/Object;
.source "GbaPlayerSpriteReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;,
        Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGbaPlayerSpriteReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GbaPlayerSpriteReader.kt\ncom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,145:1\n1611#2,9:146\n1863#2:155\n1864#2:157\n1620#2:158\n774#2:159\n865#2,2:160\n2341#2,14:162\n295#2,2:176\n1611#2,9:178\n1863#2:187\n1864#2:189\n1620#2:190\n1755#2,3:191\n1#3:156\n1#3:188\n*S KotlinDebug\n*F\n+ 1 GbaPlayerSpriteReader.kt\ncom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader\n*L\n24#1:146,9\n24#1:155\n24#1:157\n24#1:158\n25#1:159\n25#1:160,2\n33#1:162,14\n39#1:176,2\n75#1:178,9\n75#1:187\n75#1:189\n75#1:190\n75#1:191,3\n24#1:156\n75#1:188\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u000b\u0018\u0000 !2\u00020\u0001:\u0003\u001f !B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tJ\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bJ\u0010\u0010\u000c\u001a\u00020\u00052\u0008\u0008\u0002\u0010\r\u001a\u00020\u000eJ\u001a\u0010\u000f\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u000eH\u0002J0\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00102\u0006\u0010\u0019\u001a\u00020\u000e2\u0006\u0010\u001a\u001a\u00020\u000e2\u0006\u0010\u001b\u001a\u00020\u000eH\u0002J\u0018\u0010\u001c\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u000eH\u0002J\u0010\u0010\u001d\u001a\u00020\u000e2\u0006\u0010\u001e\u001a\u00020\u000eH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "matchPlayerAtScreenCenter",
        "",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Z)V",
        "read",
        "Landroid/graphics/Bitmap;",
        "readFrame",
        "Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;",
        "hasBattleOpponentSprite",
        "minimumSize",
        "",
        "readObject",
        "Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;",
        "bytes",
        "",
        "offset",
        "setPixel",
        "",
        "pixels",
        "",
        "objectData",
        "x",
        "y",
        "color",
        "littleEndianShort",
        "gbaColor",
        "value",
        "Frame",
        "ObjectAttributes",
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
.field private static final BATTLE_OPPONENT_MAX_Y:I = 0x70

.field private static final BATTLE_OPPONENT_MIN_SIZE:I = 0x20

.field private static final BATTLE_OPPONENT_MIN_X:I = 0x68

.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Companion;

.field private static final DIMENSIONS:[[Lkotlin/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[[",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final OBJECT_ATTRIBUTE_MEMORY:J = 0x7000000L

.field private static final OBJECT_PALETTE_MEMORY:J = 0x5000200L

.field private static final OBJECT_VIDEO_MEMORY:J = 0x6010000L

.field private static final SUPPORTED_PLAYER_SIZES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final allowTallPlayerSprites:Z

.field private final matchPlayerAtScreenCenter:Z

.field private preferHigherCenterSprite:Z


# direct methods
.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Companion;

    .line 134
    const/4 v0, 0x2

    new-array v1, v0, [Lkotlin/Pair;

    const/16 v2, 0x10

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0x20

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v1, v5

    invoke-static {v3, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v6, 0x1

    aput-object v4, v1, v6

    invoke-static {v1}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->SUPPORTED_PLAYER_SIZES:Ljava/util/Set;

    .line 138
    nop

    .line 139
    const/4 v1, 0x3

    new-array v4, v1, [[Lkotlin/Pair;

    const/4 v7, 0x4

    new-array v8, v7, [Lkotlin/Pair;

    const/16 v9, 0x8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v9, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    aput-object v10, v8, v5

    invoke-static {v2, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    aput-object v10, v8, v6

    invoke-static {v3, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    aput-object v10, v8, v0

    const/16 v10, 0x40

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v10, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    aput-object v11, v8, v1

    aput-object v8, v4, v5

    .line 140
    new-array v8, v7, [Lkotlin/Pair;

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    aput-object v11, v8, v5

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    aput-object v11, v8, v6

    invoke-static {v3, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    aput-object v11, v8, v0

    invoke-static {v10, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    aput-object v11, v8, v1

    aput-object v8, v4, v6

    .line 139
    nop

    .line 141
    new-array v7, v7, [Lkotlin/Pair;

    invoke-static {v9, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    aput-object v8, v7, v5

    invoke-static {v9, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v7, v6

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v7, v0

    invoke-static {v3, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v7, v1

    aput-object v7, v4, v0

    .line 139
    nop

    .line 138
    sput-object v4, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->DIMENSIONS:[[Lkotlin/Pair;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Z)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    .param p2, "matchPlayerAtScreenCenter"    # Z

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 10
    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->matchPlayerAtScreenCenter:Z

    .line 8
    return-void
.end method

.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 8
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 10
    const/4 p2, 0x0

    .line 8
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Z)V

    .line 11
    return-void
.end method

.method private final gbaColor(I)I
    .locals 3
    .param p1, "value"    # I

    .line 114
    and-int/lit8 v0, p1, 0x1f

    mul-int/lit16 v0, v0, 0xff

    div-int/lit8 v0, v0, 0x1f

    .line 115
    ushr-int/lit8 v1, p1, 0x5

    and-int/lit8 v1, v1, 0x1f

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x1f

    .line 116
    ushr-int/lit8 v2, p1, 0xa

    and-int/lit8 v2, v2, 0x1f

    mul-int/lit16 v2, v2, 0xff

    div-int/lit8 v2, v2, 0x1f

    .line 113
    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    .line 117
    return v0
.end method

.method public static synthetic hasBattleOpponentSprite$default(Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;IILjava/lang/Object;)Z
    .locals 0

    .line 73
    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/16 p1, 0x20

    :cond_0
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->hasBattleOpponentSprite(I)Z

    move-result p0

    return p0
.end method

.method private final littleEndianShort([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 111
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final readObject([BI)Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;
    .locals 19
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 84
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    add-int/lit8 v2, p2, 0x5

    array-length v3, v1

    const/4 v4, 0x0

    if-lt v2, v3, :cond_0

    return-object v4

    .line 85
    :cond_0
    invoke-direct/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->littleEndianShort([BI)I

    move-result v2

    .line 86
    .local v2, "attribute0":I
    add-int/lit8 v3, p2, 0x2

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->littleEndianShort([BI)I

    move-result v3

    .line 87
    .local v3, "attribute1":I
    add-int/lit8 v5, p2, 0x4

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->littleEndianShort([BI)I

    move-result v5

    .line 88
    .local v5, "attribute2":I
    and-int/lit16 v6, v2, 0x100

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v6, :cond_1

    move v6, v7

    goto :goto_0

    :cond_1
    move v6, v8

    .line 89
    .local v6, "affine":Z
    :goto_0
    if-nez v6, :cond_2

    and-int/lit16 v9, v2, 0x200

    if-eqz v9, :cond_2

    return-object v4

    .line 90
    :cond_2
    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->DIMENSIONS:[[Lkotlin/Pair;

    check-cast v9, [Ljava/lang/Object;

    ushr-int/lit8 v10, v2, 0xe

    and-int/lit8 v10, v10, 0x3

    invoke-static {v9, v10}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [Lkotlin/Pair;

    if-eqz v9, :cond_6

    ushr-int/lit8 v10, v3, 0xe

    and-int/lit8 v10, v10, 0x3

    invoke-static {v9, v10}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lkotlin/Pair;

    if-nez v9, :cond_3

    goto :goto_3

    :cond_3
    move-object v4, v9

    .line 92
    .local v4, "dimensions":Lkotlin/Pair;
    new-instance v18, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;

    .line 93
    and-int/lit16 v10, v3, 0x1ff

    .line 94
    and-int/lit16 v11, v2, 0xff

    .line 95
    invoke-virtual {v4}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v12

    .line 96
    invoke-virtual {v4}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v13

    .line 97
    and-int/lit16 v14, v5, 0x3ff

    .line 98
    ushr-int/lit8 v9, v5, 0xc

    and-int/lit8 v15, v9, 0xf

    .line 99
    if-nez v6, :cond_4

    and-int/lit16 v9, v3, 0x1000

    if-eqz v9, :cond_4

    move/from16 v16, v7

    goto :goto_1

    :cond_4
    move/from16 v16, v8

    .line 100
    :goto_1
    if-nez v6, :cond_5

    and-int/lit16 v9, v3, 0x2000

    if-eqz v9, :cond_5

    move/from16 v17, v7

    goto :goto_2

    :cond_5
    move/from16 v17, v8

    .line 92
    :goto_2
    move-object/from16 v9, v18

    invoke-direct/range {v9 .. v17}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;-><init>(IIIIIIZZ)V

    return-object v18

    .line 91
    .end local v4    # "dimensions":Lkotlin/Pair;
    :cond_6
    :goto_3
    return-object v4
.end method

.method private final setPixel([ILcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;III)V
    .locals 3
    .param p1, "pixels"    # [I
    .param p2, "objectData"    # Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;
    .param p3, "x"    # I
    .param p4, "y"    # I
    .param p5, "color"    # I

    .line 105
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getFlipX()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    sub-int/2addr v0, p3

    goto :goto_0

    :cond_0
    move v0, p3

    .line 106
    .local v0, "targetX":I
    :goto_0
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getFlipY()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getHeight()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    sub-int/2addr v1, p4

    goto :goto_1

    :cond_1
    move v1, p4

    .line 107
    .local v1, "targetY":I
    :goto_1
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getWidth()I

    move-result v2

    mul-int/2addr v2, v1

    add-int/2addr v2, v0

    aput p5, p1, v2

    .line 108
    return-void
.end method


# virtual methods
.method public final hasBattleOpponentSprite(I)Z
    .locals 17
    .param p1, "minimumSize"    # I

    .line 74
    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v3, 0x7000000

    const/16 v5, 0x400

    invoke-virtual {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return v3

    .line 75
    .local v2, "oam":[B
    :cond_0
    const/16 v4, 0x80

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 178
    .local v5, "$i$f$mapNotNull":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 186
    .local v8, "$i$f$mapNotNullTo":I
    move-object v9, v7

    .local v9, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 187
    .local v10, "$i$f$forEach":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2

    move-object v12, v11

    check-cast v12, Lkotlin/collections/IntIterator;

    invoke-virtual {v12}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v12

    .local v12, "element$iv$iv$iv":I
    move v13, v12

    .local v13, "element$iv$iv":I
    const/4 v14, 0x0

    .line 186
    .local v14, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move v15, v13

    .local v15, "index":I
    const/16 v16, 0x0

    .line 75
    .local v16, "$i$a$-mapNotNull-GbaPlayerSpriteReader$hasBattleOpponentSprite$1":I
    mul-int/lit8 v3, v15, 0x8

    invoke-direct {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->readObject([BI)Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;

    move-result-object v3

    .line 186
    .end local v15    # "index":I
    .end local v16    # "$i$a$-mapNotNull-GbaPlayerSpriteReader$hasBattleOpponentSprite$1":I
    if-eqz v3, :cond_1

    .line 188
    .local v3, "it$iv$iv":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 186
    .local v15, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v6, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 187
    .end local v3    # "it$iv$iv":Ljava/lang/Object;
    .end local v13    # "element$iv$iv":I
    .end local v14    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v15    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_1
    const/4 v3, 0x0

    .end local v12    # "element$iv$iv$iv":I
    goto :goto_0

    .line 189
    :cond_2
    nop

    .line 190
    .end local v9    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$forEach":I
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapNotNullTo":I
    move-object v3, v6

    check-cast v3, Ljava/util/List;

    .line 178
    nop

    .end local v4    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapNotNull":I
    check-cast v3, Ljava/lang/Iterable;

    .line 75
    nop

    .local v3, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 191
    .local v4, "$i$f$any":I
    instance-of v5, v3, Ljava/util/Collection;

    if-eqz v5, :cond_3

    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    const/4 v3, 0x0

    goto :goto_4

    .line 192
    :cond_3
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;

    .local v7, "sprite":Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;
    const/4 v8, 0x0

    .line 76
    .local v8, "$i$a$-any-GbaPlayerSpriteReader$hasBattleOpponentSprite$2":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getX()I

    move-result v9

    const/16 v10, 0x68

    const/4 v11, 0x1

    if-gt v10, v9, :cond_5

    const/16 v10, 0xf0

    if-ge v9, v10, :cond_5

    move v9, v11

    goto :goto_1

    :cond_5
    const/4 v9, 0x0

    :goto_1
    if-eqz v9, :cond_7

    .line 77
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getY()I

    move-result v9

    if-ltz v9, :cond_6

    const/16 v10, 0x71

    if-ge v9, v10, :cond_6

    move v9, v11

    goto :goto_2

    :cond_6
    const/4 v9, 0x0

    :goto_2
    if-eqz v9, :cond_7

    .line 78
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getWidth()I

    move-result v9

    if-lt v9, v1, :cond_7

    .line 79
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getHeight()I

    move-result v9

    if-lt v9, v1, :cond_7

    move v7, v11

    goto :goto_3

    :cond_7
    const/4 v7, 0x0

    .line 192
    .end local v7    # "sprite":Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;
    .end local v8    # "$i$a$-any-GbaPlayerSpriteReader$hasBattleOpponentSprite$2":I
    :goto_3
    if-eqz v7, :cond_4

    move v3, v11

    goto :goto_4

    .line 193
    .end local v6    # "element$iv":Ljava/lang/Object;
    :cond_8
    const/4 v3, 0x0

    .line 75
    .end local v3    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$any":I
    :goto_4
    return v3
.end method

.method public final setPreferHigherCenterSprite(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->preferHigherCenterSprite:Z

    return-void
.end method

.method public final read()Landroid/graphics/Bitmap;
    .locals 1

    .line 19
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->readFrame()Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final readFrame()Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;
    .locals 27

    .line 23
    move-object/from16 v9, p0

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x7000000

    const/16 v3, 0x400

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    move-object v10, v0

    .line 24
    .local v10, "oam":[B
    const/16 v0, 0x80

    const/4 v3, 0x0

    invoke-static {v3, v0}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 146
    .local v2, "$i$f$mapNotNull":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v0

    .local v5, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 154
    .local v6, "$i$f$mapNotNullTo":I
    move-object v7, v5

    .local v7, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 155
    .local v8, "$i$f$forEach":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2

    move-object v12, v11

    check-cast v12, Lkotlin/collections/IntIterator;

    invoke-virtual {v12}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v12

    .local v12, "element$iv$iv$iv":I
    move v13, v12

    .local v13, "element$iv$iv":I
    const/4 v14, 0x0

    .line 154
    .local v14, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move v15, v13

    .local v15, "index":I
    const/16 v16, 0x0

    .line 24
    .local v16, "$i$a$-mapNotNull-GbaPlayerSpriteReader$readFrame$candidates$1":I
    mul-int/lit8 v3, v15, 0x8

    invoke-direct {v9, v10, v3}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->readObject([BI)Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;

    move-result-object v3

    .line 154
    .end local v15    # "index":I
    .end local v16    # "$i$a$-mapNotNull-GbaPlayerSpriteReader$readFrame$candidates$1":I
    if-eqz v3, :cond_1

    .line 156
    .local v3, "it$iv$iv":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 154
    .local v15, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v4, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 155
    .end local v3    # "it$iv$iv":Ljava/lang/Object;
    .end local v13    # "element$iv$iv":I
    .end local v14    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v15    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_1
    const/4 v3, 0x0

    .end local v12    # "element$iv$iv$iv":I
    goto :goto_0

    .line 157
    :cond_2
    nop

    .line 158
    .end local v7    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$forEach":I
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapNotNullTo":I
    move-object v3, v4

    check-cast v3, Ljava/util/List;

    .line 146
    nop

    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$mapNotNull":I
    check-cast v3, Ljava/lang/Iterable;

    .line 25
    move-object v0, v3

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 159
    .local v2, "$i$f$filter":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 160
    .local v5, "$i$f$filterTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;
    const/4 v12, 0x0

    .line 26
    .local v12, "$i$a$-filter-GbaPlayerSpriteReader$readFrame$candidates$2":I
    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->SUPPORTED_PLAYER_SIZES:Ljava/util/Set;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getWidth()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getHeight()I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v14, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    invoke-interface {v13, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :player_size_supported

    iget-boolean v14, v9, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->allowTallPlayerSprites:Z

    if-eqz v14, :player_size_supported

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getWidth()I

    move-result v14

    const/16 v15, 0x20

    if-ne v14, v15, :player_size_supported

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getHeight()I

    move-result v14

    const/16 v15, 0x40

    if-ne v14, v15, :player_size_supported

    const/4 v13, 0x1

    :player_size_supported
    if-eqz v13, :cond_6

    .line 27
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getX()I

    move-result v13

    if-ltz v13, :cond_4

    const/16 v14, 0xf0

    if-ge v13, v14, :cond_4

    const/4 v13, 0x1

    goto :goto_2

    :cond_4
    const/4 v13, 0x0

    :goto_2
    if-eqz v13, :cond_6

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getY()I

    move-result v13

    if-ltz v13, :cond_5

    const/16 v14, 0xa0

    if-ge v13, v14, :cond_5

    const/4 v13, 0x1

    goto :goto_3

    :cond_5
    const/4 v13, 0x0

    :goto_3
    if-eqz v13, :cond_6

    const/4 v11, 0x1

    goto :goto_4

    :cond_6
    const/4 v11, 0x0

    .line 160
    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;
    .end local v12    # "$i$a$-filter-GbaPlayerSpriteReader$readFrame$candidates$2":I
    :goto_4
    if-eqz v11, :cond_3

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 161
    .end local v7    # "element$iv$iv":Ljava/lang/Object;
    :cond_7
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterTo":I
    check-cast v3, Ljava/util/List;

    .line 159
    nop

    .line 25
    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$filter":I
    nop

    .line 24
    move-object v12, v3

    .line 29
    .local v12, "candidates":Ljava/util/List;
    iget-boolean v0, v9, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->matchPlayerAtScreenCenter:Z

    if-eqz v0, :cond_c

    .line 33
    move-object v0, v12

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$minByOrNull$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 162
    .local v2, "$i$f$minByOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 163
    .local v3, "iterator$iv":Ljava/util/Iterator;
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_8

    move-object v4, v1

    goto :goto_6

    .line 164
    :cond_8
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 165
    .local v4, "minElem$iv":Ljava/lang/Object;
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_9

    goto :goto_6

    .line 166
    :cond_9
    move-object v5, v4

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;

    .local v5, "candidate":Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;
    const/4 v6, 0x0

    .line 34
    .local v6, "$i$a$-minByOrNull-GbaPlayerSpriteReader$readFrame$player$1":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getX()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getWidth()I

    move-result v8

    int-to-float v8, v8

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v8, v13

    add-float/2addr v7, v8

    const/high16 v8, 0x42f00000    # 120.0f

    sub-float/2addr v7, v8

    .line 35
    .local v7, "deltaX":F
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getY()I

    move-result v14

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getHeight()I

    move-result v15

    add-int/2addr v14, v15

    int-to-float v14, v14

    iget-boolean v15, v9, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->preferHigherCenterSprite:Z

    if-eqz v15, :standard_center_y

    const/high16 v15, 0x42b00000    # 88.0f

    goto :center_y_ready

    :standard_center_y
    const/high16 v15, 0x42c00000    # 96.0f

    :center_y_ready

    sub-float/2addr v14, v15

    .line 36
    .local v14, "deltaY":F
    mul-float v16, v7, v7

    mul-float v18, v14, v14

    add-float v16, v16, v18

    .line 166
    .end local v5    # "candidate":Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;
    .end local v6    # "$i$a$-minByOrNull-GbaPlayerSpriteReader$readFrame$player$1":I
    .end local v7    # "deltaX":F
    .end local v14    # "deltaY":F
    move/from16 v5, v16

    .line 168
    .local v5, "minValue$iv":F
    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 169
    .local v6, "e$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;

    .local v7, "candidate":Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;
    const/4 v14, 0x0

    .line 34
    .local v14, "$i$a$-minByOrNull-GbaPlayerSpriteReader$readFrame$player$1":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getX()I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v13

    add-float/2addr v11, v1

    sub-float/2addr v11, v8

    .line 35
    .local v11, "deltaX":F
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getY()I

    move-result v1

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getHeight()I

    move-result v19

    add-int v1, v1, v19

    int-to-float v1, v1

    sub-float/2addr v1, v15

    .line 36
    .local v1, "deltaY":F
    mul-float v19, v11, v11

    mul-float v20, v1, v1

    add-float v19, v19, v20

    .line 169
    .end local v1    # "deltaY":F
    .end local v7    # "candidate":Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;
    .end local v11    # "deltaX":F
    .end local v14    # "$i$a$-minByOrNull-GbaPlayerSpriteReader$readFrame$player$1":I
    move/from16 v1, v19

    .line 170
    .local v1, "v$iv":F
    invoke-static {v5, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v7

    if-lez v7, :cond_a

    .line 171
    move-object v4, v6

    .line 172
    move v5, v1

    .line 174
    .end local v1    # "v$iv":F
    .end local v6    # "e$iv":Ljava/lang/Object;
    :cond_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_b

    .line 175
    nop

    .line 33
    .end local v0    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$minByOrNull":I
    .end local v3    # "iterator$iv":Ljava/util/Iterator;
    .end local v4    # "minElem$iv":Ljava/lang/Object;
    .end local v5    # "minValue$iv":F
    :goto_6
    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;

    move-object v2, v4

    goto :goto_9

    .line 174
    .restart local v0    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .restart local v2    # "$i$f$minByOrNull":I
    .restart local v3    # "iterator$iv":Ljava/util/Iterator;
    .restart local v4    # "minElem$iv":Ljava/lang/Object;
    .restart local v5    # "minValue$iv":F
    :cond_b
    const/4 v1, 0x0

    goto :goto_5

    .line 39
    .end local v0    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$minByOrNull":I
    .end local v3    # "iterator$iv":Ljava/util/Iterator;
    .end local v4    # "minElem$iv":Ljava/lang/Object;
    .end local v5    # "minValue$iv":F
    :cond_c
    move-object v0, v12

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 176
    .local v1, "$i$f$firstOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;

    .local v4, "it":Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;
    const/4 v5, 0x0

    .line 39
    .local v5, "$i$a$-firstOrNull-GbaPlayerSpriteReader$readFrame$player$2":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getTileIndex()I

    move-result v6

    if-nez v6, :cond_e

    const/4 v4, 0x1

    goto :goto_7

    :cond_e
    const/4 v4, 0x0

    .line 176
    .end local v4    # "it":Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;
    .end local v5    # "$i$a$-firstOrNull-GbaPlayerSpriteReader$readFrame$player$2":I
    :goto_7
    if-eqz v4, :cond_d

    goto :goto_8

    .line 177
    .end local v3    # "element$iv":Ljava/lang/Object;
    :cond_f
    const/4 v3, 0x0

    .line 39
    .end local v0    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$firstOrNull":I
    :goto_8
    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;

    move-object v2, v3

    .line 29
    :goto_9
    if-nez v2, :cond_10

    .line 40
    const/4 v0, 0x0

    return-object v0

    .line 41
    .local v2, "player":Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;
    :cond_10
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getWidth()I

    move-result v0

    const/16 v11, 0x8

    div-int/lit8 v13, v0, 0x8

    .line 42
    .local v13, "tileColumns":I
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getHeight()I

    move-result v0

    div-int/lit8 v14, v0, 0x8

    .line 43
    .local v14, "tileRows":I
    mul-int v0, v13, v14

    const/16 v15, 0x20

    mul-int/lit8 v8, v0, 0x20

    .line 44
    .local v8, "tileBytes":I
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getTileIndex()I

    move-result v1

    int-to-long v3, v1

    const-wide/16 v5, 0x20

    mul-long/2addr v3, v5

    const-wide/32 v19, 0x6010000

    add-long v3, v3, v19

    invoke-virtual {v0, v3, v4, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_11

    const/4 v0, 0x0

    return-object v0

    :cond_11
    move-object v7, v0

    .line 45
    .local v7, "graphics":[B
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getPaletteIndex()I

    move-result v1

    int-to-long v3, v1

    mul-long/2addr v3, v5

    const-wide/32 v5, 0x5000200

    add-long/2addr v3, v5

    invoke-virtual {v0, v3, v4, v15}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_12

    const/4 v0, 0x0

    return-object v0

    :cond_12
    move-object v6, v0

    .line 46
    .local v6, "paletteBytes":[B
    array-length v0, v7

    if-lt v0, v8, :cond_1a

    array-length v0, v6

    if-ge v0, v15, :cond_13

    move-object/from16 v26, v6

    move-object v1, v7

    move/from16 v16, v8

    goto/16 :goto_10

    .line 48
    :cond_13
    const/16 v0, 0x10

    new-array v1, v0, [I

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v0, :cond_15

    .line 49
    if-nez v3, :cond_14

    const/4 v4, 0x0

    goto :goto_b

    :cond_14
    mul-int/lit8 v4, v3, 0x2

    invoke-direct {v9, v6, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->littleEndianShort([BI)I

    move-result v4

    invoke-direct {v9, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->gbaColor(I)I

    move-result v4

    :goto_b
    aput v4, v1, v3

    .line 48
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_15
    move-object/from16 v17, v1

    .line 51
    .local v17, "palette":[I
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getWidth()I

    move-result v0

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v5, v0, [I

    .line 52
    .local v5, "pixels":[I
    const/4 v0, 0x0

    move v4, v0

    .local v4, "tileY":I
    :goto_c
    if-ge v4, v14, :cond_19

    .line 53
    const/4 v0, 0x0

    move v3, v0

    .local v3, "tileX":I
    :goto_d
    if-ge v3, v13, :cond_18

    .line 54
    mul-int v0, v4, v13

    add-int/2addr v0, v3

    mul-int/lit8 v18, v0, 0x20

    .line 55
    .local v18, "tileOffset":I
    const/4 v0, 0x0

    move v1, v0

    .local v1, "row":I
    :goto_e
    if-ge v1, v11, :cond_17

    .line 56
    const/4 v0, 0x0

    .local v0, "pair":I
    :goto_f
    const/4 v11, 0x4

    if-ge v0, v11, :cond_16

    .line 57
    mul-int/lit8 v11, v1, 0x4

    add-int v11, v18, v11

    add-int/2addr v11, v0

    aget-byte v11, v7, v11

    and-int/lit16 v11, v11, 0xff

    .line 58
    .local v11, "packed":I
    mul-int/lit8 v20, v3, 0x8

    mul-int/lit8 v21, v0, 0x2

    add-int v20, v20, v21

    mul-int/lit8 v21, v4, 0x8

    add-int v21, v21, v1

    and-int/lit8 v22, v11, 0xf

    aget v22, v17, v22

    move/from16 v23, v0

    .end local v0    # "pair":I
    .local v23, "pair":I
    move-object/from16 v0, p0

    move/from16 v24, v1

    .end local v1    # "row":I
    .local v24, "row":I
    move-object v1, v5

    move/from16 v25, v3

    .end local v3    # "tileX":I
    .local v25, "tileX":I
    move/from16 v3, v20

    move/from16 v20, v4

    .end local v4    # "tileY":I
    .local v20, "tileY":I
    move/from16 v4, v21

    move-object/from16 v21, v5

    .end local v5    # "pixels":[I
    .local v21, "pixels":[I
    move/from16 v5, v22

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->setPixel([ILcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;III)V

    .line 59
    mul-int/lit8 v3, v25, 0x8

    mul-int/lit8 v0, v23, 0x2

    add-int/2addr v3, v0

    const/4 v0, 0x1

    add-int/lit8 v1, v3, 0x1

    mul-int/lit8 v4, v20, 0x8

    add-int v16, v4, v24

    ushr-int/lit8 v3, v11, 0x4

    and-int/lit8 v3, v3, 0xf

    aget v22, v17, v3

    move-object/from16 v3, p0

    move-object/from16 v4, v21

    move-object v5, v2

    move-object/from16 v26, v6

    .end local v6    # "paletteBytes":[B
    .local v26, "paletteBytes":[B
    move v6, v1

    move-object v1, v7

    .end local v7    # "graphics":[B
    .local v1, "graphics":[B
    move/from16 v7, v16

    move/from16 v16, v8

    .end local v8    # "tileBytes":I
    .local v16, "tileBytes":I
    move/from16 v8, v22

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->setPixel([ILcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;III)V

    .line 56
    .end local v11    # "packed":I
    add-int/lit8 v3, v23, 0x1

    move-object v7, v1

    move v0, v3

    move/from16 v8, v16

    move/from16 v4, v20

    move-object/from16 v5, v21

    move/from16 v1, v24

    move/from16 v3, v25

    move-object/from16 v6, v26

    const/16 v11, 0x8

    .end local v23    # "pair":I
    .local v3, "pair":I
    goto :goto_f

    .end local v16    # "tileBytes":I
    .end local v20    # "tileY":I
    .end local v21    # "pixels":[I
    .end local v24    # "row":I
    .end local v25    # "tileX":I
    .end local v26    # "paletteBytes":[B
    .restart local v0    # "pair":I
    .local v1, "row":I
    .local v3, "tileX":I
    .restart local v4    # "tileY":I
    .restart local v5    # "pixels":[I
    .restart local v6    # "paletteBytes":[B
    .restart local v7    # "graphics":[B
    .restart local v8    # "tileBytes":I
    :cond_16
    move/from16 v23, v0

    move/from16 v24, v1

    move/from16 v25, v3

    move/from16 v20, v4

    move-object/from16 v21, v5

    move-object/from16 v26, v6

    move-object v1, v7

    move/from16 v16, v8

    const/4 v0, 0x1

    .line 55
    .end local v0    # "pair":I
    .end local v3    # "tileX":I
    .end local v4    # "tileY":I
    .end local v5    # "pixels":[I
    .end local v6    # "paletteBytes":[B
    .end local v7    # "graphics":[B
    .end local v8    # "tileBytes":I
    .local v1, "graphics":[B
    .restart local v16    # "tileBytes":I
    .restart local v20    # "tileY":I
    .restart local v21    # "pixels":[I
    .restart local v24    # "row":I
    .restart local v25    # "tileX":I
    .restart local v26    # "paletteBytes":[B
    add-int/lit8 v3, v24, 0x1

    move v1, v3

    move/from16 v3, v25

    const/16 v11, 0x8

    .end local v24    # "row":I
    .local v3, "row":I
    goto/16 :goto_e

    .end local v16    # "tileBytes":I
    .end local v20    # "tileY":I
    .end local v21    # "pixels":[I
    .end local v25    # "tileX":I
    .end local v26    # "paletteBytes":[B
    .local v1, "row":I
    .local v3, "tileX":I
    .restart local v4    # "tileY":I
    .restart local v5    # "pixels":[I
    .restart local v6    # "paletteBytes":[B
    .restart local v7    # "graphics":[B
    .restart local v8    # "tileBytes":I
    :cond_17
    move/from16 v24, v1

    move/from16 v25, v3

    move/from16 v20, v4

    move-object/from16 v21, v5

    move-object/from16 v26, v6

    move-object v1, v7

    move/from16 v16, v8

    const/4 v0, 0x1

    .line 53
    .end local v3    # "tileX":I
    .end local v4    # "tileY":I
    .end local v5    # "pixels":[I
    .end local v6    # "paletteBytes":[B
    .end local v7    # "graphics":[B
    .end local v8    # "tileBytes":I
    .end local v18    # "tileOffset":I
    .local v1, "graphics":[B
    .restart local v16    # "tileBytes":I
    .restart local v20    # "tileY":I
    .restart local v21    # "pixels":[I
    .restart local v25    # "tileX":I
    .restart local v26    # "paletteBytes":[B
    add-int/lit8 v3, v25, 0x1

    const/16 v11, 0x8

    .end local v25    # "tileX":I
    .restart local v3    # "tileX":I
    goto/16 :goto_d

    .end local v1    # "graphics":[B
    .end local v16    # "tileBytes":I
    .end local v20    # "tileY":I
    .end local v21    # "pixels":[I
    .end local v26    # "paletteBytes":[B
    .restart local v4    # "tileY":I
    .restart local v5    # "pixels":[I
    .restart local v6    # "paletteBytes":[B
    .restart local v7    # "graphics":[B
    .restart local v8    # "tileBytes":I
    :cond_18
    move/from16 v25, v3

    move/from16 v20, v4

    move-object/from16 v21, v5

    move-object/from16 v26, v6

    move-object v1, v7

    move/from16 v16, v8

    const/4 v0, 0x1

    .line 52
    .end local v3    # "tileX":I
    .end local v4    # "tileY":I
    .end local v5    # "pixels":[I
    .end local v6    # "paletteBytes":[B
    .end local v7    # "graphics":[B
    .end local v8    # "tileBytes":I
    .restart local v1    # "graphics":[B
    .restart local v16    # "tileBytes":I
    .restart local v20    # "tileY":I
    .restart local v21    # "pixels":[I
    .restart local v26    # "paletteBytes":[B
    add-int/lit8 v4, v20, 0x1

    const/16 v11, 0x8

    .end local v20    # "tileY":I
    .restart local v4    # "tileY":I
    goto/16 :goto_c

    .end local v1    # "graphics":[B
    .end local v16    # "tileBytes":I
    .end local v21    # "pixels":[I
    .end local v26    # "paletteBytes":[B
    .restart local v5    # "pixels":[I
    .restart local v6    # "paletteBytes":[B
    .restart local v7    # "graphics":[B
    .restart local v8    # "tileBytes":I
    :cond_19
    move/from16 v20, v4

    move-object/from16 v21, v5

    move-object/from16 v26, v6

    move-object v1, v7

    .line 64
    .end local v4    # "tileY":I
    .end local v5    # "pixels":[I
    .end local v6    # "paletteBytes":[B
    .end local v7    # "graphics":[B
    .restart local v1    # "graphics":[B
    .restart local v21    # "pixels":[I
    .restart local v26    # "paletteBytes":[B
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;

    .line 65
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getWidth()I

    move-result v3

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getHeight()I

    move-result v4

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move-object/from16 v6, v21

    .end local v21    # "pixels":[I
    .local v6, "pixels":[I
    invoke-static {v6, v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    const-string v4, "createBitmap(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getPaletteIndex()I

    move-result v4

    .line 67
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getWidth()I

    move-result v5

    .line 68
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$ObjectAttributes;->getHeight()I

    move-result v7

    .line 64
    invoke-direct {v0, v3, v4, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;-><init>(Landroid/graphics/Bitmap;III)V

    return-object v0

    .line 46
    .end local v1    # "graphics":[B
    .end local v17    # "palette":[I
    .end local v26    # "paletteBytes":[B
    .local v6, "paletteBytes":[B
    .restart local v7    # "graphics":[B
    :cond_1a
    move-object/from16 v26, v6

    move-object v1, v7

    move/from16 v16, v8

    .end local v6    # "paletteBytes":[B
    .end local v7    # "graphics":[B
    .end local v8    # "tileBytes":I
    .restart local v1    # "graphics":[B
    .restart local v16    # "tileBytes":I
    .restart local v26    # "paletteBytes":[B
    :goto_10
    const/4 v0, 0x0

    return-object v0
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;ZZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Z)V

    iput-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->allowTallPlayerSprites:Z

    return-void
.end method
