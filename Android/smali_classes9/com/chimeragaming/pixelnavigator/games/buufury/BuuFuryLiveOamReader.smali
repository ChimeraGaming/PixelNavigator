.class public final Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;
.super Ljava/lang/Object;
.source "BuuFuryLiveOamReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$BitmapKey;,
        Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;,
        Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBuuFuryLiveOamReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BuuFuryLiveOamReader.kt\ncom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,211:1\n1#2:212\n1#2:230\n1611#3,9:213\n1863#3:222\n1864#3:231\n1620#3:232\n381#4,7:223\n*S KotlinDebug\n*F\n+ 1 BuuFuryLiveOamReader.kt\ncom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader\n*L\n114#1:230\n114#1:213,9\n114#1:222\n114#1:231\n114#1:232\n130#1:223,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000c\u0018\u0000 %2\u00020\u0001:\u0004\"#$%B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0018\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\rJ \u0010\u000f\u001a\u00020\t2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0013H\u0002J\u001a\u0010\u0015\u001a\u0004\u0018\u00010\u00132\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\rH\u0002J&\u0010\u0019\u001a\u0010\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r\u0018\u00010\u001a2\u0006\u0010\u001b\u001a\u00020\r2\u0006\u0010\u0018\u001a\u00020\rH\u0002J\u0018\u0010\u001c\u001a\u00020\r2\u0006\u0010\u001d\u001a\u00020\u00132\u0006\u0010\u001e\u001a\u00020\rH\u0002J\u0018\u0010\u001f\u001a\u00020\r2\u0006\u0010\u001d\u001a\u00020\u00132\u0006\u0010\u001e\u001a\u00020\rH\u0002J\u0010\u0010 \u001a\u00020\r2\u0006\u0010!\u001a\u00020\rH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006&"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "bitmapCache",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$BitmapKey;",
        "Landroid/graphics/Bitmap;",
        "read",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;",
        "originX",
        "",
        "originY",
        "decode",
        "entry",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;",
        "graphics",
        "",
        "palette",
        "readChunked",
        "address",
        "",
        "size",
        "dimensions",
        "Lkotlin/Pair;",
        "shape",
        "u16",
        "bytes",
        "offset",
        "s32",
        "gbaColor",
        "value",
        "Frame",
        "ObjectEntry",
        "BitmapKey",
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
.field public static final CAMERA_MEMORY:J = 0x30019ccL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Companion;

.field public static final MAX_BITMAP_CACHE:I = 0x200
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OAM_MEMORY:J = 0x7000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OAM_SIZE:I = 0x400
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJECT_COUNT:I = 0x80
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJECT_PALETTE_MEMORY:J = 0x5000200L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJECT_VRAM:J = 0x6010000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJECT_VRAM_SIZE:I = 0x8000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PALETTE_SIZE:I = 0x200
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final READ_CHUNK:I = 0x400
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SCREEN_HEIGHT:I = 0xa0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SCREEN_WIDTH:I = 0xf0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final WORLD_OBJECT_PRIORITY:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final bitmapCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$BitmapKey;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 48
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->bitmapCache:Ljava/util/Map;

    .line 12
    return-void
.end method

.method private final decode(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;[B[B)Landroid/graphics/Bitmap;
    .locals 15
    .param p1, "entry"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;
    .param p2, "graphics"    # [B
    .param p3, "palette"    # [B

    .line 142
    move-object v0, p0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getWidth()I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getHeight()I

    move-result v2

    mul-int/2addr v1, v2

    new-array v1, v1, [I

    .line 143
    .local v1, "pixels":[I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x8

    .line 144
    .local v2, "widthTiles":I
    const/4 v3, 0x0

    .local v3, "y":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getHeight()I

    move-result v4

    :goto_0
    if-ge v3, v4, :cond_7

    const/4 v5, 0x0

    .local v5, "x":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getWidth()I

    move-result v6

    :goto_1
    if-ge v5, v6, :cond_6

    .line 145
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getHFlip()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getWidth()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    sub-int/2addr v7, v5

    goto :goto_2

    :cond_0
    move v7, v5

    .line 146
    .local v7, "sourceX":I
    :goto_2
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getVFlip()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getHeight()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    sub-int/2addr v8, v3

    goto :goto_3

    :cond_1
    move v8, v3

    .line 147
    .local v8, "sourceY":I
    :goto_3
    div-int/lit8 v9, v8, 0x8

    mul-int/2addr v9, v2

    div-int/lit8 v10, v7, 0x8

    add-int/2addr v9, v10

    .line 148
    .local v9, "tile":I
    and-int/lit8 v10, v8, 0x7

    mul-int/lit8 v10, v10, 0x8

    and-int/lit8 v11, v7, 0x7

    add-int/2addr v10, v11

    .line 149
    .local v10, "inTile":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getEightBit()Z

    move-result v11

    if-eqz v11, :cond_2

    .line 150
    mul-int/lit8 v11, v9, 0x40

    add-int/2addr v11, v10

    aget-byte v11, p2, v11

    and-int/lit16 v11, v11, 0xff

    goto :goto_6

    .line 152
    :cond_2
    mul-int/lit8 v11, v9, 0x20

    div-int/lit8 v12, v10, 0x2

    add-int/2addr v11, v12

    aget-byte v11, p2, v11

    and-int/lit16 v11, v11, 0xff

    .line 153
    .local v11, "packed":I
    and-int/lit8 v12, v10, 0x1

    if-nez v12, :cond_3

    and-int/lit8 v12, v11, 0xf

    goto :goto_4

    :cond_3
    ushr-int/lit8 v12, v11, 0x4

    .line 154
    .local v12, "nibble":I
    :goto_4
    if-nez v12, :cond_4

    const/4 v13, 0x0

    goto :goto_5

    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getPaletteBank()I

    move-result v13

    mul-int/lit8 v13, v13, 0x10

    add-int/2addr v13, v12

    :goto_5
    move v11, v13

    .line 149
    .end local v11    # "packed":I
    .end local v12    # "nibble":I
    :goto_6
    nop

    .line 156
    .local v11, "colorIndex":I
    if-eqz v11, :cond_5

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getWidth()I

    move-result v12

    mul-int/2addr v12, v3

    add-int/2addr v12, v5

    mul-int/lit8 v13, v11, 0x2

    move-object/from16 v14, p3

    invoke-direct {p0, v14, v13}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->u16([BI)I

    move-result v13

    invoke-direct {p0, v13}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->gbaColor(I)I

    move-result v13

    aput v13, v1, v12

    goto :goto_7

    :cond_5
    move-object/from16 v14, p3

    .line 144
    .end local v7    # "sourceX":I
    .end local v8    # "sourceY":I
    .end local v9    # "tile":I
    .end local v10    # "inTile":I
    .end local v11    # "colorIndex":I
    :goto_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_6
    move-object/from16 v14, p3

    .end local v5    # "x":I
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_7
    move-object/from16 v14, p3

    .line 158
    .end local v3    # "y":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getWidth()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getHeight()I

    move-result v4

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    const-string v4, "createBitmap(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v3
.end method

.method private final dimensions(II)Lkotlin/Pair;
    .locals 13
    .param p1, "shape"    # I
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 173
    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/16 v5, 0x40

    .line 175
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 173
    const/16 v7, 0x10

    .line 175
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 173
    const/16 v9, 0x8

    .line 175
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 173
    const/16 v11, 0x20

    .line 175
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 173
    packed-switch p1, :pswitch_data_0

    .line 177
    const/4 v0, 0x0

    goto :goto_0

    .line 176
    :pswitch_0
    new-array v4, v4, [Lkotlin/Pair;

    invoke-static {v10, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-static {v10, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v4, v2

    invoke-static {v8, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v4, v1

    invoke-static {v12, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v4, v0

    aget-object v0, v4, p2

    goto :goto_0

    .line 175
    :pswitch_1
    new-array v4, v4, [Lkotlin/Pair;

    invoke-static {v8, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-static {v12, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v4, v2

    invoke-static {v12, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v4, v1

    invoke-static {v6, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v4, v0

    aget-object v0, v4, p2

    goto :goto_0

    .line 174
    :pswitch_2
    filled-new-array {v9, v7, v11, v5}, [I

    move-result-object v0

    aget v0, v0, p2

    .line 212
    .local v0, "it":I
    const/4 v1, 0x0

    .line 174
    .local v1, "$i$a$-let-BuuFuryLiveOamReader$dimensions$1":I
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 178
    .end local v0    # "it":I
    .end local v1    # "$i$a$-let-BuuFuryLiveOamReader$dimensions$1":I
    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final gbaColor(I)I
    .locals 3
    .param p1, "value"    # I

    .line 190
    and-int/lit8 v0, p1, 0x1f

    mul-int/lit16 v0, v0, 0xff

    div-int/lit8 v0, v0, 0x1f

    .line 191
    ushr-int/lit8 v1, p1, 0x5

    and-int/lit8 v1, v1, 0x1f

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x1f

    .line 192
    ushr-int/lit8 v2, p1, 0xa

    and-int/lit8 v2, v2, 0x1f

    mul-int/lit16 v2, v2, 0xff

    div-int/lit8 v2, v2, 0x1f

    .line 189
    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    .line 193
    return v0
.end method

.method private final readChunked(JI)[B
    .locals 10
    .param p1, "address"    # J
    .param p3, "size"    # I

    .line 162
    new-array v7, p3, [B

    .line 163
    .local v7, "result":[B
    const/4 v0, 0x0

    move v8, v0

    .line 164
    .local v8, "offset":I
    :goto_0
    if-ge v8, p3, :cond_1

    .line 165
    const/16 v0, 0x400

    sub-int v1, p3, v8

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 166
    .local v9, "count":I
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    int-to-long v1, v8

    add-long/2addr v1, p1

    invoke-virtual {v0, v1, v2, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 167
    .local v0, "bytes":[B
    :cond_0
    const/16 v5, 0xc

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, v7

    move v2, v8

    invoke-static/range {v0 .. v6}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 168
    add-int/2addr v8, v9

    .end local v0    # "bytes":[B
    .end local v9    # "count":I
    goto :goto_0

    .line 170
    :cond_1
    return-object v7
.end method

.method private final s32([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 184
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    .line 185
    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    .line 184
    or-int/2addr v0, v1

    .line 186
    add-int/lit8 v1, p2, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    .line 184
    or-int/2addr v0, v1

    .line 187
    add-int/lit8 v1, p2, 0x3

    aget-byte v1, p1, v1

    shl-int/lit8 v1, v1, 0x18

    .line 184
    or-int/2addr v0, v1

    .line 187
    return v0
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 181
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
.method public final read(II)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    .locals 50
    .param p1, "originX"    # I
    .param p2, "originY"    # I

    .line 51
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 53
    const/4 v7, 0x3

    new-array v2, v7, [Lkotlin/Pair;

    const-wide/32 v3, 0x30019cc

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const/16 v3, 0x8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v8, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v9, 0x0

    aput-object v3, v2, v9

    .line 54
    const-wide/32 v3, 0x7000000

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    const/16 v3, 0x400

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v10, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v11, 0x1

    aput-object v3, v2, v11

    .line 53
    nop

    .line 55
    const-wide/32 v3, 0x5000200

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    const/16 v13, 0x200

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v12, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v14, 0x2

    aput-object v3, v2, v14

    .line 53
    nop

    .line 52
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 51
    const/4 v5, 0x2

    const/4 v6, 0x0

    const-wide/16 v3, 0x0

    invoke-static/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    .line 58
    .local v1, "fixedMemory":Ljava/util/Map;
    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return-object v3

    .line 59
    .local v2, "camera":[B
    :cond_0
    invoke-direct {v0, v2, v9}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->s32([BI)I

    move-result v4

    .line 60
    .local v4, "cameraX":I
    const/4 v5, 0x4

    invoke-direct {v0, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->s32([BI)I

    move-result v5

    .line 61
    .local v5, "cameraY":I
    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    if-nez v6, :cond_1

    return-object v3

    .line 62
    .local v6, "oam":[B
    :cond_1
    invoke-interface {v1, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    if-nez v8, :cond_2

    return-object v3

    .line 63
    .local v8, "palette":[B
    :cond_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v10

    move-object v12, v10

    .local v12, "$this$read_u24lambda_u240":Ljava/util/List;
    const/4 v15, 0x0

    .line 64
    .local v15, "$i$a$-buildList-BuuFuryLiveOamReader$read$entries$1":I
    const/16 v16, 0x0

    move/from16 v9, v16

    .local v9, "index":I
    :goto_0
    const/16 v11, 0x80

    if-ge v9, v11, :cond_d

    .line 65
    mul-int/lit8 v11, v9, 0x8

    .line 66
    .local v11, "offset":I
    invoke-direct {v0, v6, v11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->u16([BI)I

    move-result v13

    .line 67
    .local v13, "attr0":I
    add-int/lit8 v3, v11, 0x2

    invoke-direct {v0, v6, v3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->u16([BI)I

    move-result v3

    .line 68
    .local v3, "attr1":I
    add-int/lit8 v14, v11, 0x4

    invoke-direct {v0, v6, v14}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->u16([BI)I

    move-result v14

    .line 69
    .local v14, "attr2":I
    ushr-int/lit8 v17, v13, 0x8

    move-object/from16 v32, v1

    .end local v1    # "fixedMemory":Ljava/util/Map;
    .local v32, "fixedMemory":Ljava/util/Map;
    and-int/lit8 v1, v17, 0x3

    .line 70
    .local v1, "objectMode":I
    const/4 v7, 0x2

    if-eq v1, v7, :cond_b

    .line 71
    and-int/lit16 v7, v13, 0x100

    if-eqz v7, :cond_3

    const/4 v7, 0x1

    goto :goto_1

    :cond_3
    const/4 v7, 0x0

    .line 72
    .local v7, "affine":Z
    :goto_1
    ushr-int/lit8 v17, v13, 0xe

    move/from16 v33, v1

    const/16 v18, 0x3

    .end local v1    # "objectMode":I
    .local v33, "objectMode":I
    and-int/lit8 v1, v17, 0x3

    .line 73
    .local v1, "shape":I
    ushr-int/lit8 v17, v3, 0xe

    move-object/from16 v34, v2

    .end local v2    # "camera":[B
    .local v34, "camera":[B
    and-int/lit8 v2, v17, 0x3

    .line 74
    .local v2, "size":I
    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->dimensions(II)Lkotlin/Pair;

    move-result-object v17

    if-nez v17, :cond_4

    move-object/from16 v38, v6

    goto/16 :goto_5

    :cond_4
    move-object/from16 v35, v17

    .line 75
    .local v35, "dimensions":Lkotlin/Pair;
    move/from16 v36, v1

    .end local v1    # "shape":I
    .local v36, "shape":I
    and-int/lit16 v1, v3, 0x1ff

    .line 76
    .local v1, "x":I
    move/from16 v37, v2

    .end local v2    # "size":I
    .local v37, "size":I
    and-int/lit16 v2, v13, 0xff

    .line 77
    .local v2, "y":I
    move-object/from16 v38, v6

    .end local v6    # "oam":[B
    .local v38, "oam":[B
    const/16 v6, 0x100

    if-lt v1, v6, :cond_5

    add-int/lit16 v1, v1, -0x200

    .line 78
    :cond_5
    const/16 v6, 0xa0

    if-lt v2, v6, :cond_6

    add-int/lit16 v2, v2, -0x100

    .line 79
    :cond_6
    and-int/lit16 v6, v13, 0x2000

    if-eqz v6, :cond_7

    const/16 v26, 0x1

    goto :goto_2

    :cond_7
    const/16 v26, 0x0

    .line 80
    .local v26, "eightBit":Z
    :goto_2
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;

    .line 81
    nop

    .line 82
    nop

    .line 83
    nop

    .line 84
    invoke-virtual/range {v35 .. v35}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->intValue()I

    move-result v21

    .line 85
    invoke-virtual/range {v35 .. v35}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->intValue()I

    move-result v22

    .line 86
    move/from16 v40, v11

    .end local v11    # "offset":I
    .local v40, "offset":I
    and-int/lit16 v11, v14, 0x3ff

    .line 87
    ushr-int/lit8 v17, v14, 0xa

    const/16 v18, 0x3

    and-int/lit8 v24, v17, 0x3

    .line 88
    ushr-int/lit8 v17, v14, 0xc

    and-int/lit8 v25, v17, 0xf

    .line 89
    nop

    .line 90
    if-nez v7, :cond_8

    move/from16 v41, v13

    .end local v13    # "attr0":I
    .local v41, "attr0":I
    and-int/lit16 v13, v3, 0x1000

    if-eqz v13, :cond_9

    const/16 v27, 0x1

    goto :goto_3

    .end local v41    # "attr0":I
    .restart local v13    # "attr0":I
    :cond_8
    move/from16 v41, v13

    .end local v13    # "attr0":I
    .restart local v41    # "attr0":I
    :cond_9
    const/16 v27, 0x0

    .line 91
    :goto_3
    if-nez v7, :cond_a

    and-int/lit16 v13, v3, 0x2000

    if-eqz v13, :cond_a

    const/16 v28, 0x1

    goto :goto_4

    :cond_a
    const/16 v28, 0x0

    .line 80
    :goto_4
    move-object/from16 v17, v6

    move/from16 v18, v9

    move/from16 v19, v1

    move/from16 v20, v2

    move/from16 v23, v11

    invoke-direct/range {v17 .. v28}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;-><init>(IIIIIIIIZZZ)V

    .line 96
    .local v6, "entry":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getPriority()I

    move-result v11

    const/4 v13, 0x3

    if-ne v11, v13, :cond_c

    .line 97
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getByteStart()I

    move-result v11

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getByteSize()I

    move-result v17

    add-int v11, v11, v17

    const v13, 0x8000

    if-gt v11, v13, :cond_c

    .line 98
    const/16 v11, 0xf0

    if-ge v1, v11, :cond_c

    const/16 v11, 0xa0

    if-ge v2, v11, :cond_c

    .line 99
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getWidth()I

    move-result v11

    add-int/2addr v11, v1

    if-lez v11, :cond_c

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getHeight()I

    move-result v11

    add-int/2addr v11, v2

    if-lez v11, :cond_c

    .line 101
    invoke-interface {v12, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 70
    .end local v7    # "affine":Z
    .end local v26    # "eightBit":Z
    .end local v33    # "objectMode":I
    .end local v34    # "camera":[B
    .end local v35    # "dimensions":Lkotlin/Pair;
    .end local v36    # "shape":I
    .end local v37    # "size":I
    .end local v38    # "oam":[B
    .end local v40    # "offset":I
    .end local v41    # "attr0":I
    .local v1, "objectMode":I
    .local v2, "camera":[B
    .local v6, "oam":[B
    .restart local v11    # "offset":I
    .restart local v13    # "attr0":I
    :cond_b
    move/from16 v33, v1

    move-object/from16 v34, v2

    move-object/from16 v38, v6

    move/from16 v40, v11

    move/from16 v41, v13

    .line 64
    .end local v1    # "objectMode":I
    .end local v2    # "camera":[B
    .end local v3    # "attr1":I
    .end local v6    # "oam":[B
    .end local v11    # "offset":I
    .end local v13    # "attr0":I
    .end local v14    # "attr2":I
    .restart local v34    # "camera":[B
    .restart local v38    # "oam":[B
    :cond_c
    :goto_5
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, v32

    move-object/from16 v2, v34

    move-object/from16 v6, v38

    const/4 v3, 0x0

    const/4 v7, 0x3

    const/4 v11, 0x1

    const/16 v13, 0x200

    const/4 v14, 0x2

    goto/16 :goto_0

    .end local v32    # "fixedMemory":Ljava/util/Map;
    .end local v34    # "camera":[B
    .end local v38    # "oam":[B
    .local v1, "fixedMemory":Ljava/util/Map;
    .restart local v2    # "camera":[B
    .restart local v6    # "oam":[B
    :cond_d
    move-object/from16 v32, v1

    move-object/from16 v34, v2

    move-object/from16 v38, v6

    .line 104
    .end local v1    # "fixedMemory":Ljava/util/Map;
    .end local v2    # "camera":[B
    .end local v6    # "oam":[B
    .end local v9    # "index":I
    .restart local v32    # "fixedMemory":Ljava/util/Map;
    .restart local v34    # "camera":[B
    .restart local v38    # "oam":[B
    nop

    .line 63
    .end local v12    # "$this$read_u24lambda_u240":Ljava/util/List;
    .end local v15    # "$i$a$-buildList-BuuFuryLiveOamReader$read$entries$1":I
    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 105
    .local v1, "entries":Ljava/util/List;
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_e

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;-><init>(IILjava/util/List;)V

    return-object v2

    .line 106
    :cond_e
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;

    .line 212
    .local v3, "p0":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;
    const/4 v6, 0x0

    .local v6, "$i$f$read$stub_for_inlining":I
    const/4 v7, 0x0

    .line 106
    .local v7, "$i$a$-minOf-BuuFuryLiveOamReader$read$firstByte$1":I
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getByteStart()I

    move-result v3

    .end local v3    # "p0":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;
    .end local v6    # "$i$f$read$stub_for_inlining":I
    .end local v7    # "$i$a$-minOf-BuuFuryLiveOamReader$read$firstByte$1":I
    :cond_f
    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_10

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;

    .line 212
    .local v6, "p0":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;
    const/4 v7, 0x0

    .local v7, "$i$f$read$stub_for_inlining":I
    const/4 v9, 0x0

    .line 106
    .local v9, "$i$a$-minOf-BuuFuryLiveOamReader$read$firstByte$1":I
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getByteStart()I

    move-result v6

    .end local v6    # "p0":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;
    .end local v7    # "$i$f$read$stub_for_inlining":I
    .end local v9    # "$i$a$-minOf-BuuFuryLiveOamReader$read$firstByte$1":I
    if-le v3, v6, :cond_f

    move v3, v6

    goto :goto_6

    :cond_10
    move v2, v3

    .line 107
    .local v2, "firstByte":I
    move-object v3, v1

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;

    .line 212
    .local v6, "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;
    const/4 v7, 0x0

    .line 107
    .local v7, "$i$a$-maxOf-BuuFuryLiveOamReader$read$lastByte$1":I
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getByteStart()I

    move-result v9

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getByteSize()I

    move-result v10

    add-int/2addr v9, v10

    .end local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;
    .end local v7    # "$i$a$-maxOf-BuuFuryLiveOamReader$read$lastByte$1":I
    :cond_11
    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;

    .line 212
    .restart local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;
    const/4 v7, 0x0

    .line 107
    .restart local v7    # "$i$a$-maxOf-BuuFuryLiveOamReader$read$lastByte$1":I
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getByteStart()I

    move-result v10

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getByteSize()I

    move-result v11

    add-int v6, v10, v11

    .end local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;
    .end local v7    # "$i$a$-maxOf-BuuFuryLiveOamReader$read$lastByte$1":I
    if-ge v9, v6, :cond_11

    move v9, v6

    goto :goto_7

    :cond_12
    move v3, v9

    .line 108
    .local v3, "lastByte":I
    const-wide/32 v6, 0x6010000

    int-to-long v9, v2

    add-long/2addr v9, v6

    sub-int v6, v3, v2

    invoke-direct {v0, v9, v10, v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->readChunked(JI)[B

    move-result-object v6

    if-nez v6, :cond_13

    const/4 v7, 0x0

    return-object v7

    :cond_13
    const/4 v7, 0x0

    .line 109
    .local v6, "graphics":[B
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->bitmapCache:Ljava/util/Map;

    invoke-interface {v9}, Ljava/util/Map;->size()I

    move-result v9

    const/16 v10, 0x200

    if-le v9, v10, :cond_14

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->bitmapCache:Ljava/util/Map;

    invoke-interface {v9}, Ljava/util/Map;->clear()V

    .line 110
    :cond_14
    invoke-static {v8}, Ljava/util/Arrays;->hashCode([B)I

    move-result v9

    .line 113
    .local v9, "paletteHash":I
    move-object v10, v1

    check-cast v10, Ljava/lang/Iterable;

    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$read$$inlined$compareByDescending$1;

    invoke-direct {v11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$read$$inlined$compareByDescending$1;-><init>()V

    check-cast v11, Ljava/util/Comparator;

    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$read$$inlined$thenByDescending$1;

    invoke-direct {v12, v11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$read$$inlined$thenByDescending$1;-><init>(Ljava/util/Comparator;)V

    check-cast v12, Ljava/util/Comparator;

    invoke-static {v10, v12}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v10

    check-cast v10, Ljava/lang/Iterable;

    .line 114
    nop

    .local v10, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 213
    .local v11, "$i$f$mapNotNull":I
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    check-cast v12, Ljava/util/Collection;

    .local v12, "destination$iv$iv":Ljava/util/Collection;
    move-object v13, v10

    .local v13, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 221
    .local v14, "$i$f$mapNotNullTo":I
    move-object v15, v13

    .local v15, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v27, 0x0

    .line 222
    .local v27, "$i$f$forEach":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v28

    :goto_8
    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_1b

    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v29

    .local v29, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v30, v29

    .local v30, "element$iv$iv":Ljava/lang/Object;
    const/16 v31, 0x0

    .line 221
    .local v31, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v7, v30

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;

    .local v7, "entry":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;
    const/16 v33, 0x0

    .line 115
    .local v33, "$i$a$-mapNotNull-BuuFuryLiveOamReader$read$sprites$3":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getByteStart()I

    move-result v17

    move-object/from16 v35, v1

    .end local v1    # "entries":Ljava/util/List;
    .local v35, "entries":Ljava/util/List;
    sub-int v1, v17, v2

    .line 116
    .local v1, "start":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getByteSize()I

    move-result v36

    .line 117
    .local v36, "size":I
    if-ltz v1, :cond_15

    move/from16 v37, v2

    .end local v2    # "firstByte":I
    .local v37, "firstByte":I
    array-length v2, v6

    if-ge v1, v2, :cond_16

    const/4 v2, 0x1

    goto :goto_9

    .end local v37    # "firstByte":I
    .restart local v2    # "firstByte":I
    :cond_15
    move/from16 v37, v2

    .end local v2    # "firstByte":I
    .restart local v37    # "firstByte":I
    :cond_16
    const/4 v2, 0x0

    :goto_9
    if-eqz v2, :cond_19

    add-int v2, v1, v36

    move/from16 v39, v3

    .end local v3    # "lastByte":I
    .local v39, "lastByte":I
    array-length v3, v6

    if-le v2, v3, :cond_17

    move/from16 v17, v1

    goto/16 :goto_b

    .line 118
    :cond_17
    add-int v2, v1, v36

    invoke-static {v6, v1, v2}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v2

    .line 119
    .local v2, "bytes":[B
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$BitmapKey;

    .line 120
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getTile()I

    move-result v18

    .line 121
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getWidth()I

    move-result v19

    .line 122
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getHeight()I

    move-result v20

    .line 123
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getPaletteBank()I

    move-result v21

    .line 124
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getEightBit()Z

    move-result v22

    .line 125
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getHFlip()Z

    move-result v23

    .line 126
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getVFlip()Z

    move-result v24

    .line 127
    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v25

    .line 128
    nop

    .line 119
    move-object/from16 v17, v3

    move/from16 v26, v9

    invoke-direct/range {v17 .. v26}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$BitmapKey;-><init>(IIIIZZZII)V

    .line 130
    .local v3, "key":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$BitmapKey;
    move/from16 v17, v1

    .end local v1    # "start":I
    .local v17, "start":I
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->bitmapCache:Ljava/util/Map;

    .local v1, "$this$getOrPut$iv":Ljava/util/Map;
    const/16 v18, 0x0

    .line 223
    .local v18, "$i$f$getOrPut":I
    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v19

    .line 224
    .local v19, "value$iv":Ljava/lang/Object;
    if-nez v19, :cond_18

    .line 225
    const/16 v20, 0x0

    .line 130
    .local v20, "$i$a$-getOrPut-BuuFuryLiveOamReader$read$sprites$3$bitmap$1":I
    invoke-direct {v0, v7, v2, v8}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->decode(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;[B[B)Landroid/graphics/Bitmap;

    move-result-object v20

    .line 225
    .end local v20    # "$i$a$-getOrPut-BuuFuryLiveOamReader$read$sprites$3$bitmap$1":I
    move-object/from16 v21, v20

    .line 226
    .local v21, "answer$iv":Ljava/lang/Object;
    move-object/from16 v0, v21

    .end local v21    # "answer$iv":Ljava/lang/Object;
    .local v0, "answer$iv":Ljava/lang/Object;
    invoke-interface {v1, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    nop

    .end local v0    # "answer$iv":Ljava/lang/Object;
    goto :goto_a

    .line 229
    :cond_18
    move-object/from16 v21, v19

    .line 224
    :goto_a
    nop

    .line 130
    .end local v1    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v18    # "$i$f$getOrPut":I
    .end local v19    # "value$iv":Ljava/lang/Object;
    move-object/from16 v0, v21

    check-cast v0, Landroid/graphics/Bitmap;

    .line 131
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;

    .line 132
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getScreenX()I

    move-result v18

    add-int v18, v4, v18

    sub-int v41, v18, p1

    .line 133
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;->getScreenY()I

    move-result v18

    add-int v18, v5, v18

    sub-int v42, v18, p2

    .line 134
    nop

    .line 135
    nop

    .line 131
    const/16 v48, 0x70

    const/16 v49, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    move-object/from16 v40, v1

    move-object/from16 v43, v0

    invoke-direct/range {v40 .. v49}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;-><init>(IILandroid/graphics/Bitmap;ZLjava/lang/Long;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 136
    goto :goto_c

    .line 117
    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    .end local v2    # "bytes":[B
    .end local v17    # "start":I
    .end local v39    # "lastByte":I
    .local v1, "start":I
    .local v3, "lastByte":I
    :cond_19
    move/from16 v17, v1

    move/from16 v39, v3

    .end local v1    # "start":I
    .end local v3    # "lastByte":I
    .restart local v17    # "start":I
    .restart local v39    # "lastByte":I
    :goto_b
    const/4 v1, 0x0

    .line 221
    .end local v7    # "entry":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$ObjectEntry;
    .end local v17    # "start":I
    .end local v33    # "$i$a$-mapNotNull-BuuFuryLiveOamReader$read$sprites$3":I
    .end local v36    # "size":I
    :goto_c
    if-eqz v1, :cond_1a

    move-object v0, v1

    .line 230
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 221
    .local v1, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v12, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 222
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v1    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v30    # "element$iv$iv":Ljava/lang/Object;
    .end local v31    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_1a
    move-object/from16 v0, p0

    move-object/from16 v1, v35

    move/from16 v2, v37

    move/from16 v3, v39

    const/4 v7, 0x0

    .end local v29    # "element$iv$iv$iv":Ljava/lang/Object;
    goto/16 :goto_8

    .line 231
    .end local v35    # "entries":Ljava/util/List;
    .end local v37    # "firstByte":I
    .end local v39    # "lastByte":I
    .local v1, "entries":Ljava/util/List;
    .local v2, "firstByte":I
    .restart local v3    # "lastByte":I
    :cond_1b
    move-object/from16 v35, v1

    .line 232
    .end local v1    # "entries":Ljava/util/List;
    .end local v15    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v27    # "$i$f$forEach":I
    .restart local v35    # "entries":Ljava/util/List;
    nop

    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .end local v13    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$mapNotNullTo":I
    move-object v0, v12

    check-cast v0, Ljava/util/List;

    .line 213
    nop

    .line 114
    .end local v10    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$mapNotNull":I
    nop

    .line 113
    nop

    .line 138
    .local v0, "sprites":Ljava/util/List;
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;

    invoke-direct {v1, v4, v5, v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;-><init>(IILjava/util/List;)V

    return-object v1

    .line 107
    .end local v0    # "sprites":Ljava/util/List;
    .end local v3    # "lastByte":I
    .end local v6    # "graphics":[B
    .end local v9    # "paletteHash":I
    .end local v35    # "entries":Ljava/util/List;
    .restart local v1    # "entries":Ljava/util/List;
    :cond_1c
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    .line 106
    .end local v2    # "firstByte":I
    :cond_1d
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
