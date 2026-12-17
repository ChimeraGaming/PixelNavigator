.class public final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;
.super Ljava/lang/Object;
.source "MetroidFusionRoomRenderer.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMetroidFusionRoomRenderer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MetroidFusionRoomRenderer.kt\ncom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,149:1\n1#2:150\n1863#3,2:151\n1863#3,2:153\n1863#3,2:155\n*S KotlinDebug\n*F\n+ 1 MetroidFusionRoomRenderer.kt\ncom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer\n*L\n28#1:151,2\n43#1:153,2\n68#1:155,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000V\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0007\n\u0002\u0010\u0005\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0002\u0018\u0000 $2\u00020\u0001:\u0001$B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u0010\u001a\u00020\u0011JH\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00172\u0006\u0010\u0019\u001a\u00020\u00172\u0006\u0010\u001a\u001a\u00020\u00172\u0006\u0010\u001b\u001a\u00020\r2\u0006\u0010\u001c\u001a\u00020\r2\u0006\u0010\u001d\u001a\u00020\u0017H\u0002J\u000c\u0010\u001e\u001a\u00020\u0017*\u00020\u001fH\u0002J\u0014\u0010 \u001a\u00020\u0017*\u00020\r2\u0006\u0010!\u001a\u00020\u0017H\u0002J\u0014\u0010\"\u001a\u00020#*\u00020\r2\u0006\u0010!\u001a\u00020\u0017H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0018\u0010\u0008\u001a\n \n*\u0004\u0018\u00010\t0\tX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000bR\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006%"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;",
        "",
        "context",
        "Landroid/content/Context;",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "assets",
        "Landroid/content/res/AssetManager;",
        "kotlin.jvm.PlatformType",
        "Landroid/content/res/AssetManager;",
        "commonMetatiles",
        "",
        "render",
        "Landroid/graphics/Bitmap;",
        "state",
        "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;",
        "drawTile",
        "",
        "out",
        "",
        "stride",
        "",
        "left",
        "top",
        "entry",
        "palette",
        "vram",
        "charBase",
        "u8",
        "",
        "u16",
        "offset",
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
.field public static final CHUNK:I = 0x4000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final COMMON_TILEMAP_ASSET:Ljava/lang/String; = "games/metroid_fusion/common_tilemap.tt"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CURRENT_AREA_ROOM:J = 0x300002cL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;

.field public static final MAX_PIXELS:J = 0x400000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PALETTE:J = 0x5000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROM_END:J = 0x8800000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROM_START:J = 0x8000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TILEMAP_POINTER:J = 0x3004ddcL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final VRAM:J = 0x6000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field public forceLive:Z

.field public backgroundPalette:[B
.field private final assets:Landroid/content/res/AssetManager;

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final commonMetatiles:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->Companion:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "client"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 11
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->assets:Landroid/content/res/AssetManager;

    .line 12
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "games/metroid_fusion/common_tilemap.tt"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    check-cast v0, Ljava/io/Closeable;

    :try_start_0
    move-object v1, v0

    check-cast v1, Ljava/io/InputStream;

    .line 150
    .local v1, "it":Ljava/io/InputStream;
    const/4 v2, 0x0

    .line 12
    .local v2, "$i$a$-use-MetroidFusionRoomRenderer$commonMetatiles$1":I
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v1}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v1    # "it":Ljava/io/InputStream;
    .end local v2    # "$i$a$-use-MetroidFusionRoomRenderer$commonMetatiles$1":I
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->commonMetatiles:[B

    .line 10
    return-void

    .line 12
    :catchall_0
    move-exception v1

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "client":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "client":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    :catchall_1
    move-exception v2

    invoke-static {v0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public static final synthetic access$getCompanion$p()Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;
    .locals 1

    .line 10
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->Companion:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;

    return-object v0
.end method

.method public static final synthetic access$u16(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;[BI)I
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;
    .param p1, "$receiver"    # [B
    .param p2, "offset"    # I

    .line 10
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->u16([BI)I

    move-result v0

    return v0
.end method

.method private final drawTile([IIIII[B[BI)V
    .locals 17
    .param p1, "out"    # [I
    .param p2, "stride"    # I
    .param p3, "left"    # I
    .param p4, "top"    # I
    .param p5, "entry"    # I
    .param p6, "palette"    # [B
    .param p7, "vram"    # [B
    .param p8, "charBase"    # I

    .line 103
    move-object/from16 v0, p0

    move/from16 v1, p5

    move-object/from16 v2, p7

    and-int/lit16 v3, v1, 0x3ff

    .line 104
    .local v3, "tile":I
    ushr-int/lit8 v4, v1, 0xc

    and-int/lit8 v4, v4, 0xf

    .line 105
    .local v4, "paletteRow":I
    mul-int/lit8 v5, v3, 0x20

    add-int v5, p8, v5

    .line 106
    .local v5, "tileOffset":I
    add-int/lit8 v6, v5, 0x1f

    array-length v7, v2

    if-lt v6, v7, :cond_0

    return-void

    .line 107
    :cond_0
    const/4 v6, 0x0

    .local v6, "y":I
    :goto_0
    const/16 v7, 0x8

    if-ge v6, v7, :cond_6

    const/4 v8, 0x0

    .local v8, "x":I
    :goto_1
    if-ge v8, v7, :cond_5

    .line 108
    and-int/lit16 v9, v1, 0x400

    if-eqz v9, :cond_1

    rsub-int/lit8 v9, v8, 0x7

    goto :goto_2

    :cond_1
    move v9, v8

    .line 109
    .local v9, "sourceX":I
    :goto_2
    and-int/lit16 v10, v1, 0x800

    if-eqz v10, :cond_2

    rsub-int/lit8 v10, v6, 0x7

    goto :goto_3

    :cond_2
    move v10, v6

    .line 110
    .local v10, "sourceY":I
    :goto_3
    mul-int/lit8 v11, v10, 0x4

    add-int/2addr v11, v5

    div-int/lit8 v12, v9, 0x2

    add-int/2addr v11, v12

    aget-byte v11, v2, v11

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->u8(B)I

    move-result v11

    .line 111
    .local v11, "packed":I
    and-int/lit8 v12, v9, 0x1

    if-nez v12, :cond_3

    and-int/lit8 v12, v11, 0xf

    goto :goto_4

    :cond_3
    ushr-int/lit8 v12, v11, 0x4

    .line 112
    .local v12, "nibble":I
    :goto_4
    if-eqz v12, :cond_4

    .line 113
    mul-int/lit8 v13, v4, 0x10

    add-int/2addr v13, v12

    mul-int/lit8 v13, v13, 0x2

    move-object/from16 v14, p6

    invoke-direct {v0, v14, v13}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->u16([BI)I

    move-result v13

    .line 114
    .local v13, "colorValue":I
    add-int v15, p4, v6

    mul-int v15, v15, p2

    add-int v15, v15, p3

    add-int/2addr v15, v8

    .line 115
    and-int/lit8 v7, v13, 0x1f

    mul-int/lit16 v7, v7, 0xff

    div-int/lit8 v7, v7, 0x1f

    .line 116
    ushr-int/lit8 v16, v13, 0x5

    and-int/lit8 v0, v16, 0x1f

    mul-int/lit16 v0, v0, 0xff

    div-int/lit8 v0, v0, 0x1f

    .line 117
    ushr-int/lit8 v16, v13, 0xa

    and-int/lit8 v1, v16, 0x1f

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x1f

    .line 114
    invoke-static {v7, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    aput v0, p1, v15

    goto :goto_5

    .line 112
    .end local v13    # "colorValue":I
    :cond_4
    move-object/from16 v14, p6

    .line 107
    .end local v9    # "sourceX":I
    .end local v10    # "sourceY":I
    .end local v11    # "packed":I
    .end local v12    # "nibble":I
    :goto_5
    add-int/lit8 v8, v8, 0x1

    const/16 v7, 0x8

    move-object/from16 v0, p0

    move/from16 v1, p5

    goto :goto_1

    :cond_5
    move-object/from16 v14, p6

    .end local v8    # "x":I
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, p0

    move/from16 v1, p5

    goto :goto_0

    :cond_6
    move-object/from16 v14, p6

    .line 120
    .end local v6    # "y":I
    return-void
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "$this$u16"    # [B
    .param p2, "offset"    # I

    .line 123
    aget-byte v0, p1, p2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->u8(B)I

    move-result v0

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->u8(B)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final u32([BI)J
    .locals 5
    .param p1, "$this$u32"    # [B
    .param p2, "offset"    # I

    .line 125
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->u16([BI)I

    move-result v0

    int-to-long v0, v0

    add-int/lit8 v2, p2, 0x2

    invoke-direct {p0, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->u16([BI)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method private final u8(B)I
    .locals 1
    .param p1, "$this$u8"    # B

    .line 122
    and-int/lit16 v0, p1, 0xff

    return v0
.end method


# virtual methods
.method public final render(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;)Landroid/graphics/Bitmap;
    .locals 56
    .param p1, "state"    # Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;

    move-object/from16 v10, p0

    const-string v0, "state"

    move-object/from16 v11, p1

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    nop

    .line 17
    const/4 v12, 0x0

    iget-boolean v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->forceLive:Z

    if-nez v0, :cond_1

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v10

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;

    move-object v1, v0

    .local v1, "$this$render_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;
    const/4 v2, 0x0

    .line 18
    .local v2, "$i$a$-runCatching-MetroidFusionRoomRenderer$render$1":I
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->assets:Landroid/content/res/AssetManager;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->getArea()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->getRoom()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "games/metroid_fusion/rooms/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "_"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".png"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v0, v3

    check-cast v0, Ljava/io/InputStream;

    .local v0, "it":Ljava/io/InputStream;
    const/4 v4, 0x0

    .line 19
    .local v4, "$i$a$-use-MetroidFusionRoomRenderer$render$1$1":I
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 18
    .end local v0    # "it":Ljava/io/InputStream;
    .end local v4    # "$i$a$-use-MetroidFusionRoomRenderer$render$1$1":I
    :try_start_2
    invoke-static {v3, v12}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 20
    nop

    .line 17
    .end local v1    # "$this$render_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;
    .end local v2    # "$i$a$-runCatching-MetroidFusionRoomRenderer$render$1":I
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    .line 18
    .restart local v1    # "$this$render_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;
    .restart local v2    # "$i$a$-runCatching-MetroidFusionRoomRenderer$render$1":I
    :catchall_0
    move-exception v0

    move-object v4, v0

    .end local v1    # "$this$render_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;
    .end local v2    # "$i$a$-runCatching-MetroidFusionRoomRenderer$render$1":I
    .end local p1    # "state":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;
    :try_start_3
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v1    # "$this$render_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;
    .restart local v2    # "$i$a$-runCatching-MetroidFusionRoomRenderer$render$1":I
    .restart local p1    # "state":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;
    :catchall_1
    move-exception v0

    move-object v5, v0

    :try_start_4
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "state":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;
    throw v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 17
    .end local v1    # "$this$render_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;
    .end local v2    # "$i$a$-runCatching-MetroidFusionRoomRenderer$render$1":I
    .restart local p1    # "state":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;
    :catchall_2
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 21
    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object v0, v12

    :cond_0
    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 17
    nop

    .line 21
    nop

    .line 150
    .local v0, "it":Landroid/graphics/Bitmap;
    const/4 v1, 0x0

    .line 21
    .local v1, "$i$a$-let-MetroidFusionRoomRenderer$render$2":I
    return-object v0

    .line 24
    .end local v0    # "it":Landroid/graphics/Bitmap;
    .end local v1    # "$i$a$-let-MetroidFusionRoomRenderer$render$2":I
    :cond_1
    const/4 v0, 0x3

    new-array v1, v0, [Lkotlin/Pair;

    const-wide/32 v2, 0x300002c

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v13, 0x0

    aput-object v4, v1, v13

    .line 25
    const-wide/32 v6, 0x3004ddc

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v14, 0x4

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v4, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v15, 0x1

    aput-object v4, v1, v15

    .line 24
    nop

    .line 26
    const-wide/32 v8, 0x5000000

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/16 v16, 0x200

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v4, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v5

    .line 24
    nop

    .line 23
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 28
    .local v4, "requests":Ljava/util/List;
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->getBackgroundLayers()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 151
    .local v1, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_1
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_2

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    .local v18, "element$iv":Ljava/lang/Object;
    move-object/from16 v19, v18

    check-cast v19, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;

    .local v19, "layer":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;
    const/16 v20, 0x0

    .line 29
    .local v20, "$i$a$-forEach-MetroidFusionRoomRenderer$render$3":I
    move-object v8, v4

    check-cast v8, Ljava/util/Collection;

    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->Companion:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;->getIndex()I

    move-result v6

    invoke-virtual {v9, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;->layerMap(I)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;->getWidth()I

    move-result v7

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;->getHeight()I

    move-result v9

    mul-int/2addr v7, v9

    mul-int/2addr v7, v5

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    invoke-interface {v8, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 30
    move-object v6, v4

    check-cast v6, Ljava/util/Collection;

    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->Companion:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;->getIndex()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;->layerControl(I)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 31
    nop

    .line 151
    .end local v19    # "layer":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;
    .end local v20    # "$i$a$-forEach-MetroidFusionRoomRenderer$render$3":I
    const-wide/32 v6, 0x3004ddc

    const-wide/32 v8, 0x5000000

    .end local v18    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 152
    :cond_2
    nop

    .line 32
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    move v0, v13

    :goto_2
    const-wide/32 v8, 0x6000000

    const/16 v6, 0x4000

    if-ge v0, v14, :cond_3

    move v1, v0

    .line 150
    .local v1, "it":I
    const/4 v7, 0x0

    .line 32
    .local v7, "$i$a$-repeat-MetroidFusionRoomRenderer$render$4":I
    move-object v5, v4

    check-cast v5, Ljava/util/Collection;

    mul-int/lit16 v14, v1, 0x4000

    int-to-long v13, v14

    add-long/2addr v13, v8

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v8, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .end local v1    # "it":I
    .end local v7    # "$i$a$-repeat-MetroidFusionRoomRenderer$render$4":I
    add-int/lit8 v0, v0, 0x1

    const/4 v5, 0x2

    const/4 v13, 0x0

    const/4 v14, 0x4

    goto :goto_2

    .line 33
    :cond_3
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v13, 0x140

    invoke-virtual {v0, v4, v13, v14}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v13

    .line 34
    .local v13, "reads":Ljava/util/Map;
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->backgroundPalette:[B

    if-eqz v0, :fixed_palette_done

    const-wide/32 v6, 0x5000000

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v13, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :fixed_palette_done
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v13, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_4

    return-object v12

    :cond_4
    move-object v14, v0

    .line 35
    .local v14, "identity":[B
    const/4 v0, 0x0

    aget-byte v1, v14, v0

    invoke-direct {v10, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->u8(B)I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->getArea()I

    move-result v1

    if-ne v0, v1, :cond_23

    aget-byte v0, v14, v15

    invoke-direct {v10, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->u8(B)I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->getRoom()I

    move-result v1

    if-eq v0, v1, :cond_5

    move-object/from16 v23, v4

    move-object v1, v12

    move-object/from16 v55, v13

    goto/16 :goto_14

    .line 36
    :cond_5
    const-wide/32 v0, 0x3004ddc

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v13, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_6

    return-object v12

    :cond_6
    move-object v5, v0

    .line 37
    .local v5, "pointerBytes":[B
    const-wide/32 v0, 0x5000000

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v13, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, [B

    if-nez v7, :cond_7

    return-object v12

    .line 38
    .local v7, "palette":[B
    :cond_7
    move-object/from16 v21, v7

    const/4 v0, 0x0

    .end local v7    # "palette":[B
    .local v21, "palette":[B
    invoke-direct {v10, v5, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->u32([BI)J

    move-result-wide v6

    .line 39
    .local v6, "tilemapPointer":J
    const-wide/32 v0, 0x8000000

    cmp-long v0, v0, v6

    if-gtz v0, :cond_8

    const-wide/32 v0, 0x8800000

    cmp-long v0, v6, v0

    if-gez v0, :cond_8

    move v0, v15

    goto :goto_3

    :cond_8
    const/4 v0, 0x0

    :goto_3
    if-nez v0, :cond_9

    return-object v12

    .line 40
    :cond_9
    const/high16 v0, 0x10000

    new-array v1, v0, [B

    .line 41
    .local v1, "vram":[B
    const/4 v0, 0x0

    :goto_4
    const/4 v15, 0x4

    if-ge v0, v15, :cond_b

    move v15, v0

    .line 150
    .local v15, "index":I
    const/16 v29, 0x0

    .line 41
    .local v29, "$i$a$-repeat-MetroidFusionRoomRenderer$render$5":I
    mul-int/lit16 v2, v15, 0x4000

    int-to-long v2, v2

    add-long/2addr v2, v8

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v13, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v22, v2

    check-cast v22, [B

    if-nez v22, :cond_a

    return-object v12

    :cond_a
    mul-int/lit16 v2, v15, 0x4000

    const/16 v27, 0xc

    const/16 v28, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v23, v1

    move/from16 v24, v2

    invoke-static/range {v22 .. v28}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .end local v15    # "index":I
    .end local v29    # "$i$a$-repeat-MetroidFusionRoomRenderer$render$5":I
    add-int/lit8 v0, v0, 0x1

    const-wide/32 v2, 0x300002c

    const/4 v15, 0x1

    goto :goto_4

    .line 42
    :cond_b
    const/4 v0, 0x0

    .line 43
    .local v0, "maxBlock":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->getBackgroundLayers()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 153
    .local v3, "$i$f$forEach":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v15, v0

    .end local v0    # "maxBlock":I
    .local v15, "maxBlock":I
    :goto_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const v22, 0x8000

    if-eqz v0, :cond_f

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .local v0, "element$iv":Ljava/lang/Object;
    move-object v9, v0

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;

    .local v9, "layer":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;
    const/16 v23, 0x0

    .line 44
    .local v23, "$i$a$-forEach-MetroidFusionRoomRenderer$render$6":I
    sget-object v12, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->Companion:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;

    move-object/from16 v25, v0

    .end local v0    # "element$iv":Ljava/lang/Object;
    .local v25, "element$iv":Ljava/lang/Object;
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;->getIndex()I

    move-result v0

    invoke-virtual {v12, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;->layerMap(I)J

    move-result-wide v26

    invoke-static/range {v26 .. v27}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v13, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_c

    const/4 v8, 0x0

    return-object v8

    .line 45
    .local v0, "blockMap":[B
    :cond_c
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;->getWidth()I

    move-result v12

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;->getHeight()I

    move-result v26

    mul-int v12, v12, v26

    move-object/from16 v26, v1

    const/4 v1, 0x0

    .end local v1    # "vram":[B
    .local v26, "vram":[B
    :goto_6
    if-ge v1, v12, :cond_e

    move/from16 v27, v1

    .local v27, "it":I
    const/16 v28, 0x0

    .line 46
    .local v28, "$i$a$-repeat-MetroidFusionRoomRenderer$render$6$1":I
    move-object/from16 v29, v2

    .end local v2    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v29, "$this$forEach$iv":Ljava/lang/Iterable;
    mul-int/lit8 v2, v27, 0x2

    invoke-direct {v10, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->u16([BI)I

    move-result v2

    .line 47
    .local v2, "value":I
    and-int v32, v2, v22

    if-nez v32, :cond_d

    invoke-static {v15, v2}, Ljava/lang/Math;->max(II)I

    move-result v15

    .line 48
    :cond_d
    nop

    .line 45
    .end local v2    # "value":I
    .end local v27    # "it":I
    .end local v28    # "$i$a$-repeat-MetroidFusionRoomRenderer$render$6$1":I
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v2, v29

    goto :goto_6

    .line 49
    .end local v29    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v2, "$this$forEach$iv":Ljava/lang/Iterable;
    :cond_e
    move-object/from16 v29, v2

    .line 153
    .end local v0    # "blockMap":[B
    .end local v2    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v9    # "layer":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;
    .end local v23    # "$i$a$-forEach-MetroidFusionRoomRenderer$render$6":I
    .restart local v29    # "$this$forEach$iv":Ljava/lang/Iterable;
    move-object/from16 v1, v26

    const/4 v12, 0x0

    .end local v25    # "element$iv":Ljava/lang/Object;
    goto :goto_5

    .line 154
    .end local v26    # "vram":[B
    .end local v29    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v1    # "vram":[B
    .restart local v2    # "$this$forEach$iv":Ljava/lang/Iterable;
    :cond_f
    move-object/from16 v26, v1

    move-object/from16 v29, v2

    .line 50
    .end local v1    # "vram":[B
    .end local v2    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$forEach":I
    .restart local v26    # "vram":[B
    if-ltz v15, :cond_10

    const/16 v0, 0x800

    if-ge v15, v0, :cond_10

    const/4 v0, 0x1

    goto :goto_7

    :cond_10
    const/4 v0, 0x0

    :goto_7
    if-nez v0, :cond_11

    const/4 v1, 0x0

    return-object v1

    .line 51
    :cond_11
    const/4 v1, 0x0

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    add-int/lit8 v2, v15, 0x1

    mul-int/lit8 v2, v2, 0x8

    invoke-virtual {v0, v6, v7, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_12

    return-object v1

    :cond_12
    move-object v12, v0

    .line 52
    .local v12, "metatiles":[B
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v2, 0x300002c

    const/4 v8, 0x2

    invoke-virtual {v0, v2, v3, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_13

    return-object v1

    :cond_13
    move-object/from16 v16, v0

    .line 53
    .local v16, "finalIdentity":[B
    const/4 v0, 0x0

    aget-byte v1, v16, v0

    invoke-direct {v10, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->u8(B)I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->getArea()I

    move-result v1

    if-ne v0, v1, :cond_22

    const/4 v0, 0x1

    aget-byte v1, v16, v0

    invoke-direct {v10, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->u8(B)I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->getRoom()I

    move-result v2

    if-eq v1, v2, :cond_14

    move-object/from16 v23, v4

    move-object/from16 v49, v5

    move-wide/from16 v53, v6

    move-object/from16 v39, v12

    move-object/from16 v55, v13

    move-object/from16 v7, v21

    const/4 v1, 0x0

    goto/16 :goto_13

    .line 54
    :cond_14
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->getRoomWidth()I

    move-result v1

    mul-int/lit8 v9, v1, 0x10

    .line 55
    .local v9, "bitmapWidth":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->getRoomHeight()I

    move-result v1

    mul-int/lit8 v8, v1, 0x10

    .line 56
    .local v8, "bitmapHeight":I
    int-to-long v1, v9

    move-object/from16 v23, v4

    .end local v4    # "requests":Ljava/util/List;
    .local v23, "requests":Ljava/util/List;
    int-to-long v3, v8

    mul-long/2addr v3, v1

    .line 57
    .local v3, "pixelCount":J
    const-wide/16 v1, 0x1

    cmp-long v1, v1, v3

    if-gtz v1, :cond_15

    const-wide/32 v1, 0x400001

    cmp-long v1, v3, v1

    if-gez v1, :cond_15

    move v1, v0

    goto :goto_8

    :cond_15
    const/4 v1, 0x0

    :goto_8
    if-nez v1, :cond_16

    const/4 v1, 0x0

    return-object v1

    .line 58
    :cond_16
    nop

    .line 59
    long-to-int v1, v3

    :try_start_5
    new-array v2, v1, [I
    :try_end_5
    .catch Ljava/lang/OutOfMemoryError; {:try_start_5 .. :try_end_5} :catch_2

    const/4 v0, 0x0

    :goto_9
    if-ge v0, v1, :cond_17

    const/16 v19, 0x0

    :try_start_6
    aput v19, v2, v0
    :try_end_6
    .catch Ljava/lang/OutOfMemoryError; {:try_start_6 .. :try_end_6} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 60
    :catch_0
    move-exception v0

    move-wide/from16 v44, v3

    move-object/from16 v49, v5

    move-wide/from16 v53, v6

    move-object/from16 v39, v12

    move-object/from16 v55, v13

    move-object/from16 v7, v21

    move v13, v8

    move v12, v9

    goto/16 :goto_12

    .line 58
    :cond_17
    nop

    .line 63
    .local v2, "pixels":[I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->getBackgroundLayers()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 64
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$render$$inlined$compareByDescending$1;

    invoke-direct {v1, v13, v10}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$render$$inlined$compareByDescending$1;-><init>(Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;)V

    check-cast v1, Ljava/util/Comparator;

    .line 66
    move-object/from16 v25, v2

    .end local v2    # "pixels":[I
    .local v25, "pixels":[I
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$render$$inlined$thenByDescending$1;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$render$$inlined$thenByDescending$1;-><init>(Ljava/util/Comparator;)V

    check-cast v2, Ljava/util/Comparator;

    .line 63
    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v27

    .line 68
    .local v27, "orderedLayers":Ljava/util/List;
    move-object/from16 v0, v27

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/16 v28, 0x0

    .line 155
    .local v28, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v29

    :goto_a
    invoke-interface/range {v29 .. v29}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface/range {v29 .. v29}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v30

    .local v30, "element$iv":Ljava/lang/Object;
    move-object/from16 v31, v30

    check-cast v31, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;

    .local v31, "layer":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;
    const/16 v32, 0x0

    .line 69
    .local v32, "$i$a$-forEach-MetroidFusionRoomRenderer$render$7":I
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->Companion:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;

    invoke-virtual/range {v31 .. v31}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;->getIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;->layerMap(I)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v13, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-nez v1, :cond_18

    move-object/from16 v33, v0

    move-wide/from16 v44, v3

    move-object/from16 v49, v5

    move-wide/from16 v53, v6

    move-object/from16 v39, v12

    move-object/from16 v55, v13

    move-object/from16 v7, v21

    move-object/from16 v10, v25

    const/16 v17, 0x3

    const/16 v36, 0x4000

    const/16 v48, 0x4

    const/16 v51, 0x0

    move v13, v8

    move v12, v9

    goto/16 :goto_10

    :cond_18
    move-object v2, v1

    .line 70
    .local v2, "blockMap":[B
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->Companion:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;

    move-object/from16 v33, v0

    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v33, "$this$forEach$iv":Ljava/lang/Iterable;
    invoke-virtual/range {v31 .. v31}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;->getIndex()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;->layerControl(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v13, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_20

    const/4 v1, 0x0

    invoke-direct {v10, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->u16([BI)I

    move-result v0

    .line 71
    .local v0, "control":I
    ushr-int/lit8 v19, v0, 0x2

    const/16 v17, 0x3

    and-int/lit8 v1, v19, 0x3

    move/from16 v19, v0

    const/16 v0, 0x4000

    .end local v0    # "control":I
    .local v19, "control":I
    mul-int/2addr v1, v0

    .line 72
    .local v1, "charBase":I
    invoke-virtual/range {v31 .. v31}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;->getWidth()I

    move-result v20

    invoke-virtual/range {v31 .. v31}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;->getHeight()I

    move-result v35

    mul-int v0, v20, v35

    const/4 v11, 0x0

    :goto_b
    if-ge v11, v0, :cond_1f

    move/from16 v20, v11

    .local v20, "blockIndex":I
    const/16 v35, 0x0

    .line 73
    .local v35, "$i$a$-repeat-MetroidFusionRoomRenderer$render$7$1":I
    move/from16 v37, v0

    mul-int/lit8 v0, v20, 0x2

    invoke-direct {v10, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->u16([BI)I

    move-result v0

    .line 76
    .local v0, "rawBlock":I
    and-int v38, v0, v22

    if-eqz v38, :cond_19

    const/16 v38, 0x1

    goto :goto_c

    :cond_19
    const/16 v38, 0x0

    .line 77
    .local v38, "common":Z
    :goto_c
    move-object/from16 v39, v12

    .end local v12    # "metatiles":[B
    .local v39, "metatiles":[B
    and-int/lit16 v12, v0, 0x7fff

    .line 78
    .local v12, "block":I
    if-eqz v38, :cond_1a

    move/from16 v40, v0

    .end local v0    # "rawBlock":I
    .local v40, "rawBlock":I
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->commonMetatiles:[B

    goto :goto_d

    .end local v40    # "rawBlock":I
    .restart local v0    # "rawBlock":I
    :cond_1a
    move/from16 v40, v0

    .end local v0    # "rawBlock":I
    .restart local v40    # "rawBlock":I
    move-object/from16 v0, v39

    .line 79
    .local v0, "catalog":[B
    :goto_d
    mul-int/lit8 v41, v12, 0x8

    .line 80
    .local v41, "blockOffset":I
    move/from16 v42, v1

    .end local v1    # "charBase":I
    .local v42, "charBase":I
    add-int/lit8 v1, v41, 0x7

    move-object/from16 v43, v2

    .end local v2    # "blockMap":[B
    .local v43, "blockMap":[B
    array-length v2, v0

    if-ge v1, v2, :cond_1e

    .line 81
    invoke-virtual/range {v31 .. v31}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;->getWidth()I

    move-result v1

    rem-int v2, v20, v1

    .line 82
    .local v2, "blockX":I
    invoke-virtual/range {v31 .. v31}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;->getWidth()I

    move-result v1

    div-int v1, v20, v1

    .line 83
    .local v1, "blockY":I
    move-wide/from16 v44, v3

    .end local v3    # "pixelCount":J
    .local v44, "pixelCount":J
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->getRoomWidth()I

    move-result v3

    if-ge v2, v3, :cond_1d

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;->getRoomHeight()I

    move-result v3

    if-lt v1, v3, :cond_1b

    move-object/from16 v49, v5

    move-wide/from16 v53, v6

    move v12, v9

    move-object/from16 v55, v13

    move-object/from16 v7, v21

    move-object/from16 v10, v25

    move/from16 v34, v42

    move-object/from16 v25, v43

    const/16 v36, 0x4000

    const/16 v48, 0x4

    const/16 v51, 0x0

    move v13, v8

    goto/16 :goto_f

    .line 84
    :cond_1b
    const/4 v4, 0x0

    :goto_e
    const/4 v3, 0x4

    if-ge v4, v3, :cond_1c

    move/from16 v18, v4

    .local v18, "quadrant":I
    const/16 v46, 0x0

    .line 85
    .local v46, "$i$a$-repeat-MetroidFusionRoomRenderer$render$7$1$1":I
    mul-int/lit8 v47, v18, 0x2

    add-int v3, v41, v47

    invoke-direct {v10, v0, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->u16([BI)I

    move-result v47

    .line 86
    .local v47, "entry":I
    nop

    .line 87
    nop

    .line 88
    mul-int/lit8 v3, v2, 0x10

    and-int/lit8 v49, v18, 0x1

    mul-int/lit8 v49, v49, 0x8

    add-int v49, v3, v49

    .line 89
    mul-int/lit8 v3, v1, 0x10

    ushr-int/lit8 v50, v18, 0x1

    mul-int/lit8 v50, v50, 0x8

    add-int v50, v3, v50

    .line 90
    nop

    .line 86
    move/from16 v34, v42

    const/16 v51, 0x0

    move/from16 v42, v1

    .end local v1    # "blockY":I
    .local v34, "charBase":I
    .local v42, "blockY":I
    move-object/from16 v1, p0

    move-object/from16 v3, v25

    move-object/from16 v25, v43

    move/from16 v43, v2

    .end local v2    # "blockX":I
    .local v3, "pixels":[I
    .local v25, "blockMap":[B
    .local v43, "blockX":I
    move-object v2, v3

    move-object v10, v3

    const/16 v48, 0x4

    .end local v3    # "pixels":[I
    .local v10, "pixels":[I
    move v3, v9

    move/from16 v52, v4

    move/from16 v4, v49

    move-object/from16 v49, v5

    .end local v5    # "pointerBytes":[B
    .local v49, "pointerBytes":[B
    move/from16 v5, v50

    move-wide/from16 v53, v6

    const/16 v36, 0x4000

    .end local v6    # "tilemapPointer":J
    .local v53, "tilemapPointer":J
    move/from16 v6, v47

    move v7, v8

    .end local v8    # "bitmapHeight":I
    .local v7, "bitmapHeight":I
    move-object/from16 v8, v26

    move/from16 v50, v12

    move v12, v9

    .end local v9    # "bitmapWidth":I
    .local v12, "bitmapWidth":I
    .local v50, "block":I
    move/from16 v9, v34

    move-object/from16 v55, v13

    move v13, v7

    move-object/from16 v7, v21

    .end local v21    # "palette":[B
    .local v7, "palette":[B
    .local v13, "bitmapHeight":I
    .local v55, "reads":Ljava/util/Map;
    invoke-direct/range {v1 .. v9}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->drawTile([IIIII[B[BI)V

    .line 92
    nop

    .line 84
    .end local v18    # "quadrant":I
    .end local v46    # "$i$a$-repeat-MetroidFusionRoomRenderer$render$7$1$1":I
    .end local v47    # "entry":I
    add-int/lit8 v4, v52, 0x1

    move v9, v12

    move v8, v13

    move/from16 v1, v42

    move/from16 v2, v43

    move-object/from16 v5, v49

    move/from16 v12, v50

    move-wide/from16 v6, v53

    move-object/from16 v13, v55

    move-object/from16 v43, v25

    move/from16 v42, v34

    move-object/from16 v25, v10

    move-object/from16 v10, p0

    goto :goto_e

    .line 93
    .end local v7    # "palette":[B
    .end local v10    # "pixels":[I
    .end local v34    # "charBase":I
    .end local v49    # "pointerBytes":[B
    .end local v50    # "block":I
    .end local v53    # "tilemapPointer":J
    .end local v55    # "reads":Ljava/util/Map;
    .restart local v1    # "blockY":I
    .restart local v2    # "blockX":I
    .restart local v5    # "pointerBytes":[B
    .restart local v6    # "tilemapPointer":J
    .restart local v8    # "bitmapHeight":I
    .restart local v9    # "bitmapWidth":I
    .local v12, "block":I
    .local v13, "reads":Ljava/util/Map;
    .restart local v21    # "palette":[B
    .local v25, "pixels":[I
    .local v42, "charBase":I
    .local v43, "blockMap":[B
    :cond_1c
    move/from16 v48, v3

    move-object/from16 v49, v5

    move-wide/from16 v53, v6

    move/from16 v50, v12

    move-object/from16 v55, v13

    move-object/from16 v7, v21

    move-object/from16 v10, v25

    move/from16 v34, v42

    move-object/from16 v25, v43

    const/16 v36, 0x4000

    const/16 v51, 0x0

    move/from16 v42, v1

    move/from16 v43, v2

    move v13, v8

    move v12, v9

    .end local v1    # "blockY":I
    .end local v2    # "blockX":I
    .end local v5    # "pointerBytes":[B
    .end local v6    # "tilemapPointer":J
    .end local v8    # "bitmapHeight":I
    .end local v9    # "bitmapWidth":I
    .end local v21    # "palette":[B
    .restart local v7    # "palette":[B
    .restart local v10    # "pixels":[I
    .local v12, "bitmapWidth":I
    .local v13, "bitmapHeight":I
    .local v25, "blockMap":[B
    .restart local v34    # "charBase":I
    .local v42, "blockY":I
    .local v43, "blockX":I
    .restart local v49    # "pointerBytes":[B
    .restart local v50    # "block":I
    .restart local v53    # "tilemapPointer":J
    .restart local v55    # "reads":Ljava/util/Map;
    goto :goto_f

    .line 83
    .end local v7    # "palette":[B
    .end local v10    # "pixels":[I
    .end local v34    # "charBase":I
    .end local v49    # "pointerBytes":[B
    .end local v50    # "block":I
    .end local v53    # "tilemapPointer":J
    .end local v55    # "reads":Ljava/util/Map;
    .restart local v1    # "blockY":I
    .restart local v2    # "blockX":I
    .restart local v5    # "pointerBytes":[B
    .restart local v6    # "tilemapPointer":J
    .restart local v8    # "bitmapHeight":I
    .restart local v9    # "bitmapWidth":I
    .local v12, "block":I
    .local v13, "reads":Ljava/util/Map;
    .restart local v21    # "palette":[B
    .local v25, "pixels":[I
    .local v42, "charBase":I
    .local v43, "blockMap":[B
    :cond_1d
    move-object/from16 v49, v5

    move-wide/from16 v53, v6

    move/from16 v50, v12

    move-object/from16 v55, v13

    move-object/from16 v7, v21

    move-object/from16 v10, v25

    move/from16 v34, v42

    move-object/from16 v25, v43

    const/16 v36, 0x4000

    const/16 v48, 0x4

    const/16 v51, 0x0

    move/from16 v42, v1

    move/from16 v43, v2

    move v13, v8

    move v12, v9

    .end local v1    # "blockY":I
    .end local v2    # "blockX":I
    .end local v5    # "pointerBytes":[B
    .end local v6    # "tilemapPointer":J
    .end local v8    # "bitmapHeight":I
    .end local v9    # "bitmapWidth":I
    .end local v21    # "palette":[B
    .restart local v7    # "palette":[B
    .restart local v10    # "pixels":[I
    .local v12, "bitmapWidth":I
    .local v13, "bitmapHeight":I
    .local v25, "blockMap":[B
    .restart local v34    # "charBase":I
    .local v42, "blockY":I
    .local v43, "blockX":I
    .restart local v49    # "pointerBytes":[B
    .restart local v50    # "block":I
    .restart local v53    # "tilemapPointer":J
    .restart local v55    # "reads":Ljava/util/Map;
    goto :goto_f

    .line 80
    .end local v7    # "palette":[B
    .end local v10    # "pixels":[I
    .end local v34    # "charBase":I
    .end local v44    # "pixelCount":J
    .end local v49    # "pointerBytes":[B
    .end local v50    # "block":I
    .end local v53    # "tilemapPointer":J
    .end local v55    # "reads":Ljava/util/Map;
    .local v3, "pixelCount":J
    .restart local v5    # "pointerBytes":[B
    .restart local v6    # "tilemapPointer":J
    .restart local v8    # "bitmapHeight":I
    .restart local v9    # "bitmapWidth":I
    .local v12, "block":I
    .local v13, "reads":Ljava/util/Map;
    .restart local v21    # "palette":[B
    .local v25, "pixels":[I
    .local v42, "charBase":I
    .local v43, "blockMap":[B
    :cond_1e
    move-wide/from16 v44, v3

    move-object/from16 v49, v5

    move-wide/from16 v53, v6

    move/from16 v50, v12

    move-object/from16 v55, v13

    move-object/from16 v7, v21

    move-object/from16 v10, v25

    move/from16 v34, v42

    move-object/from16 v25, v43

    const/16 v36, 0x4000

    const/16 v48, 0x4

    const/16 v51, 0x0

    move v13, v8

    move v12, v9

    .line 72
    .end local v0    # "catalog":[B
    .end local v3    # "pixelCount":J
    .end local v5    # "pointerBytes":[B
    .end local v6    # "tilemapPointer":J
    .end local v8    # "bitmapHeight":I
    .end local v9    # "bitmapWidth":I
    .end local v20    # "blockIndex":I
    .end local v21    # "palette":[B
    .end local v35    # "$i$a$-repeat-MetroidFusionRoomRenderer$render$7$1":I
    .end local v38    # "common":Z
    .end local v40    # "rawBlock":I
    .end local v41    # "blockOffset":I
    .end local v42    # "charBase":I
    .end local v43    # "blockMap":[B
    .restart local v7    # "palette":[B
    .restart local v10    # "pixels":[I
    .local v12, "bitmapWidth":I
    .local v13, "bitmapHeight":I
    .local v25, "blockMap":[B
    .restart local v34    # "charBase":I
    .restart local v44    # "pixelCount":J
    .restart local v49    # "pointerBytes":[B
    .restart local v53    # "tilemapPointer":J
    .restart local v55    # "reads":Ljava/util/Map;
    :goto_f
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v21, v7

    move v9, v12

    move v8, v13

    move-object/from16 v2, v25

    move/from16 v1, v34

    move/from16 v0, v37

    move-object/from16 v12, v39

    move-wide/from16 v3, v44

    move-object/from16 v5, v49

    move-wide/from16 v6, v53

    move-object/from16 v13, v55

    move-object/from16 v25, v10

    move-object/from16 v10, p0

    goto/16 :goto_b

    .line 94
    .end local v7    # "palette":[B
    .end local v10    # "pixels":[I
    .end local v34    # "charBase":I
    .end local v39    # "metatiles":[B
    .end local v44    # "pixelCount":J
    .end local v49    # "pointerBytes":[B
    .end local v53    # "tilemapPointer":J
    .end local v55    # "reads":Ljava/util/Map;
    .local v1, "charBase":I
    .local v2, "blockMap":[B
    .restart local v3    # "pixelCount":J
    .restart local v5    # "pointerBytes":[B
    .restart local v6    # "tilemapPointer":J
    .restart local v8    # "bitmapHeight":I
    .restart local v9    # "bitmapWidth":I
    .local v12, "metatiles":[B
    .local v13, "reads":Ljava/util/Map;
    .restart local v21    # "palette":[B
    .local v25, "pixels":[I
    :cond_1f
    move/from16 v34, v1

    move-wide/from16 v44, v3

    move-object/from16 v49, v5

    move-wide/from16 v53, v6

    move-object/from16 v39, v12

    move-object/from16 v55, v13

    move-object/from16 v7, v21

    move-object/from16 v10, v25

    const/16 v36, 0x4000

    const/16 v48, 0x4

    const/16 v51, 0x0

    move-object/from16 v25, v2

    move v13, v8

    move v12, v9

    .end local v1    # "charBase":I
    .end local v2    # "blockMap":[B
    .end local v3    # "pixelCount":J
    .end local v5    # "pointerBytes":[B
    .end local v6    # "tilemapPointer":J
    .end local v8    # "bitmapHeight":I
    .end local v9    # "bitmapWidth":I
    .end local v21    # "palette":[B
    .restart local v7    # "palette":[B
    .restart local v10    # "pixels":[I
    .local v12, "bitmapWidth":I
    .local v13, "bitmapHeight":I
    .local v25, "blockMap":[B
    .restart local v34    # "charBase":I
    .restart local v39    # "metatiles":[B
    .restart local v44    # "pixelCount":J
    .restart local v49    # "pointerBytes":[B
    .restart local v53    # "tilemapPointer":J
    .restart local v55    # "reads":Ljava/util/Map;
    goto :goto_10

    .line 70
    .end local v7    # "palette":[B
    .end local v10    # "pixels":[I
    .end local v19    # "control":I
    .end local v34    # "charBase":I
    .end local v39    # "metatiles":[B
    .end local v44    # "pixelCount":J
    .end local v49    # "pointerBytes":[B
    .end local v53    # "tilemapPointer":J
    .end local v55    # "reads":Ljava/util/Map;
    .restart local v2    # "blockMap":[B
    .restart local v3    # "pixelCount":J
    .restart local v5    # "pointerBytes":[B
    .restart local v6    # "tilemapPointer":J
    .restart local v8    # "bitmapHeight":I
    .restart local v9    # "bitmapWidth":I
    .local v12, "metatiles":[B
    .local v13, "reads":Ljava/util/Map;
    .restart local v21    # "palette":[B
    .local v25, "pixels":[I
    :cond_20
    move-wide/from16 v44, v3

    move-object/from16 v49, v5

    move-wide/from16 v53, v6

    move-object/from16 v39, v12

    move-object/from16 v55, v13

    move-object/from16 v7, v21

    move-object/from16 v10, v25

    const/16 v17, 0x3

    const/16 v36, 0x4000

    const/16 v48, 0x4

    const/16 v51, 0x0

    move-object/from16 v25, v2

    move v13, v8

    move v12, v9

    .line 155
    .end local v2    # "blockMap":[B
    .end local v3    # "pixelCount":J
    .end local v5    # "pointerBytes":[B
    .end local v6    # "tilemapPointer":J
    .end local v8    # "bitmapHeight":I
    .end local v9    # "bitmapWidth":I
    .end local v21    # "palette":[B
    .end local v25    # "pixels":[I
    .end local v31    # "layer":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;
    .end local v32    # "$i$a$-forEach-MetroidFusionRoomRenderer$render$7":I
    .restart local v7    # "palette":[B
    .restart local v10    # "pixels":[I
    .local v12, "bitmapWidth":I
    .local v13, "bitmapHeight":I
    .restart local v39    # "metatiles":[B
    .restart local v44    # "pixelCount":J
    .restart local v49    # "pointerBytes":[B
    .restart local v53    # "tilemapPointer":J
    .restart local v55    # "reads":Ljava/util/Map;
    :goto_10
    move-object/from16 v11, p1

    move-object/from16 v21, v7

    move-object/from16 v25, v10

    move v9, v12

    move v8, v13

    move-object/from16 v0, v33

    move-object/from16 v12, v39

    move-wide/from16 v3, v44

    move-object/from16 v5, v49

    move-wide/from16 v6, v53

    move-object/from16 v13, v55

    move-object/from16 v10, p0

    .end local v30    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_a

    .line 156
    .end local v7    # "palette":[B
    .end local v10    # "pixels":[I
    .end local v33    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v39    # "metatiles":[B
    .end local v44    # "pixelCount":J
    .end local v49    # "pointerBytes":[B
    .end local v53    # "tilemapPointer":J
    .end local v55    # "reads":Ljava/util/Map;
    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v3    # "pixelCount":J
    .restart local v5    # "pointerBytes":[B
    .restart local v6    # "tilemapPointer":J
    .restart local v8    # "bitmapHeight":I
    .restart local v9    # "bitmapWidth":I
    .local v12, "metatiles":[B
    .local v13, "reads":Ljava/util/Map;
    .restart local v21    # "palette":[B
    .restart local v25    # "pixels":[I
    :cond_21
    move-object/from16 v33, v0

    move-wide/from16 v44, v3

    move-object/from16 v49, v5

    move-wide/from16 v53, v6

    move-object/from16 v39, v12

    move-object/from16 v55, v13

    move-object/from16 v7, v21

    move-object/from16 v10, v25

    move v13, v8

    move v12, v9

    .line 95
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v3    # "pixelCount":J
    .end local v5    # "pointerBytes":[B
    .end local v6    # "tilemapPointer":J
    .end local v8    # "bitmapHeight":I
    .end local v9    # "bitmapWidth":I
    .end local v21    # "palette":[B
    .end local v25    # "pixels":[I
    .end local v28    # "$i$f$forEach":I
    .restart local v7    # "palette":[B
    .restart local v10    # "pixels":[I
    .local v12, "bitmapWidth":I
    .local v13, "bitmapHeight":I
    .restart local v39    # "metatiles":[B
    .restart local v44    # "pixelCount":J
    .restart local v49    # "pointerBytes":[B
    .restart local v53    # "tilemapPointer":J
    .restart local v55    # "reads":Ljava/util/Map;
    nop

    .line 96
    :try_start_7
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v10, v12, v13, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_7
    .catch Ljava/lang/OutOfMemoryError; {:try_start_7 .. :try_end_7} :catch_1

    goto :goto_11

    .line 97
    :catch_1
    move-exception v0

    .line 98
    .local v0, "<unused var>":Ljava/lang/OutOfMemoryError;
    const/4 v0, 0x0

    .line 95
    .end local v0    # "<unused var>":Ljava/lang/OutOfMemoryError;
    :goto_11
    return-object v0

    .line 60
    .end local v7    # "palette":[B
    .end local v10    # "pixels":[I
    .end local v27    # "orderedLayers":Ljava/util/List;
    .end local v39    # "metatiles":[B
    .end local v44    # "pixelCount":J
    .end local v49    # "pointerBytes":[B
    .end local v53    # "tilemapPointer":J
    .end local v55    # "reads":Ljava/util/Map;
    .restart local v3    # "pixelCount":J
    .restart local v5    # "pointerBytes":[B
    .restart local v6    # "tilemapPointer":J
    .restart local v8    # "bitmapHeight":I
    .restart local v9    # "bitmapWidth":I
    .local v12, "metatiles":[B
    .local v13, "reads":Ljava/util/Map;
    .restart local v21    # "palette":[B
    :catch_2
    move-exception v0

    move-wide/from16 v44, v3

    move-object/from16 v49, v5

    move-wide/from16 v53, v6

    move-object/from16 v39, v12

    move-object/from16 v55, v13

    move-object/from16 v7, v21

    move v13, v8

    move v12, v9

    .line 61
    .end local v3    # "pixelCount":J
    .end local v5    # "pointerBytes":[B
    .end local v6    # "tilemapPointer":J
    .end local v8    # "bitmapHeight":I
    .end local v9    # "bitmapWidth":I
    .end local v21    # "palette":[B
    .restart local v0    # "<unused var>":Ljava/lang/OutOfMemoryError;
    .restart local v7    # "palette":[B
    .local v12, "bitmapWidth":I
    .local v13, "bitmapHeight":I
    .restart local v39    # "metatiles":[B
    .restart local v44    # "pixelCount":J
    .restart local v49    # "pointerBytes":[B
    .restart local v53    # "tilemapPointer":J
    .restart local v55    # "reads":Ljava/util/Map;
    :goto_12
    const/4 v1, 0x0

    return-object v1

    .line 53
    .end local v0    # "<unused var>":Ljava/lang/OutOfMemoryError;
    .end local v7    # "palette":[B
    .end local v23    # "requests":Ljava/util/List;
    .end local v39    # "metatiles":[B
    .end local v44    # "pixelCount":J
    .end local v49    # "pointerBytes":[B
    .end local v53    # "tilemapPointer":J
    .end local v55    # "reads":Ljava/util/Map;
    .restart local v4    # "requests":Ljava/util/List;
    .restart local v5    # "pointerBytes":[B
    .restart local v6    # "tilemapPointer":J
    .local v12, "metatiles":[B
    .local v13, "reads":Ljava/util/Map;
    .restart local v21    # "palette":[B
    :cond_22
    move-object/from16 v23, v4

    move-object/from16 v49, v5

    move-wide/from16 v53, v6

    move-object/from16 v39, v12

    move-object/from16 v55, v13

    move-object/from16 v7, v21

    const/4 v1, 0x0

    .end local v4    # "requests":Ljava/util/List;
    .end local v5    # "pointerBytes":[B
    .end local v6    # "tilemapPointer":J
    .end local v12    # "metatiles":[B
    .end local v13    # "reads":Ljava/util/Map;
    .end local v21    # "palette":[B
    .restart local v7    # "palette":[B
    .restart local v23    # "requests":Ljava/util/List;
    .restart local v39    # "metatiles":[B
    .restart local v49    # "pointerBytes":[B
    .restart local v53    # "tilemapPointer":J
    .restart local v55    # "reads":Ljava/util/Map;
    :goto_13
    return-object v1

    .line 35
    .end local v7    # "palette":[B
    .end local v15    # "maxBlock":I
    .end local v16    # "finalIdentity":[B
    .end local v23    # "requests":Ljava/util/List;
    .end local v26    # "vram":[B
    .end local v39    # "metatiles":[B
    .end local v49    # "pointerBytes":[B
    .end local v53    # "tilemapPointer":J
    .end local v55    # "reads":Ljava/util/Map;
    .restart local v4    # "requests":Ljava/util/List;
    .restart local v13    # "reads":Ljava/util/Map;
    :cond_23
    move-object/from16 v23, v4

    move-object v1, v12

    move-object/from16 v55, v13

    .end local v4    # "requests":Ljava/util/List;
    .end local v13    # "reads":Ljava/util/Map;
    .restart local v23    # "requests":Ljava/util/List;
    .restart local v55    # "reads":Ljava/util/Map;
    :goto_14
    return-object v1
.end method
