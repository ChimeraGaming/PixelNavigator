.class public final Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader;
.super Ljava/lang/Object;
.source "MegaManBn1SpriteReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Obj;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMegaManBn1SpriteReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MegaManBn1SpriteReader.kt\ncom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,99:1\n774#2:100\n865#2,2:101\n1611#2,9:103\n1863#2:112\n1864#2:114\n1620#2:115\n1863#2,2:117\n1#3:113\n1#3:116\n*S KotlinDebug\n*F\n+ 1 MegaManBn1SpriteReader.kt\ncom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader\n*L\n29#1:100\n29#1:101,2\n37#1:103,9\n37#1:112\n37#1:114\n37#1:115\n45#1:117,2\n37#1:113\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0005\n\u0002\u0008\u0004\u0018\u0000 \u001d2\u00020\u0001:\u0002\u001c\u001dB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u001a\u0010\u0008\u001a\u0004\u0018\u00010\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0002J@\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\t2\u0006\u0010\u0013\u001a\u00020\r2\u0006\u0010\u0014\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\r2\u0006\u0010\u0016\u001a\u00020\r2\u0006\u0010\u0017\u001a\u00020\rH\u0002J \u0010\u0017\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u0018\u001a\u00020\rH\u0002J\u000c\u0010\u0019\u001a\u00020\r*\u00020\u001aH\u0002J\u0014\u0010\u001b\u001a\u00020\r*\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "read",
        "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1PlayerFrame;",
        "parse",
        "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Obj;",
        "bytes",
        "",
        "offset",
        "",
        "put",
        "",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "part",
        "left",
        "top",
        "x",
        "y",
        "color",
        "index",
        "u8",
        "",
        "u16",
        "Obj",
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
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Companion;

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

.field public static final OAM:J = 0x7000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PALETTES:J = 0x5000200L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PLAYER_SPRITE:J = 0x2006470L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final VRAM:J = 0x6010000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Companion;

    .line 92
    nop

    .line 93
    const/4 v0, 0x3

    new-array v1, v0, [[Lkotlin/Pair;

    const/4 v2, 0x4

    new-array v3, v2, [Lkotlin/Pair;

    const/16 v4, 0x8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v3, v6

    const/16 v5, 0x10

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v8, 0x1

    aput-object v7, v3, v8

    const/16 v7, 0x20

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/4 v10, 0x2

    aput-object v9, v3, v10

    const/16 v9, 0x40

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v9, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    aput-object v11, v3, v0

    aput-object v3, v1, v6

    .line 94
    new-array v3, v2, [Lkotlin/Pair;

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    aput-object v11, v3, v6

    invoke-static {v7, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    aput-object v11, v3, v8

    invoke-static {v7, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    aput-object v11, v3, v10

    invoke-static {v9, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    aput-object v11, v3, v0

    aput-object v3, v1, v8

    .line 93
    nop

    .line 95
    new-array v2, v2, [Lkotlin/Pair;

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-static {v4, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v8

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v10

    invoke-static {v7, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    aput-object v2, v1, v10

    .line 93
    nop

    .line 92
    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader;->DIMENSIONS:[[Lkotlin/Pair;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method public static final synthetic access$getDIMENSIONS$cp()[[Lkotlin/Pair;
    .locals 1

    .line 10
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader;->DIMENSIONS:[[Lkotlin/Pair;

    return-object v0
.end method

.method private final color([BII)I
    .locals 4
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I
    .param p3, "index"    # I

    .line 80
    if-nez p3, :cond_0

    const/4 v0, 0x0

    return v0

    .line 81
    :cond_0
    mul-int/lit8 v0, p3, 0x2

    add-int/2addr v0, p2

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader;->u16([BI)I

    move-result v0

    .line 82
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

.method private final parse([BI)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Obj;
    .locals 21
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 61
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader;->u16([BI)I

    move-result v2

    .local v2, "a0":I
    add-int/lit8 v3, p2, 0x2

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader;->u16([BI)I

    move-result v3

    .local v3, "a1":I
    add-int/lit8 v4, p2, 0x4

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader;->u16([BI)I

    move-result v4

    .line 62
    .local v4, "a2":I
    and-int/lit16 v5, v2, 0x100

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_0

    move v5, v6

    goto :goto_0

    :cond_0
    move v5, v7

    .line 63
    .local v5, "affine":Z
    :goto_0
    const/4 v8, 0x0

    if-nez v5, :cond_1

    and-int/lit16 v9, v2, 0x200

    if-eqz v9, :cond_1

    return-object v8

    .line 64
    :cond_1
    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader;->DIMENSIONS:[[Lkotlin/Pair;

    ushr-int/lit8 v10, v2, 0xe

    and-int/lit8 v10, v10, 0x3

    aget-object v9, v9, v10

    ushr-int/lit8 v10, v3, 0xe

    and-int/lit8 v10, v10, 0x3

    aget-object v9, v9, v10

    .line 65
    .local v9, "dimensions":Lkotlin/Pair;
    and-int/lit16 v15, v3, 0x1ff

    .line 66
    .local v15, "x":I
    and-int/lit16 v14, v2, 0xff

    .line 67
    .local v14, "y":I
    const/16 v10, 0xf0

    if-ge v15, v10, :cond_5

    const/16 v10, 0xa0

    if-lt v14, v10, :cond_2

    move/from16 v19, v14

    move/from16 v20, v15

    goto :goto_3

    .line 68
    :cond_2
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Obj;

    invoke-virtual {v9}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v13

    invoke-virtual {v9}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v16

    and-int/lit16 v12, v4, 0x3ff

    ushr-int/lit8 v17, v4, 0xc

    .line 69
    if-nez v5, :cond_3

    and-int/lit16 v10, v3, 0x1000

    if-eqz v10, :cond_3

    move/from16 v18, v6

    goto :goto_1

    :cond_3
    move/from16 v18, v7

    :goto_1
    if-nez v5, :cond_4

    and-int/lit16 v10, v3, 0x2000

    if-eqz v10, :cond_4

    goto :goto_2

    :cond_4
    move v6, v7

    .line 68
    :goto_2
    move-object v10, v8

    move v11, v15

    move v7, v12

    move v12, v14

    move/from16 v19, v14

    .end local v14    # "y":I
    .local v19, "y":I
    move/from16 v14, v16

    move/from16 v20, v15

    .end local v15    # "x":I
    .local v20, "x":I
    move v15, v7

    move/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, v6

    invoke-direct/range {v10 .. v18}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Obj;-><init>(IIIIIIZZ)V

    return-object v8

    .line 67
    .end local v19    # "y":I
    .end local v20    # "x":I
    .restart local v14    # "y":I
    .restart local v15    # "x":I
    :cond_5
    move/from16 v19, v14

    move/from16 v20, v15

    .end local v14    # "y":I
    .end local v15    # "x":I
    .restart local v19    # "y":I
    .restart local v20    # "x":I
    :goto_3
    return-object v8
.end method

.method private final put(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Obj;IIIII)V
    .locals 3
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;
    .param p2, "part"    # Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Obj;
    .param p3, "left"    # I
    .param p4, "top"    # I
    .param p5, "x"    # I
    .param p6, "y"    # I
    .param p7, "color"    # I

    .line 73
    invoke-static {p7}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 74
    :cond_0
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Obj;->getX()I

    move-result v0

    sub-int/2addr v0, p3

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Obj;->getFlipX()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Obj;->getWidth()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    sub-int/2addr v1, p5

    goto :goto_0

    :cond_1
    move v1, p5

    :goto_0
    add-int/2addr v0, v1

    .line 75
    .local v0, "px":I
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Obj;->getY()I

    move-result v1

    sub-int/2addr v1, p4

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Obj;->getFlipY()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader$Obj;->getHeight()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    sub-int/2addr v2, p6

    goto :goto_1

    :cond_2
    move v2, p6

    :goto_1
    add-int/2addr v1, v2

    .line 76
    .local v1, "py":I
    invoke-virtual {p1, v0, v1, p7}, Landroid/graphics/Bitmap;->setPixel(III)V

    .line 77
    return-void
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "$this$u16"    # [B
    .param p2, "offset"    # I

    .line 85
    aget-byte v0, p1, p2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader;->u8(B)I

    move-result v0

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader;->u8(B)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final u8(B)I
    .locals 1
    .param p1, "$this$u8"    # B

    .line 84
    and-int/lit16 v0, p1, 0xff

    return v0
.end method


# virtual methods
.method public final read()Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1PlayerFrame;
    .locals 1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1SpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->readPlayer(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1PlayerFrame;
    return-object v0
.end method
