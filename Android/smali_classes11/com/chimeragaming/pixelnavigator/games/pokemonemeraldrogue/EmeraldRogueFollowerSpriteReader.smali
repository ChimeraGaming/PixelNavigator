.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;
.super Ljava/lang/Object;
.source "EmeraldRogueFollowerSpriteReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$CacheKey;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEmeraldRogueFollowerSpriteReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EmeraldRogueFollowerSpriteReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,154:1\n1#2:155\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00009\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u000f*\u0001\u0007\u0008\u0000\u0018\u0000  2\u00020\u0001:\u0002\u001f B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0018\u0010\t\u001a\u0004\u0018\u00010\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eJ\u001a\u0010\u000f\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u000cH\u0002J\u0018\u0010\u0014\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u000cH\u0002J*\u0010\u0015\u001a\u0004\u0018\u00010\n2\u0006\u0010\u0016\u001a\u00020\u00102\u0006\u0010\u0017\u001a\u00020\u00102\u0006\u0010\u0018\u001a\u00020\u000c2\u0006\u0010\u0019\u001a\u00020\u000cH\u0002J\u0010\u0010\u001a\u001a\u00020\u000c2\u0006\u0010\u001b\u001a\u00020\u000cH\u0002J\u0014\u0010\u001c\u001a\u00020\u000c*\u00020\u00102\u0006\u0010\u001d\u001a\u00020\u000cH\u0002J\u0014\u0010\u001e\u001a\u00020\u0012*\u00020\u00102\u0006\u0010\u001d\u001a\u00020\u000cH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0008\u00a8\u0006!"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "cache",
        "com/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$cache$1",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$cache$1;",
        "read",
        "Landroid/graphics/Bitmap;",
        "speciesId",
        "",
        "shiny",
        "",
        "readRom",
        "",
        "address",
        "",
        "byteCount",
        "isRomRange",
        "decode4bpp",
        "graphics",
        "paletteBytes",
        "width",
        "height",
        "gbaColor",
        "value",
        "u16",
        "offset",
        "u32",
        "CacheKey",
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
.field public static final BYTES_PER_4BPP_TILE:I = 0x20
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CACHE_ENTRY_COUNT:I = 0x40
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$Companion;

.field public static final FIRST_IMAGE_ENTRY_BYTES:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FOLLOW_MON_ENTRY_SIZE:I = 0xc
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FOLLOW_MON_GRAPHICS_TABLE:J = 0x8af98d0L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FRAME_POINTER_OFFSET:I = 0x0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FRAME_SIZE_OFFSET:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GRAPHICS_HEIGHT_OFFSET:I = 0xa
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GRAPHICS_INFO_BYTES:I = 0x20
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GRAPHICS_INFO_POINTER_OFFSET:I = 0x0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GRAPHICS_SIZE_OFFSET:I = 0x6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GRAPHICS_WIDTH_OFFSET:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final IMAGE_TABLE_POINTER_OFFSET:I = 0x1c
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_FRAME_BYTES:I = 0x800
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_INTERNAL_SPECIES:I = 0x625
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_READ_BYTES:I = 0x400
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MIN_FRAME_BYTES:I = 0x200
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final NORMAL_PALETTE_POINTER_OFFSET:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PALETTE_BYTES:I = 0x20
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PALETTE_COLOR_COUNT:I = 0x10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PIXELS_PER_4BPP_BYTE:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROM_END:J = 0x9ffffffL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROM_START:J = 0x8000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SHINY_PALETTE_POINTER_OFFSET:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SPECIES_NONE:I = 0x0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TILE_SIZE:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TRANSPARENT_PALETTE_INDEX:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final VALID_FOLLOWER_DIMENSIONS:Ljava/util/Set;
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
.field private final cache:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$cache$1;

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$Companion;

    .line 151
    const/4 v0, 0x2

    new-array v0, v0, [Lkotlin/Pair;

    const/16 v1, 0x20

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/16 v1, 0x40

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->VALID_FOLLOWER_DIMENSIONS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 22
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$cache$1;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$cache$1;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->cache:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$cache$1;

    .line 17
    return-void
.end method

.method public static final synthetic access$getVALID_FOLLOWER_DIMENSIONS$cp()Ljava/util/Set;
    .locals 1

    .line 17
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->VALID_FOLLOWER_DIMENSIONS:Ljava/util/Set;

    return-object v0
.end method

.method private final decode4bpp([B[BII)Landroid/graphics/Bitmap;
    .locals 20
    .param p1, "graphics"    # [B
    .param p2, "paletteBytes"    # [B
    .param p3, "width"    # I
    .param p4, "height"    # I

    .line 83
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    array-length v5, v1

    mul-int v6, v3, v4

    div-int/lit8 v6, v6, 0x2

    if-ne v5, v6, :cond_7

    array-length v5, v2

    const/16 v6, 0x20

    if-eq v5, v6, :cond_0

    goto/16 :goto_6

    .line 86
    :cond_0
    const/16 v5, 0x10

    new-array v7, v5, [I

    const/4 v8, 0x0

    move v9, v8

    :goto_0
    if-ge v9, v5, :cond_2

    .line 87
    if-nez v9, :cond_1

    move v10, v8

    goto :goto_1

    :cond_1
    mul-int/lit8 v10, v9, 0x2

    invoke-direct {v0, v2, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->u16([BI)I

    move-result v10

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->gbaColor(I)I

    move-result v10

    :goto_1
    aput v10, v7, v9

    .line 86
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_2
    move-object v5, v7

    .line 89
    .local v5, "palette":[I
    mul-int v7, v3, v4

    new-array v7, v7, [I

    .line 90
    .local v7, "pixels":[I
    div-int/lit8 v8, v3, 0x8

    .line 91
    .local v8, "tileColumns":I
    const/4 v9, 0x0

    .local v9, "tileY":I
    div-int/lit8 v10, v4, 0x8

    :goto_2
    if-ge v9, v10, :cond_6

    .line 92
    const/4 v11, 0x0

    .local v11, "tileX":I
    :goto_3
    if-ge v11, v8, :cond_5

    .line 93
    mul-int v12, v9, v8

    add-int/2addr v12, v11

    mul-int/2addr v12, v6

    .line 94
    .local v12, "tileOffset":I
    const/4 v13, 0x0

    .local v13, "row":I
    :goto_4
    const/16 v14, 0x8

    if-ge v13, v14, :cond_4

    .line 95
    const/4 v14, 0x0

    .local v14, "columnPair":I
    :goto_5
    const/4 v15, 0x4

    if-ge v14, v15, :cond_3

    .line 96
    mul-int/lit8 v15, v13, 0x4

    add-int/2addr v15, v12

    add-int/2addr v15, v14

    aget-byte v15, v1, v15

    and-int/lit16 v15, v15, 0xff

    .line 97
    .local v15, "packed":I
    mul-int/lit8 v16, v11, 0x8

    mul-int/lit8 v17, v14, 0x2

    add-int v16, v16, v17

    .line 98
    .local v16, "x":I
    mul-int/lit8 v17, v9, 0x8

    add-int v17, v17, v13

    .line 99
    .local v17, "y":I
    mul-int v18, v17, v3

    add-int v18, v18, v16

    and-int/lit8 v19, v15, 0xf

    aget v19, v5, v19

    aput v19, v7, v18

    .line 100
    mul-int v18, v17, v3

    add-int v18, v18, v16

    add-int/lit8 v18, v18, 0x1

    ushr-int/lit8 v19, v15, 0x4

    and-int/lit8 v19, v19, 0xf

    aget v19, v5, v19

    aput v19, v7, v18

    .line 95
    .end local v15    # "packed":I
    .end local v16    # "x":I
    .end local v17    # "y":I
    add-int/lit8 v14, v14, 0x1

    goto :goto_5

    .line 94
    .end local v14    # "columnPair":I
    :cond_3
    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    .line 92
    .end local v12    # "tileOffset":I
    .end local v13    # "row":I
    :cond_4
    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    .line 91
    .end local v11    # "tileX":I
    :cond_5
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 105
    .end local v9    # "tileY":I
    :cond_6
    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v3, v4, v6}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    return-object v6

    .line 84
    .end local v5    # "palette":[I
    .end local v7    # "pixels":[I
    .end local v8    # "tileColumns":I
    :cond_7
    :goto_6
    const/4 v5, 0x0

    return-object v5
.end method

.method private final gbaColor(I)I
    .locals 5
    .param p1, "value"    # I

    .line 109
    and-int/lit8 v0, p1, 0x1f

    mul-int/lit16 v0, v0, 0xff

    div-int/lit8 v0, v0, 0x1f

    .line 110
    .local v0, "red":I
    ushr-int/lit8 v1, p1, 0x5

    and-int/lit8 v1, v1, 0x1f

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x1f

    .line 111
    .local v1, "green":I
    ushr-int/lit8 v2, p1, 0xa

    and-int/lit8 v2, v2, 0x1f

    mul-int/lit16 v2, v2, 0xff

    div-int/lit8 v2, v2, 0x1f

    .line 112
    .local v2, "blue":I
    shl-int/lit8 v3, v0, 0x10

    const/high16 v4, -0x1000000

    or-int/2addr v3, v4

    shl-int/lit8 v4, v1, 0x8

    or-int/2addr v3, v4

    or-int/2addr v3, v2

    return v3
.end method

.method private final isRomRange(JI)Z
    .locals 4
    .param p1, "address"    # J
    .param p3, "byteCount"    # I

    .line 75
    if-lez p3, :cond_0

    const-wide/32 v0, 0x8000000

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    const-wide/32 v0, 0x9ffffff

    int-to-long v2, p3

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final readRom(JI)[B
    .locals 11
    .param p1, "address"    # J
    .param p3, "byteCount"    # I

    .line 62
    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->isRomRange(JI)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 63
    :cond_0
    new-array v0, p3, [B

    .line 64
    .local v0, "output":[B
    const/4 v2, 0x0

    move v9, v2

    .line 65
    .local v9, "offset":I
    :goto_0
    if-ge v9, p3, :cond_5

    .line 66
    const/16 v2, 0x400

    sub-int v3, p3, v9

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 67
    .local v10, "count":I
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    int-to-long v3, v9

    add-long/2addr v3, p1

    invoke-virtual {v2, v3, v4, v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    if-eqz v2, :cond_4

    move-object v3, v2

    .line 155
    .local v3, "it":[B
    const/4 v4, 0x0

    .line 67
    .local v4, "$i$a$-takeIf-EmeraldRogueFollowerSpriteReader$readRom$chunk$1":I
    array-length v5, v3

    if-ne v5, v10, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    .end local v3    # "it":[B
    .end local v4    # "$i$a$-takeIf-EmeraldRogueFollowerSpriteReader$readRom$chunk$1":I
    :goto_1
    if-eqz v5, :cond_2

    goto :goto_2

    :cond_2
    move-object v2, v1

    :goto_2
    if-nez v2, :cond_3

    goto :goto_3

    .line 68
    .local v2, "chunk":[B
    :cond_3
    const/16 v7, 0xc

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v3, v0

    move v4, v9

    invoke-static/range {v2 .. v8}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 69
    add-int/2addr v9, v10

    .end local v2    # "chunk":[B
    .end local v10    # "count":I
    goto :goto_0

    .line 67
    .restart local v10    # "count":I
    :cond_4
    :goto_3
    return-object v1

    .line 71
    .end local v10    # "count":I
    :cond_5
    return-object v0
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "$this$u16"    # [B
    .param p2, "offset"    # I

    .line 116
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final u32([BI)J
    .locals 5
    .param p1, "$this$u32"    # [B
    .param p2, "offset"    # I

    .line 119
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->u16([BI)I

    move-result v0

    int-to-long v0, v0

    add-int/lit8 v2, p2, 0x2

    invoke-direct {p0, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->u16([BI)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method


# virtual methods
.method public final read(IZ)Landroid/graphics/Bitmap;
    .locals 25
    .param p1, "speciesId"    # I
    .param p2, "shiny"    # Z

    .line 25
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    const/4 v4, 0x0

    if-ltz v1, :cond_0

    const/16 v5, 0x626

    if-ge v1, v5, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    move v5, v4

    :goto_0
    const/4 v6, 0x0

    if-nez v5, :cond_1

    return-object v6

    .line 26
    :cond_1
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$CacheKey;

    invoke-direct {v5, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$CacheKey;-><init>(IZ)V

    .line 27
    .local v5, "key":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$CacheKey;
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->cache:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$cache$1;

    invoke-virtual {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$cache$1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Bitmap;

    if-eqz v7, :cond_2

    move-object v3, v7

    .line 155
    .local v3, "it":Landroid/graphics/Bitmap;
    const/4 v4, 0x0

    .line 27
    .local v4, "$i$a$-let-EmeraldRogueFollowerSpriteReader$read$1":I
    return-object v3

    .line 29
    .end local v3    # "it":Landroid/graphics/Bitmap;
    .end local v4    # "$i$a$-let-EmeraldRogueFollowerSpriteReader$read$1":I
    :cond_2
    int-to-long v7, v1

    const/16 v9, 0xc

    int-to-long v10, v9

    mul-long/2addr v7, v10

    const-wide/32 v10, 0x8af98d0

    add-long/2addr v7, v10

    .line 30
    .local v7, "entryAddress":J
    invoke-direct {v0, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->readRom(JI)[B

    move-result-object v9

    if-nez v9, :cond_3

    return-object v6

    .line 31
    .local v9, "entry":[B
    :cond_3
    invoke-direct {v0, v9, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->u32([BI)J

    move-result-wide v10

    .line 32
    .local v10, "graphicsInfoAddress":J
    nop

    .line 33
    const/16 v13, 0x8

    if-eqz v2, :cond_4

    move v14, v13

    goto :goto_1

    :cond_4
    const/4 v14, 0x4

    .line 32
    :goto_1
    invoke-direct {v0, v9, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->u32([BI)J

    move-result-wide v14

    .line 35
    .local v14, "paletteAddress":J
    const/16 v3, 0x20

    invoke-direct {v0, v10, v11, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->isRomRange(JI)Z

    move-result v17

    if-eqz v17, :cond_12

    .line 36
    invoke-direct {v0, v14, v15, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->isRomRange(JI)Z

    move-result v17

    if-nez v17, :cond_5

    move-object/from16 v18, v6

    move-wide/from16 v23, v7

    goto/16 :goto_5

    .line 39
    :cond_5
    invoke-direct {v0, v10, v11, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->readRom(JI)[B

    move-result-object v17

    if-nez v17, :cond_6

    return-object v6

    :cond_6
    move-object/from16 v18, v17

    .line 40
    .local v18, "graphicsInfo":[B
    const/4 v3, 0x6

    move-object/from16 v12, v18

    .end local v18    # "graphicsInfo":[B
    .local v12, "graphicsInfo":[B
    invoke-direct {v0, v12, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->u16([BI)I

    move-result v3

    .line 41
    .local v3, "declaredSize":I
    invoke-direct {v0, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->u16([BI)I

    move-result v4

    .line 42
    .local v4, "width":I
    const/16 v13, 0xa

    invoke-direct {v0, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->u16([BI)I

    move-result v13

    .line 43
    .local v13, "height":I
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->VALID_FOLLOWER_DIMENSIONS:Ljava/util/Set;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-interface {v6, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    const/4 v1, 0x0

    return-object v1

    .line 44
    :cond_7
    mul-int v1, v4, v13

    div-int/lit8 v1, v1, 0x2

    .line 45
    .local v1, "expectedSize":I
    const/16 v2, 0x200

    if-gt v2, v1, :cond_8

    const/16 v2, 0x801

    if-ge v1, v2, :cond_8

    const/16 v16, 0x1

    goto :goto_2

    :cond_8
    const/16 v16, 0x0

    :goto_2
    if-eqz v16, :cond_11

    if-eq v3, v1, :cond_9

    move/from16 v19, v1

    move/from16 v16, v3

    move-wide/from16 v23, v7

    const/16 v18, 0x0

    goto/16 :goto_4

    .line 47
    :cond_9
    const/16 v2, 0x1c

    move v6, v3

    .end local v3    # "declaredSize":I
    .local v6, "declaredSize":I
    invoke-direct {v0, v12, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->u32([BI)J

    move-result-wide v2

    .line 48
    .local v2, "imageTableAddress":J
    move/from16 v16, v6

    const/16 v6, 0x8

    .end local v6    # "declaredSize":I
    .local v16, "declaredSize":I
    invoke-direct {v0, v2, v3, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->isRomRange(JI)Z

    move-result v20

    if-nez v20, :cond_a

    const/16 v20, 0x0

    return-object v20

    .line 49
    :cond_a
    const/16 v20, 0x0

    invoke-direct {v0, v2, v3, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->readRom(JI)[B

    move-result-object v6

    if-nez v6, :cond_b

    return-object v20

    .line 50
    .local v6, "firstImage":[B
    :cond_b
    move-wide/from16 v21, v2

    const/4 v2, 0x0

    .end local v2    # "imageTableAddress":J
    .local v21, "imageTableAddress":J
    invoke-direct {v0, v6, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->u32([BI)J

    move-result-wide v2

    .line 51
    .local v2, "frameAddress":J
    move-wide/from16 v23, v7

    const/4 v7, 0x4

    .end local v7    # "entryAddress":J
    .local v23, "entryAddress":J
    invoke-direct {v0, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->u16([BI)I

    move-result v7

    .line 52
    .local v7, "frameSize":I
    if-ne v7, v1, :cond_10

    invoke-direct {v0, v2, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->isRomRange(JI)Z

    move-result v8

    if-nez v8, :cond_c

    move/from16 v19, v1

    const/16 v18, 0x0

    goto :goto_3

    .line 54
    :cond_c
    invoke-direct {v0, v2, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->readRom(JI)[B

    move-result-object v8

    if-nez v8, :cond_d

    const/16 v18, 0x0

    return-object v18

    :cond_d
    const/16 v18, 0x0

    .line 55
    .local v8, "graphics":[B
    move/from16 v19, v1

    const/16 v1, 0x20

    .end local v1    # "expectedSize":I
    .local v19, "expectedSize":I
    invoke-direct {v0, v14, v15, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->readRom(JI)[B

    move-result-object v1

    if-nez v1, :cond_e

    return-object v18

    .line 56
    .local v1, "palette":[B
    :cond_e
    invoke-direct {v0, v8, v1, v4, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->decode4bpp([B[BII)Landroid/graphics/Bitmap;

    move-result-object v17

    if-nez v17, :cond_f

    return-object v18

    :cond_f
    move-object/from16 v18, v17

    .line 57
    .local v18, "bitmap":Landroid/graphics/Bitmap;
    move-object/from16 v17, v1

    .end local v1    # "palette":[B
    .local v17, "palette":[B
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader;->cache:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$cache$1;

    move-object/from16 v0, v18

    .end local v18    # "bitmap":Landroid/graphics/Bitmap;
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual {v1, v5, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueFollowerSpriteReader$cache$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    return-object v0

    .line 52
    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    .end local v8    # "graphics":[B
    .end local v17    # "palette":[B
    .end local v19    # "expectedSize":I
    .local v1, "expectedSize":I
    :cond_10
    move/from16 v19, v1

    const/16 v18, 0x0

    .end local v1    # "expectedSize":I
    .restart local v19    # "expectedSize":I
    :goto_3
    return-object v18

    .line 45
    .end local v2    # "frameAddress":J
    .end local v6    # "firstImage":[B
    .end local v16    # "declaredSize":I
    .end local v19    # "expectedSize":I
    .end local v21    # "imageTableAddress":J
    .end local v23    # "entryAddress":J
    .restart local v1    # "expectedSize":I
    .restart local v3    # "declaredSize":I
    .local v7, "entryAddress":J
    :cond_11
    move/from16 v19, v1

    move/from16 v16, v3

    move-wide/from16 v23, v7

    const/16 v18, 0x0

    .end local v1    # "expectedSize":I
    .end local v3    # "declaredSize":I
    .end local v7    # "entryAddress":J
    .restart local v16    # "declaredSize":I
    .restart local v19    # "expectedSize":I
    .restart local v23    # "entryAddress":J
    :goto_4
    return-object v18

    .line 35
    .end local v4    # "width":I
    .end local v12    # "graphicsInfo":[B
    .end local v13    # "height":I
    .end local v16    # "declaredSize":I
    .end local v19    # "expectedSize":I
    .end local v23    # "entryAddress":J
    .restart local v7    # "entryAddress":J
    :cond_12
    move-object/from16 v18, v6

    move-wide/from16 v23, v7

    .line 37
    .end local v7    # "entryAddress":J
    .restart local v23    # "entryAddress":J
    :goto_5
    return-object v18
.end method
