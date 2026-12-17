.class public final Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;
.super Ljava/lang/Object;
.source "MegaManBn1LiveBackgroundReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Bg;,
        Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMegaManBn1LiveBackgroundReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MegaManBn1LiveBackgroundReader.kt\ncom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,118:1\n1#2:119\n1#2:130\n1611#3,9:120\n1863#3:129\n1864#3:131\n1620#3:132\n1863#3,2:133\n*S KotlinDebug\n*F\n+ 1 MegaManBn1LiveBackgroundReader.kt\ncom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader\n*L\n33#1:130\n33#1:120,9\n33#1:129\n33#1:131\n33#1:132\n37#1:133,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0003\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0005\n\u0002\u0008\u0004\u0018\u0000 \u001a2\u00020\u0001:\u0002\u0019\u001aB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J0\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\u0011H\u0002J\u0018\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\u0013H\u0002J\u000c\u0010\u0016\u001a\u00020\u0013*\u00020\u0017H\u0002J\u0014\u0010\u0018\u001a\u00020\u0013*\u00020\r2\u0006\u0010\u0015\u001a\u00020\u0013H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "read",
        "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;",
        "draw",
        "",
        "bg",
        "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Bg;",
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

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Companion;

.field public static final IO:J = 0x4000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PALETTE:J = 0x5000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PLAYER_SPRITE:J = 0x2006470L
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

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method private final color([BI)I
    .locals 4
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 99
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

    .line 100
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->u16([BI)I

    move-result v0

    .line 101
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

.method private final draw(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Bg;[B[B[B[I)V
    .locals 32
    .param p1, "bg"    # Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Bg;
    .param p2, "io"    # [B
    .param p3, "palette"    # [B
    .param p4, "vram"    # [B
    .param p5, "out"    # [I

    .line 54
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Bg;->getControl()I

    move-result v3

    .line 55
    .local v3, "cnt":I
    ushr-int/lit8 v4, v3, 0x2

    and-int/lit8 v4, v4, 0x3

    mul-int/lit16 v4, v4, 0x4000

    .line 56
    .local v4, "charBase":I
    ushr-int/lit8 v5, v3, 0x8

    and-int/lit8 v5, v5, 0x1f

    mul-int/lit16 v5, v5, 0x800

    .line 57
    .local v5, "screenBase":I
    and-int/lit16 v6, v3, 0x80

    if-eqz v6, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    .line 58
    .local v6, "eightBit":Z
    :goto_0
    ushr-int/lit8 v9, v3, 0xe

    and-int/lit8 v9, v9, 0x3

    .line 59
    .local v9, "size":I
    const/16 v10, 0x40

    packed-switch v9, :pswitch_data_0

    :pswitch_0
    const/16 v12, 0x20

    goto :goto_1

    :pswitch_1
    move v12, v10

    .line 60
    .local v12, "widthTiles":I
    :goto_1
    const/4 v13, 0x2

    if-lt v9, v13, :cond_1

    goto :goto_2

    :cond_1
    const/16 v10, 0x20

    .line 61
    .local v10, "heightTiles":I
    :goto_2
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Bg;->getIndex()I

    move-result v14

    mul-int/lit8 v14, v14, 0x4

    add-int/lit8 v14, v14, 0x10

    invoke-direct {v0, v1, v14}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->u16([BI)I

    move-result v14

    and-int/lit16 v14, v14, 0x1ff

    .line 62
    .local v14, "scrollX":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Bg;->getIndex()I

    move-result v15

    mul-int/lit8 v15, v15, 0x4

    add-int/lit8 v15, v15, 0x12

    invoke-direct {v0, v1, v15}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->u16([BI)I

    move-result v15

    and-int/lit16 v15, v15, 0x1ff

    .line 63
    .local v15, "scrollY":I
    const/16 v16, 0x0

    move/from16 v8, v16

    .local v8, "outputY":I
    :goto_3
    const/16 v7, 0xa0

    if-ge v8, v7, :cond_11

    const/4 v7, 0x0

    .local v7, "outputX":I
    :goto_4
    const/16 v13, 0xf0

    if-ge v7, v13, :cond_10

    .line 64
    add-int v13, v14, v7

    mul-int/lit8 v11, v12, 0x8

    invoke-static {v13, v11}, Ljava/lang/Math;->floorMod(II)I

    move-result v11

    .line 65
    .local v11, "worldX":I
    add-int v13, v15, v8

    mul-int/lit8 v1, v10, 0x8

    invoke-static {v13, v1}, Ljava/lang/Math;->floorMod(II)I

    move-result v1

    .line 66
    .local v1, "worldY":I
    div-int/lit8 v13, v11, 0x8

    .line 67
    .local v13, "tileX":I
    div-int/lit8 v19, v1, 0x8

    .line 68
    .local v19, "tileY":I
    div-int/lit8 v20, v13, 0x20

    .line 69
    .local v20, "blockX":I
    div-int/lit8 v21, v19, 0x20

    .line 70
    .local v21, "blockY":I
    packed-switch v9, :pswitch_data_1

    .line 74
    const/16 v22, 0x0

    goto :goto_5

    .line 73
    :pswitch_2
    mul-int/lit8 v22, v21, 0x2

    add-int v22, v22, v20

    goto :goto_5

    .line 72
    :pswitch_3
    move/from16 v22, v21

    goto :goto_5

    .line 71
    :pswitch_4
    move/from16 v22, v20

    .line 70
    :goto_5
    move/from16 v23, v22

    .line 76
    .local v23, "block":I
    move/from16 v22, v3

    move/from16 v3, v23

    move/from16 v23, v9

    .end local v9    # "size":I
    .local v3, "block":I
    .local v22, "cnt":I
    .local v23, "size":I
    mul-int/lit16 v9, v3, 0x800

    add-int/2addr v9, v5

    and-int/lit8 v24, v19, 0x1f

    const/16 v18, 0x20

    mul-int/lit8 v24, v24, 0x20

    and-int/lit8 v25, v13, 0x1f

    add-int v24, v24, v25

    const/16 v17, 0x2

    mul-int/lit8 v24, v24, 0x2

    add-int v9, v9, v24

    .line 77
    .local v9, "mapOffset":I
    if-ltz v9, :cond_2

    move/from16 v24, v3

    .end local v3    # "block":I
    .local v24, "block":I
    array-length v3, v2

    const/16 v16, 0x1

    add-int/lit8 v3, v3, -0x1

    if-ge v9, v3, :cond_3

    move/from16 v3, v16

    goto :goto_6

    .end local v24    # "block":I
    .restart local v3    # "block":I
    :cond_2
    move/from16 v24, v3

    const/16 v16, 0x1

    .end local v3    # "block":I
    .restart local v24    # "block":I
    :cond_3
    const/4 v3, 0x0

    :goto_6
    if-eqz v3, :cond_f

    .line 78
    invoke-direct {v0, v2, v9}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->u16([BI)I

    move-result v3

    .line 79
    .local v3, "entry":I
    and-int/lit8 v25, v11, 0x7

    .line 80
    .local v25, "px":I
    and-int/lit8 v26, v1, 0x7

    .line 81
    .local v26, "py":I
    move/from16 v27, v1

    .end local v1    # "worldY":I
    .local v27, "worldY":I
    and-int/lit16 v1, v3, 0x400

    if-eqz v1, :cond_4

    rsub-int/lit8 v25, v25, 0x7

    .line 82
    :cond_4
    and-int/lit16 v1, v3, 0x800

    if-eqz v1, :cond_5

    rsub-int/lit8 v26, v26, 0x7

    .line 83
    :cond_5
    and-int/lit16 v1, v3, 0x3ff

    .line 84
    .local v1, "tile":I
    if-eqz v6, :cond_9

    .line 85
    mul-int/lit8 v28, v1, 0x40

    add-int v28, v4, v28

    mul-int/lit8 v29, v26, 0x8

    add-int v28, v28, v29

    move/from16 v29, v5

    .end local v5    # "screenBase":I
    .local v29, "screenBase":I
    add-int v5, v28, v25

    .line 86
    .local v5, "address":I
    if-ltz v5, :cond_6

    move/from16 v28, v6

    .end local v6    # "eightBit":Z
    .local v28, "eightBit":Z
    array-length v6, v2

    if-ge v5, v6, :cond_7

    move/from16 v6, v16

    goto :goto_7

    .end local v28    # "eightBit":Z
    .restart local v6    # "eightBit":Z
    :cond_6
    move/from16 v28, v6

    .end local v6    # "eightBit":Z
    .restart local v28    # "eightBit":Z
    :cond_7
    const/4 v6, 0x0

    :goto_7
    if-eqz v6, :cond_8

    aget-byte v6, v2, v5

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->u8(B)I

    move-result v5

    .end local v5    # "address":I
    goto :goto_a

    .restart local v5    # "address":I
    :cond_8
    move-object/from16 v2, p3

    goto :goto_b

    .line 88
    .end local v28    # "eightBit":Z
    .end local v29    # "screenBase":I
    .local v5, "screenBase":I
    .restart local v6    # "eightBit":Z
    :cond_9
    move/from16 v29, v5

    move/from16 v28, v6

    .end local v5    # "screenBase":I
    .end local v6    # "eightBit":Z
    .restart local v28    # "eightBit":Z
    .restart local v29    # "screenBase":I
    mul-int/lit8 v5, v1, 0x20

    add-int/2addr v5, v4

    mul-int/lit8 v6, v26, 0x4

    add-int/2addr v5, v6

    div-int/lit8 v6, v25, 0x2

    add-int/2addr v5, v6

    .line 89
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

    .line 90
    aget-byte v6, v2, v5

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->u8(B)I

    move-result v6

    .line 91
    .local v6, "packed":I
    and-int/lit8 v30, v25, 0x1

    if-nez v30, :cond_b

    and-int/lit8 v30, v6, 0xf

    goto :goto_9

    :cond_b
    ushr-int/lit8 v30, v6, 0x4

    .line 92
    .local v30, "nibble":I
    :goto_9
    if-nez v30, :cond_c

    const/4 v5, 0x0

    goto :goto_a

    :cond_c
    ushr-int/lit8 v31, v3, 0xc

    and-int/lit8 v31, v31, 0xf

    mul-int/lit8 v31, v31, 0x10

    add-int v31, v31, v30

    move/from16 v5, v31

    .line 84
    .end local v5    # "address":I
    .end local v6    # "packed":I
    .end local v30    # "nibble":I
    :goto_a
    nop

    .line 94
    .local v5, "colorIndex":I
    if-eqz v5, :cond_d

    mul-int/lit16 v6, v8, 0xf0

    add-int/2addr v6, v7

    move/from16 v30, v1

    .end local v1    # "tile":I
    .local v30, "tile":I
    mul-int/lit8 v1, v5, 0x2

    move-object/from16 v2, p3

    invoke-direct {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->color([BI)I

    move-result v1

    aput v1, p5, v6

    goto :goto_b

    .end local v30    # "tile":I
    .restart local v1    # "tile":I
    :cond_d
    move-object/from16 v2, p3

    move/from16 v30, v1

    .end local v1    # "tile":I
    .restart local v30    # "tile":I
    goto :goto_b

    .line 89
    .end local v30    # "tile":I
    .restart local v1    # "tile":I
    .local v5, "address":I
    :cond_e
    move-object/from16 v2, p3

    move/from16 v30, v1

    .end local v1    # "tile":I
    .restart local v30    # "tile":I
    goto :goto_b

    .line 77
    .end local v3    # "entry":I
    .end local v25    # "px":I
    .end local v26    # "py":I
    .end local v27    # "worldY":I
    .end local v28    # "eightBit":Z
    .end local v29    # "screenBase":I
    .end local v30    # "tile":I
    .local v1, "worldY":I
    .local v5, "screenBase":I
    .local v6, "eightBit":Z
    :cond_f
    move-object/from16 v2, p3

    move/from16 v27, v1

    move/from16 v29, v5

    move/from16 v28, v6

    .line 63
    .end local v1    # "worldY":I
    .end local v5    # "screenBase":I
    .end local v6    # "eightBit":Z
    .end local v9    # "mapOffset":I
    .end local v11    # "worldX":I
    .end local v13    # "tileX":I
    .end local v19    # "tileY":I
    .end local v20    # "blockX":I
    .end local v21    # "blockY":I
    .end local v24    # "block":I
    .restart local v28    # "eightBit":Z
    .restart local v29    # "screenBase":I
    :goto_b
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move/from16 v13, v17

    move/from16 v3, v22

    move/from16 v9, v23

    move/from16 v6, v28

    move/from16 v5, v29

    goto/16 :goto_4

    .end local v22    # "cnt":I
    .end local v23    # "size":I
    .end local v28    # "eightBit":Z
    .end local v29    # "screenBase":I
    .local v3, "cnt":I
    .restart local v5    # "screenBase":I
    .restart local v6    # "eightBit":Z
    .local v9, "size":I
    :cond_10
    move-object/from16 v2, p3

    move/from16 v22, v3

    move/from16 v29, v5

    move/from16 v28, v6

    move/from16 v23, v9

    const/16 v16, 0x1

    const/16 v17, 0x2

    const/16 v18, 0x20

    .end local v3    # "cnt":I
    .end local v5    # "screenBase":I
    .end local v6    # "eightBit":Z
    .end local v7    # "outputX":I
    .end local v9    # "size":I
    .restart local v22    # "cnt":I
    .restart local v23    # "size":I
    .restart local v28    # "eightBit":Z
    .restart local v29    # "screenBase":I
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move/from16 v13, v17

    goto/16 :goto_3

    .line 96
    .end local v8    # "outputY":I
    .end local v22    # "cnt":I
    .end local v23    # "size":I
    .end local v28    # "eightBit":Z
    .end local v29    # "screenBase":I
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

    .line 106
    aget-byte v0, p1, p2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->u8(B)I

    move-result v0

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->u8(B)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final u8(B)I
    .locals 1
    .param p1, "$this$u8"    # B

    .line 105
    and-int/lit16 v0, p1, 0xff

    return v0
.end method


# virtual methods
.method public final read()Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;
    .locals 26

    .line 18
    move-object/from16 v6, p0

    const/4 v0, 0x3

    new-array v1, v0, [Lkotlin/Pair;

    const-wide/32 v2, 0x4000000

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/16 v3, 0x20

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    const-wide/32 v7, 0x5000000

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/16 v5, 0x200

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/4 v7, 0x1

    aput-object v5, v1, v7

    const-wide/32 v8, 0x2006470

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/16 v8, 0x2c

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v5, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    const/4 v9, 0x2

    aput-object v8, v1, v9

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    .line 19
    .local v8, "requests":Ljava/util/List;
    move v1, v4

    :goto_0
    const-wide/32 v9, 0x6000000

    const/4 v11, 0x4

    if-ge v1, v11, :cond_0

    move v11, v1

    .line 119
    .local v11, "it":I
    const/4 v12, 0x0

    .line 19
    .local v12, "$i$a$-repeat-MegaManBn1LiveBackgroundReader$read$1":I
    move-object v13, v8

    check-cast v13, Ljava/util/Collection;

    mul-int/lit16 v14, v11, 0x4000

    int-to-long v14, v14

    add-long/2addr v14, v9

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/16 v10, 0x4000

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    invoke-interface {v13, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .end local v11    # "it":I
    .end local v12    # "$i$a$-repeat-MegaManBn1LiveBackgroundReader$read$1":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 20
    :cond_0
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v12, 0xdc

    invoke-virtual {v1, v8, v12, v13}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v12

    .line 21
    .local v12, "reads":Ljava/util/Map;
    invoke-interface {v12, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return-object v2

    :cond_1
    move-object v13, v1

    .line 22
    .local v13, "io":[B
    invoke-interface {v12, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, [B

    if-nez v3, :cond_2

    return-object v2

    .line 23
    .local v3, "palette":[B
    :cond_2
    invoke-interface {v12, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-nez v1, :cond_3

    return-object v2

    :cond_3
    move-object v14, v1

    .line 24
    .local v14, "sprite":[B
    const/high16 v1, 0x10000

    new-array v5, v1, [B

    .line 25
    .local v5, "vram":[B
    move v1, v4

    :goto_1
    if-ge v1, v11, :cond_5

    move v15, v1

    .local v15, "index":I
    const/16 v22, 0x0

    .line 26
    .local v22, "$i$a$-repeat-MegaManBn1LiveBackgroundReader$read$2":I
    mul-int/lit16 v11, v15, 0x4000

    move-object/from16 v25, v8

    .end local v8    # "requests":Ljava/util/List;
    .local v25, "requests":Ljava/util/List;
    int-to-long v7, v11

    add-long/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v12, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    if-nez v7, :cond_4

    return-object v2

    :cond_4
    mul-int/lit16 v8, v15, 0x4000

    const/16 v20, 0xc

    const/16 v21, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move v11, v15

    .end local v15    # "index":I
    .local v11, "index":I
    move-object v15, v7

    move-object/from16 v16, v5

    move/from16 v17, v8

    invoke-static/range {v15 .. v21}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 27
    nop

    .line 25
    .end local v11    # "index":I
    .end local v22    # "$i$a$-repeat-MegaManBn1LiveBackgroundReader$read$2":I
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v8, v25

    const/4 v7, 0x1

    const/4 v11, 0x4

    goto :goto_1

    .line 29
    .end local v25    # "requests":Ljava/util/List;
    .restart local v8    # "requests":Ljava/util/List;
    :cond_5
    move-object/from16 v25, v8

    .end local v8    # "requests":Ljava/util/List;
    .restart local v25    # "requests":Ljava/util/List;
    invoke-direct {v6, v13, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->u16([BI)I

    move-result v1

    and-int/lit8 v1, v1, 0x7

    if-eqz v1, :cond_6

    return-object v2

    .line 32
    :cond_6
    const v1, 0x9600

    new-array v7, v1, [I

    move v8, v4

    :goto_2
    if-ge v8, v1, :cond_7

    aput v4, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 33
    .local v7, "pixels":[I
    :cond_7
    new-instance v1, Lkotlin/ranges/IntRange;

    const/4 v8, 0x1

    invoke-direct {v1, v8, v0}, Lkotlin/ranges/IntRange;-><init>(II)V

    move-object v0, v1

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 120
    .local v1, "$i$f$mapNotNull":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v0

    .local v9, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 128
    .local v10, "$i$f$mapNotNullTo":I
    move-object v11, v9

    .local v11, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 129
    .local v15, "$i$f$forEach":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_3
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_a

    move-object/from16 v17, v16

    check-cast v17, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v17 .. v17}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v17

    .local v17, "element$iv$iv$iv":I
    move/from16 v18, v17

    .local v18, "element$iv$iv":I
    const/16 v19, 0x0

    .line 128
    .local v19, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v20, v18

    .local v20, "bg":I
    const/16 v21, 0x0

    .line 34
    .local v21, "$i$a$-mapNotNull-MegaManBn1LiveBackgroundReader$read$backgrounds$1":I
    move/from16 v2, v20

    .end local v20    # "bg":I
    .local v2, "bg":I
    mul-int/lit8 v20, v2, 0x2

    add-int/lit8 v4, v20, 0x8

    invoke-direct {v6, v13, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->u16([BI)I

    move-result v4

    .line 35
    .local v4, "control":I
    move-object/from16 v20, v0

    const/4 v0, 0x0

    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v20, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    invoke-direct {v6, v13, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->u16([BI)I

    move-result v23

    const/16 v24, 0x100

    shl-int v24, v24, v2

    and-int v23, v23, v24

    if-nez v23, :cond_8

    const/4 v0, 0x0

    goto :goto_4

    :cond_8
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Bg;

    invoke-direct {v0, v2, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Bg;-><init>(II)V

    .line 128
    .end local v2    # "bg":I
    .end local v4    # "control":I
    .end local v21    # "$i$a$-mapNotNull-MegaManBn1LiveBackgroundReader$read$backgrounds$1":I
    :goto_4
    if-eqz v0, :cond_9

    .line 130
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 128
    .local v2, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v8, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 129
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v2    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v18    # "element$iv$iv":I
    .end local v19    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_9
    move-object/from16 v0, v20

    const/4 v2, 0x0

    const/4 v4, 0x0

    .end local v17    # "element$iv$iv$iv":I
    goto :goto_3

    .line 131
    .end local v20    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_a
    move-object/from16 v20, v0

    .line 132
    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v11    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$forEach":I
    .restart local v20    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapNotNullTo":I
    move-object v0, v8

    check-cast v0, Ljava/util/List;

    .line 120
    nop

    .end local v1    # "$i$f$mapNotNull":I
    .end local v20    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    check-cast v0, Ljava/lang/Iterable;

    .line 36
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$read$$inlined$compareByDescending$1;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$read$$inlined$compareByDescending$1;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$read$$inlined$thenByDescending$1;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$read$$inlined$thenByDescending$1;-><init>(Ljava/util/Comparator;)V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 33
    move-object v8, v0

    .line 37
    .local v8, "backgrounds":Ljava/util/List;
    move-object v9, v8

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 133
    .local v10, "$i$f$forEach":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_5
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .local v15, "element$iv":Ljava/lang/Object;
    move-object/from16 v16, v15

    check-cast v16, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Bg;

    .local v16, "bg":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Bg;
    const/16 v17, 0x0

    .line 37
    .local v17, "$i$a$-forEach-MegaManBn1LiveBackgroundReader$read$3":I
    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move-object v2, v13

    move-object v4, v5

    move-object/from16 v18, v5

    .end local v5    # "vram":[B
    .local v18, "vram":[B
    move-object v5, v7

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->draw(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Bg;[B[B[B[I)V

    .line 133
    .end local v16    # "bg":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader$Bg;
    .end local v17    # "$i$a$-forEach-MegaManBn1LiveBackgroundReader$read$3":I
    move-object/from16 v5, v18

    .end local v15    # "element$iv":Ljava/lang/Object;
    goto :goto_5

    .line 134
    .end local v18    # "vram":[B
    .restart local v5    # "vram":[B
    :cond_b
    move-object/from16 v18, v5

    .line 38
    .end local v5    # "vram":[B
    .end local v9    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$forEach":I
    .restart local v18    # "vram":[B
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;

    .line 39
    const/16 v1, 0xa0

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v4, 0xf0

    invoke-static {v7, v4, v1, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    const-string v2, "createBitmap(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    const/16 v2, 0xc

    invoke-direct {v6, v14, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->u16([BI)I

    move-result v2

    int-to-short v2, v2

    .line 41
    const/16 v4, 0xf

    aget-byte v4, v14, v4

    invoke-direct {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->u8(B)I

    move-result v22

    .line 42
    const/16 v4, 0x14

    invoke-direct {v6, v13, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->u16([BI)I

    move-result v4

    and-int/lit16 v4, v4, 0x1ff

    .line 43
    const/16 v5, 0x16

    invoke-direct {v6, v13, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackgroundReader;->u16([BI)I

    move-result v5

    and-int/lit16 v5, v5, 0x1ff

    .line 38
    move-object/from16 v19, v0

    move-object/from16 v20, v1

    move/from16 v21, v2

    move/from16 v23, v4

    move/from16 v24, v5

    invoke-direct/range {v19 .. v24}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;-><init>(Landroid/graphics/Bitmap;IIII)V

    return-object v0
.end method
