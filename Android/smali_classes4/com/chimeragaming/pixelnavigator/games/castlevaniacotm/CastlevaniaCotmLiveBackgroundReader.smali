.class public final Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;
.super Ljava/lang/Object;
.source "CastlevaniaCotmLiveBackgroundReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;,
        Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCastlevaniaCotmLiveBackgroundReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CastlevaniaCotmLiveBackgroundReader.kt\ncom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,85:1\n1#2:86\n1#2:97\n1611#3,9:87\n1863#3:96\n1864#3:98\n1620#3:99\n1863#3,2:100\n295#3,2:102\n*S KotlinDebug\n*F\n+ 1 CastlevaniaCotmLiveBackgroundReader.kt\ncom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader\n*L\n21#1:97\n21#1:87,9\n21#1:96\n21#1:98\n21#1:99\n24#1:100,2\n28#1:102,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0003\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0005\n\u0002\u0008\u0004\u0018\u0000 \u001a2\u00020\u0001:\u0002\u0019\u001aB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J0\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\u0011H\u0002J\u0018\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\u0013H\u0002J\u000c\u0010\u0016\u001a\u00020\u0013*\u00020\u0017H\u0002J\u0014\u0010\u0018\u001a\u00020\u0013*\u00020\r2\u0006\u0010\u0015\u001a\u00020\u0013H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "read",
        "Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmBackground;",
        "draw",
        "",
        "bg",
        "Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;",
        "io",
        "",
        "palette",
        "vram",
        "out",
        "",
        "color",
        "",
        "bytes",
        "offset",
        "u8",
        "",
        "u16",
        "Bg",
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

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Companion;

.field public static final IO:J = 0x4000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PALETTE:J = 0x5000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SCREEN_H:I = 0xa0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SCREEN_W:I = 0xf0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final VRAM:J = 0x6000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method private final color([BI)I
    .locals 4
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 73
    const/4 v0, 0x0

    if-ltz p2, :cond_0

    array-length v1, p1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ge p2, v1, :cond_0

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-nez v2, :cond_1

    return v0

    .line 74
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->u16([BI)I

    move-result v0

    .line 75
    .local v0, "value":I
    and-int/lit8 v1, v0, 0x1f

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x1f

    ushr-int/lit8 v2, v0, 0x5

    and-int/lit8 v2, v2, 0x1f

    mul-int/lit16 v2, v2, 0xff

    div-int/lit8 v2, v2, 0x1f

    ushr-int/lit8 v3, v0, 0xa

    and-int/lit8 v3, v3, 0x1f

    mul-int/lit16 v3, v3, 0xff

    div-int/lit8 v3, v3, 0x1f

    invoke-static {v1, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    return v1
.end method

.method private final draw(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;[B[B[B[I)V
    .locals 30
    .param p1, "bg"    # Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;
    .param p2, "io"    # [B
    .param p3, "palette"    # [B
    .param p4, "vram"    # [B
    .param p5, "out"    # [I

    .line 37
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;->getControl()I

    move-result v3

    .line 38
    .local v3, "cnt":I
    ushr-int/lit8 v4, v3, 0x2

    and-int/lit8 v4, v4, 0x3

    mul-int/lit16 v4, v4, 0x4000

    .line 39
    .local v4, "charBase":I
    ushr-int/lit8 v5, v3, 0x8

    and-int/lit8 v5, v5, 0x1f

    mul-int/lit16 v5, v5, 0x800

    .line 40
    .local v5, "screenBase":I
    and-int/lit16 v6, v3, 0x80

    if-eqz v6, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    .line 41
    .local v6, "eightBit":Z
    :goto_0
    ushr-int/lit8 v9, v3, 0xe

    and-int/lit8 v9, v9, 0x3

    .line 42
    .local v9, "size":I
    const/16 v10, 0x40

    packed-switch v9, :pswitch_data_0

    :pswitch_0
    const/16 v12, 0x20

    goto :goto_1

    :pswitch_1
    move v12, v10

    .line 43
    .local v12, "widthTiles":I
    :goto_1
    const/4 v13, 0x2

    if-lt v9, v13, :cond_1

    goto :goto_2

    :cond_1
    const/16 v10, 0x20

    .line 44
    .local v10, "heightTiles":I
    :goto_2
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;->getIndex()I

    move-result v14

    mul-int/lit8 v14, v14, 0x4

    add-int/lit8 v14, v14, 0x10

    invoke-direct {v0, v1, v14}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->u16([BI)I

    move-result v14

    and-int/lit16 v14, v14, 0x1ff

    .line 45
    .local v14, "scrollX":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;->getIndex()I

    move-result v15

    mul-int/lit8 v15, v15, 0x4

    add-int/lit8 v15, v15, 0x12

    invoke-direct {v0, v1, v15}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->u16([BI)I

    move-result v15

    and-int/lit16 v15, v15, 0x1ff

    .line 46
    .local v15, "scrollY":I
    const/16 v16, 0x0

    move/from16 v8, v16

    .local v8, "sy":I
    :goto_3
    const/16 v7, 0xa0

    if-ge v8, v7, :cond_11

    const/4 v7, 0x0

    .local v7, "sx":I
    :goto_4
    const/16 v11, 0xf0

    if-ge v7, v11, :cond_10

    .line 47
    add-int v11, v14, v7

    mul-int/lit8 v13, v12, 0x8

    invoke-static {v11, v13}, Ljava/lang/Math;->floorMod(II)I

    move-result v11

    .line 48
    .local v11, "wx":I
    add-int v13, v15, v8

    mul-int/lit8 v1, v10, 0x8

    invoke-static {v13, v1}, Ljava/lang/Math;->floorMod(II)I

    move-result v1

    .line 49
    .local v1, "wy":I
    div-int/lit8 v13, v11, 0x8

    .local v13, "tx":I
    div-int/lit8 v19, v1, 0x8

    .line 50
    .local v19, "ty":I
    packed-switch v9, :pswitch_data_1

    const/16 v20, 0x0

    goto :goto_5

    :pswitch_2
    div-int/lit8 v20, v19, 0x20

    const/16 v18, 0x2

    mul-int/lit8 v20, v20, 0x2

    div-int/lit8 v21, v13, 0x20

    add-int v20, v20, v21

    goto :goto_5

    :pswitch_3
    div-int/lit8 v20, v19, 0x20

    goto :goto_5

    :pswitch_4
    div-int/lit8 v20, v13, 0x20

    :goto_5
    move/from16 v21, v20

    .line 51
    .local v21, "block":I
    move/from16 v20, v3

    move/from16 v3, v21

    move/from16 v21, v9

    .end local v9    # "size":I
    .local v3, "block":I
    .local v20, "cnt":I
    .local v21, "size":I
    mul-int/lit16 v9, v3, 0x800

    add-int/2addr v9, v5

    and-int/lit8 v22, v19, 0x1f

    const/16 v17, 0x20

    mul-int/lit8 v22, v22, 0x20

    and-int/lit8 v23, v13, 0x1f

    add-int v22, v22, v23

    const/16 v18, 0x2

    mul-int/lit8 v22, v22, 0x2

    add-int v9, v9, v22

    .line 52
    .local v9, "mapOffset":I
    if-ltz v9, :cond_2

    move/from16 v22, v3

    .end local v3    # "block":I
    .local v22, "block":I
    array-length v3, v2

    const/16 v16, 0x1

    add-int/lit8 v3, v3, -0x1

    if-ge v9, v3, :cond_3

    move/from16 v3, v16

    goto :goto_6

    .end local v22    # "block":I
    .restart local v3    # "block":I
    :cond_2
    move/from16 v22, v3

    const/16 v16, 0x1

    .end local v3    # "block":I
    .restart local v22    # "block":I
    :cond_3
    const/4 v3, 0x0

    :goto_6
    if-eqz v3, :cond_f

    .line 53
    invoke-direct {v0, v2, v9}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->u16([BI)I

    move-result v3

    .line 54
    .local v3, "entry":I
    and-int/lit8 v23, v11, 0x7

    .local v23, "px":I
    and-int/lit8 v24, v1, 0x7

    .line 55
    .local v24, "py":I
    move/from16 v25, v1

    .end local v1    # "wy":I
    .local v25, "wy":I
    and-int/lit16 v1, v3, 0x400

    if-eqz v1, :cond_4

    rsub-int/lit8 v23, v23, 0x7

    .line 56
    :cond_4
    and-int/lit16 v1, v3, 0x800

    if-eqz v1, :cond_5

    rsub-int/lit8 v24, v24, 0x7

    .line 57
    :cond_5
    and-int/lit16 v1, v3, 0x3ff

    .line 58
    .local v1, "tile":I
    if-eqz v6, :cond_9

    .line 59
    mul-int/lit8 v26, v1, 0x40

    add-int v26, v4, v26

    mul-int/lit8 v27, v24, 0x8

    add-int v26, v26, v27

    move/from16 v27, v5

    .end local v5    # "screenBase":I
    .local v27, "screenBase":I
    add-int v5, v26, v23

    .line 60
    .local v5, "address":I
    if-ltz v5, :cond_6

    move/from16 v26, v6

    .end local v6    # "eightBit":Z
    .local v26, "eightBit":Z
    array-length v6, v2

    if-ge v5, v6, :cond_7

    move/from16 v6, v16

    goto :goto_7

    .end local v26    # "eightBit":Z
    .restart local v6    # "eightBit":Z
    :cond_6
    move/from16 v26, v6

    .end local v6    # "eightBit":Z
    .restart local v26    # "eightBit":Z
    :cond_7
    const/4 v6, 0x0

    :goto_7
    if-eqz v6, :cond_8

    aget-byte v6, v2, v5

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->u8(B)I

    move-result v5

    .end local v5    # "address":I
    goto :goto_a

    .restart local v5    # "address":I
    :cond_8
    move-object/from16 v2, p3

    goto :goto_b

    .line 62
    .end local v26    # "eightBit":Z
    .end local v27    # "screenBase":I
    .local v5, "screenBase":I
    .restart local v6    # "eightBit":Z
    :cond_9
    move/from16 v27, v5

    move/from16 v26, v6

    .end local v5    # "screenBase":I
    .end local v6    # "eightBit":Z
    .restart local v26    # "eightBit":Z
    .restart local v27    # "screenBase":I
    mul-int/lit8 v5, v1, 0x20

    add-int/2addr v5, v4

    mul-int/lit8 v6, v24, 0x4

    add-int/2addr v5, v6

    div-int/lit8 v6, v23, 0x2

    add-int/2addr v5, v6

    .line 63
    .local v5, "address":I
    if-ltz v5, :cond_a

    array-length v6, v2

    if-ge v5, v6, :cond_a

    move/from16 v6, v16

    goto :goto_8

    :cond_a
    const/4 v6, 0x0

    :goto_8
    if-eqz v6, :cond_e

    .line 64
    aget-byte v6, v2, v5

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->u8(B)I

    move-result v6

    .line 65
    .local v6, "packed":I
    and-int/lit8 v28, v23, 0x1

    if-nez v28, :cond_b

    and-int/lit8 v28, v6, 0xf

    goto :goto_9

    :cond_b
    ushr-int/lit8 v28, v6, 0x4

    .line 66
    .local v28, "nibble":I
    :goto_9
    if-nez v28, :cond_c

    const/4 v5, 0x0

    goto :goto_a

    :cond_c
    ushr-int/lit8 v29, v3, 0xc

    and-int/lit8 v29, v29, 0xf

    mul-int/lit8 v29, v29, 0x10

    add-int v29, v29, v28

    move/from16 v5, v29

    .line 58
    .end local v5    # "address":I
    .end local v6    # "packed":I
    .end local v28    # "nibble":I
    :goto_a
    nop

    .line 68
    .local v5, "colorIndex":I
    if-eqz v5, :cond_d

    mul-int/lit16 v6, v8, 0xf0

    add-int/2addr v6, v7

    move/from16 v28, v1

    .end local v1    # "tile":I
    .local v28, "tile":I
    mul-int/lit8 v1, v5, 0x2

    move-object/from16 v2, p3

    invoke-direct {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->color([BI)I

    move-result v1

    aput v1, p5, v6

    goto :goto_b

    .end local v28    # "tile":I
    .restart local v1    # "tile":I
    :cond_d
    move-object/from16 v2, p3

    move/from16 v28, v1

    .end local v1    # "tile":I
    .restart local v28    # "tile":I
    goto :goto_b

    .line 63
    .end local v28    # "tile":I
    .restart local v1    # "tile":I
    .local v5, "address":I
    :cond_e
    move-object/from16 v2, p3

    move/from16 v28, v1

    .end local v1    # "tile":I
    .restart local v28    # "tile":I
    goto :goto_b

    .line 52
    .end local v3    # "entry":I
    .end local v23    # "px":I
    .end local v24    # "py":I
    .end local v25    # "wy":I
    .end local v26    # "eightBit":Z
    .end local v27    # "screenBase":I
    .end local v28    # "tile":I
    .local v1, "wy":I
    .local v5, "screenBase":I
    .local v6, "eightBit":Z
    :cond_f
    move-object/from16 v2, p3

    move/from16 v25, v1

    move/from16 v27, v5

    move/from16 v26, v6

    .line 46
    .end local v1    # "wy":I
    .end local v5    # "screenBase":I
    .end local v6    # "eightBit":Z
    .end local v9    # "mapOffset":I
    .end local v11    # "wx":I
    .end local v13    # "tx":I
    .end local v19    # "ty":I
    .end local v22    # "block":I
    .restart local v26    # "eightBit":Z
    .restart local v27    # "screenBase":I
    :goto_b
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move/from16 v13, v18

    move/from16 v3, v20

    move/from16 v9, v21

    move/from16 v6, v26

    move/from16 v5, v27

    goto/16 :goto_4

    .end local v20    # "cnt":I
    .end local v21    # "size":I
    .end local v26    # "eightBit":Z
    .end local v27    # "screenBase":I
    .local v3, "cnt":I
    .restart local v5    # "screenBase":I
    .restart local v6    # "eightBit":Z
    .local v9, "size":I
    :cond_10
    move-object/from16 v2, p3

    move/from16 v20, v3

    move/from16 v27, v5

    move/from16 v26, v6

    move/from16 v21, v9

    move/from16 v18, v13

    const/16 v16, 0x1

    const/16 v17, 0x20

    .end local v3    # "cnt":I
    .end local v5    # "screenBase":I
    .end local v6    # "eightBit":Z
    .end local v7    # "sx":I
    .end local v9    # "size":I
    .restart local v20    # "cnt":I
    .restart local v21    # "size":I
    .restart local v26    # "eightBit":Z
    .restart local v27    # "screenBase":I
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    goto/16 :goto_3

    .line 70
    .end local v8    # "sy":I
    .end local v20    # "cnt":I
    .end local v21    # "size":I
    .end local v26    # "eightBit":Z
    .end local v27    # "screenBase":I
    .restart local v3    # "cnt":I
    .restart local v5    # "screenBase":I
    .restart local v6    # "eightBit":Z
    .restart local v9    # "size":I
    :cond_11
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "$this$u16"    # [B
    .param p2, "offset"    # I

    .line 79
    aget-byte v0, p1, p2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->u8(B)I

    move-result v0

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->u8(B)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final u8(B)I
    .locals 1
    .param p1, "$this$u8"    # B

    .line 78
    and-int/lit16 v0, p1, 0xff

    return v0
.end method


# virtual methods
.method public final read()Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmBackground;
    .locals 26

    .line 12
    move-object/from16 v6, p0

    const/4 v0, 0x2

    new-array v0, v0, [Lkotlin/Pair;

    const-wide/32 v1, 0x4000000

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/16 v2, 0x40

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v7, 0x0

    aput-object v2, v0, v7

    const-wide/32 v2, 0x5000000

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/16 v3, 0x200

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v8, 0x1

    aput-object v3, v0, v8

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    .line 13
    .local v9, "requests":Ljava/util/List;
    move v0, v7

    :goto_0
    const-wide/32 v4, 0x6000000

    const/4 v10, 0x4

    if-ge v0, v10, :cond_0

    move v3, v0

    .line 86
    .local v3, "it":I
    const/4 v10, 0x0

    .line 13
    .local v10, "$i$a$-repeat-CastlevaniaCotmLiveBackgroundReader$read$1":I
    move-object v11, v9

    check-cast v11, Ljava/util/Collection;

    mul-int/lit16 v12, v3, 0x4000

    int-to-long v12, v12

    add-long/2addr v12, v4

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/16 v5, 0x4000

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    invoke-interface {v11, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .end local v3    # "it":I
    .end local v10    # "$i$a$-repeat-CastlevaniaCotmLiveBackgroundReader$read$1":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 14
    :cond_0
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v11, 0x104

    invoke-virtual {v0, v9, v11, v12}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v11

    .line 15
    .local v11, "reads":Ljava/util/Map;
    invoke-interface {v11, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    const/4 v12, 0x0

    if-nez v0, :cond_1

    return-object v12

    :cond_1
    move-object v13, v0

    .line 16
    .local v13, "io":[B
    invoke-interface {v11, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, [B

    if-nez v3, :cond_2

    return-object v12

    .line 17
    .local v3, "palette":[B
    :cond_2
    invoke-direct {v6, v13, v7}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->u16([BI)I

    move-result v0

    and-int/lit8 v0, v0, 0x7

    if-eqz v0, :cond_3

    return-object v12

    .line 18
    :cond_3
    const/high16 v0, 0x10000

    new-array v2, v0, [B

    .line 19
    .local v2, "vram":[B
    move v0, v7

    :goto_1
    if-ge v0, v10, :cond_5

    move v1, v0

    .line 86
    .local v1, "index":I
    const/16 v21, 0x0

    .line 19
    .local v21, "$i$a$-repeat-CastlevaniaCotmLiveBackgroundReader$read$2":I
    mul-int/lit16 v14, v1, 0x4000

    int-to-long v14, v14

    add-long/2addr v14, v4

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v11, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [B

    if-nez v14, :cond_4

    return-object v12

    :cond_4
    mul-int/lit16 v15, v1, 0x4000

    const/16 v19, 0xc

    const/16 v20, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move/from16 v16, v15

    move-object v15, v2

    invoke-static/range {v14 .. v20}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .end local v1    # "index":I
    .end local v21    # "$i$a$-repeat-CastlevaniaCotmLiveBackgroundReader$read$2":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 20
    :cond_5
    const v0, 0x9600

    new-array v1, v0, [I

    move v4, v7

    :goto_2
    if-ge v4, v0, :cond_6

    aput v7, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_6
    move-object v14, v1

    .line 21
    .local v14, "pixels":[I
    new-instance v0, Lkotlin/ranges/IntRange;

    const/4 v1, 0x3

    invoke-direct {v0, v7, v1}, Lkotlin/ranges/IntRange;-><init>(II)V

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 87
    .local v1, "$i$f$mapNotNull":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v0

    .local v5, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 95
    .local v15, "$i$f$mapNotNullTo":I
    move-object/from16 v16, v5

    .local v16, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 96
    .local v17, "$i$f$forEach":I
    invoke-interface/range {v16 .. v16}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_3
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_9

    move-object/from16 v19, v18

    check-cast v19, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v19 .. v19}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v19

    .local v19, "element$iv$iv$iv":I
    move/from16 v20, v19

    .local v20, "element$iv$iv":I
    const/16 v21, 0x0

    .line 95
    .local v21, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v22, v20

    .local v22, "index":I
    const/16 v23, 0x0

    .line 22
    .local v23, "$i$a$-mapNotNull-CastlevaniaCotmLiveBackgroundReader$read$enabled$1":I
    invoke-direct {v6, v13, v7}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->u16([BI)I

    move-result v24

    const/16 v25, 0x100

    move/from16 v7, v22

    .end local v22    # "index":I
    .local v7, "index":I
    shl-int v22, v25, v7

    and-int v22, v24, v22

    if-nez v22, :cond_7

    move-object v10, v12

    goto :goto_4

    :cond_7
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;

    mul-int/lit8 v24, v7, 0x2

    add-int/lit8 v12, v24, 0x8

    invoke-direct {v6, v13, v12}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->u16([BI)I

    move-result v12

    invoke-direct {v10, v7, v12}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;-><init>(II)V

    .line 95
    .end local v7    # "index":I
    .end local v23    # "$i$a$-mapNotNull-CastlevaniaCotmLiveBackgroundReader$read$enabled$1":I
    :goto_4
    if-eqz v10, :cond_8

    move-object v7, v10

    .line 97
    .local v7, "it$iv$iv":Ljava/lang/Object;
    const/4 v10, 0x0

    .line 95
    .local v10, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v4, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 96
    .end local v7    # "it$iv$iv":Ljava/lang/Object;
    .end local v10    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v20    # "element$iv$iv":I
    .end local v21    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_8
    const/4 v7, 0x0

    const/4 v10, 0x4

    const/4 v12, 0x0

    .end local v19    # "element$iv$iv$iv":I
    goto :goto_3

    .line 98
    :cond_9
    nop

    .line 99
    .end local v16    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$forEach":I
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$mapNotNullTo":I
    check-cast v4, Ljava/util/List;

    .line 87
    nop

    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$mapNotNull":I
    check-cast v4, Ljava/lang/Iterable;

    .line 23
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$read$$inlined$compareByDescending$1;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$read$$inlined$compareByDescending$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$read$$inlined$thenByDescending$1;

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$read$$inlined$thenByDescending$1;-><init>(Ljava/util/Comparator;)V

    check-cast v1, Ljava/util/Comparator;

    invoke-static {v4, v1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 21
    move-object v7, v0

    .line 24
    .local v7, "enabled":Ljava/util/List;
    move-object v10, v7

    check-cast v10, Ljava/lang/Iterable;

    .local v10, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 100
    .local v12, "$i$f$forEach":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_5
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .local v16, "element$iv":Ljava/lang/Object;
    move-object/from16 v17, v16

    check-cast v17, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;

    .local v17, "it":Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;
    const/16 v18, 0x0

    .line 24
    .local v18, "$i$a$-forEach-CastlevaniaCotmLiveBackgroundReader$read$3":I
    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move-object/from16 v19, v2

    .end local v2    # "vram":[B
    .local v19, "vram":[B
    move-object v2, v13

    move-object/from16 v4, v19

    move-object v5, v14

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->draw(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;[B[B[B[I)V

    .line 100
    .end local v17    # "it":Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;
    .end local v18    # "$i$a$-forEach-CastlevaniaCotmLiveBackgroundReader$read$3":I
    move-object/from16 v2, v19

    .end local v16    # "element$iv":Ljava/lang/Object;
    goto :goto_5

    .line 101
    .end local v19    # "vram":[B
    .restart local v2    # "vram":[B
    :cond_a
    move-object/from16 v19, v2

    .line 28
    .end local v2    # "vram":[B
    .end local v10    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$forEach":I
    .restart local v19    # "vram":[B
    move-object v0, v7

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 102
    .local v1, "$i$f$firstOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;

    .local v5, "it":Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;
    const/4 v10, 0x0

    .line 28
    .local v10, "$i$a$-firstOrNull-CastlevaniaCotmLiveBackgroundReader$read$anchor$1":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;->getIndex()I

    move-result v12

    if-ne v12, v8, :cond_c

    move v5, v8

    goto :goto_6

    :cond_c
    const/4 v5, 0x0

    .line 102
    .end local v5    # "it":Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;
    .end local v10    # "$i$a$-firstOrNull-CastlevaniaCotmLiveBackgroundReader$read$anchor$1":I
    :goto_6
    if-eqz v5, :cond_b

    goto :goto_7

    .line 103
    .end local v4    # "element$iv":Ljava/lang/Object;
    :cond_d
    const/4 v4, 0x0

    .line 28
    .end local v0    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$firstOrNull":I
    :goto_7
    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;

    if-nez v4, :cond_e

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;

    if-nez v4, :cond_e

    const/4 v0, 0x0

    return-object v0

    :cond_e
    move-object v0, v4

    .line 29
    .local v0, "anchor":Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmBackground;

    .line 30
    const/16 v2, 0xa0

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v5, 0xf0

    invoke-static {v14, v5, v2, v4}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    const-string v4, "createBitmap(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;->getIndex()I

    move-result v4

    const/4 v5, 0x4

    mul-int/2addr v4, v5

    add-int/lit8 v4, v4, 0x10

    invoke-direct {v6, v13, v4}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->u16([BI)I

    move-result v4

    and-int/lit16 v4, v4, 0x1ff

    .line 32
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader$Bg;->getIndex()I

    move-result v8

    mul-int/2addr v8, v5

    add-int/lit8 v8, v8, 0x12

    invoke-direct {v6, v13, v8}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmLiveBackgroundReader;->u16([BI)I

    move-result v5

    and-int/lit16 v5, v5, 0x1ff

    .line 29
    invoke-direct {v1, v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmBackground;-><init>(Landroid/graphics/Bitmap;II)V

    return-object v1
.end method
