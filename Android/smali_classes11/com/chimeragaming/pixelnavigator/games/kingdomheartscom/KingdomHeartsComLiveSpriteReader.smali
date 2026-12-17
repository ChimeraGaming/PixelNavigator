.class public final Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;
.super Ljava/lang/Object;
.source "KingdomHeartsComLiveSpriteReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nKingdomHeartsComLiveSpriteReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 KingdomHeartsComLiveSpriteReader.kt\ncom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,174:1\n1611#2,9:175\n1863#2:184\n1864#2:186\n1620#2:187\n1#3:185\n*S KotlinDebug\n*F\n+ 1 KingdomHeartsComLiveSpriteReader.kt\ncom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader\n*L\n41#1:175,9\n41#1:184\n41#1:186\n41#1:187\n41#1:185\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0005\n\u0002\u0008\u0005\u0018\u0000 \u001e2\u00020\u0001:\u0002\u001d\u001eB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u0006\u0010\t\u001a\u00020\nJ\u001a\u0010\u000b\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0002J*\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\u000c2\u0006\u0010\u0014\u001a\u00020\u000e2\u0006\u0010\u0015\u001a\u00020\u000e2\u0006\u0010\u0016\u001a\u00020\u0017H\u0002J\u0018\u0010\u0018\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0002J\u000c\u0010\u0019\u001a\u00020\u0010*\u00020\u001aH\u0002J\u0014\u0010\u001b\u001a\u00020\u0010*\u00020\u000e2\u0006\u0010\u001c\u001a\u00020\u0010H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "read",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;",
        "state",
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;",
        "parse",
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;",
        "bytes",
        "",
        "index",
        "",
        "decode",
        "Landroid/graphics/Bitmap;",
        "obj",
        "vram",
        "palettes",
        "oneDimensional",
        "",
        "color",
        "u8",
        "",
        "u16",
        "offset",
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
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Companion;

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

.field public static final IO:J = 0x4000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OAM:J = 0x7000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJ_PALETTE:J = 0x5000200L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJ_VRAM:J = 0x6010000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJ_VRAM_SIZE:I = 0x8000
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

.field public static final VRAM_CHUNK:I = 0x3ff0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Companion;

    .line 167
    nop

    .line 168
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

    .line 169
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

    .line 168
    nop

    .line 170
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

    .line 168
    nop

    .line 167
    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->DIMENSIONS:[[Lkotlin/Pair;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method public static final synthetic access$getDIMENSIONS$cp()[[Lkotlin/Pair;
    .locals 1

    .line 19
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->DIMENSIONS:[[Lkotlin/Pair;

    return-object v0
.end method

.method private final color([BI)I
    .locals 5
    .param p1, "bytes"    # [B
    .param p2, "index"    # I

    .line 132
    mul-int/lit8 v0, p2, 0x2

    .line 133
    .local v0, "offset":I
    const/4 v1, 0x0

    if-ltz v0, :cond_0

    array-length v2, p1

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    if-ge v0, v2, :cond_0

    move v1, v3

    :cond_0
    if-nez v1, :cond_1

    const v1, -0xff01

    return v1

    .line 134
    :cond_1
    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->u16([BI)I

    move-result v1

    .line 136
    .local v1, "value":I
    and-int/lit8 v2, v1, 0x1f

    mul-int/lit16 v2, v2, 0xff

    div-int/lit8 v2, v2, 0x1f

    .line 137
    ushr-int/lit8 v3, v1, 0x5

    and-int/lit8 v3, v3, 0x1f

    mul-int/lit16 v3, v3, 0xff

    div-int/lit8 v3, v3, 0x1f

    .line 138
    ushr-int/lit8 v4, v1, 0xa

    and-int/lit8 v4, v4, 0x1f

    mul-int/lit16 v4, v4, 0xff

    div-int/lit8 v4, v4, 0x1f

    .line 135
    invoke-static {v2, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    return v2
.end method

.method private final decode(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;[B[BZ)Landroid/graphics/Bitmap;
    .locals 25
    .param p1, "obj"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;
    .param p2, "vram"    # [B
    .param p3, "palettes"    # [B
    .param p4, "oneDimensional"    # Z

    .line 98
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getWidth()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getHeight()I

    move-result v3

    mul-int/2addr v2, v3

    new-array v2, v2, [I

    .line 99
    .local v2, "pixels":[I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x8

    .line 100
    .local v3, "tileColumns":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getEightBit()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    const/4 v4, 0x2

    goto :goto_0

    :cond_0
    move v4, v5

    .line 101
    .local v4, "tileStep":I
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getEightBit()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getTile()I

    move-result v6

    and-int/lit16 v6, v6, 0x3fe

    goto :goto_1

    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getTile()I

    move-result v6

    .line 102
    .local v6, "baseTile":I
    :goto_1
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getHeight()I

    move-result v7

    const/4 v9, 0x0

    :goto_2
    if-ge v9, v7, :cond_e

    move v10, v9

    .local v10, "outputY":I
    const/4 v11, 0x0

    .line 103
    .local v11, "$i$a$-repeat-KingdomHeartsComLiveSpriteReader$decode$1":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getWidth()I

    move-result v12

    const/4 v13, 0x0

    :goto_3
    if-ge v13, v12, :cond_d

    move v14, v13

    .local v14, "outputX":I
    const/4 v15, 0x0

    .line 104
    .local v15, "$i$a$-repeat-KingdomHeartsComLiveSpriteReader$decode$1$1":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getFlipX()Z

    move-result v16

    if-eqz v16, :cond_2

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getWidth()I

    move-result v16

    add-int/lit8 v16, v16, -0x1

    sub-int v16, v16, v14

    goto :goto_4

    :cond_2
    move/from16 v16, v14

    .line 105
    .local v16, "sourceX":I
    :goto_4
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getFlipY()Z

    move-result v17

    if-eqz v17, :cond_3

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getHeight()I

    move-result v17

    add-int/lit8 v17, v17, -0x1

    sub-int v17, v17, v10

    goto :goto_5

    :cond_3
    move/from16 v17, v10

    .line 106
    .local v17, "sourceY":I
    :goto_5
    div-int/lit8 v18, v16, 0x8

    .line 107
    .local v18, "tileX":I
    div-int/lit8 v19, v17, 0x8

    .line 108
    .local v19, "tileY":I
    if-eqz p4, :cond_4

    .line 109
    mul-int v20, v19, v3

    add-int v20, v20, v18

    mul-int v20, v20, v4

    add-int v20, v6, v20

    goto :goto_6

    .line 111
    :cond_4
    mul-int/lit8 v20, v19, 0x20

    add-int v20, v6, v20

    mul-int v21, v18, v4

    add-int v20, v20, v21

    .line 108
    :goto_6
    nop

    .line 113
    .local v20, "tileNumber":I
    and-int/lit8 v21, v17, 0x7

    mul-int/lit8 v21, v21, 0x8

    and-int/lit8 v22, v16, 0x7

    add-int v21, v21, v22

    .line 114
    .local v21, "inTile":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getEightBit()Z

    move-result v22

    const/16 v23, 0x0

    if-eqz v22, :cond_7

    .line 115
    mul-int/lit8 v22, v20, 0x20

    add-int v5, v22, v21

    .line 116
    .local v5, "address":I
    if-ltz v5, :cond_5

    array-length v8, v1

    if-ge v5, v8, :cond_5

    const/4 v8, 0x1

    goto :goto_7

    :cond_5
    const/4 v8, 0x0

    :goto_7
    if-nez v8, :cond_6

    return-object v23

    .line 117
    :cond_6
    aget-byte v8, v1, v5

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->u8(B)I

    move-result v5

    .end local v5    # "address":I
    goto :goto_a

    .line 119
    :cond_7
    mul-int/lit8 v5, v20, 0x20

    div-int/lit8 v8, v21, 0x2

    add-int/2addr v5, v8

    .line 120
    .restart local v5    # "address":I
    if-ltz v5, :cond_8

    array-length v8, v1

    if-ge v5, v8, :cond_8

    const/4 v8, 0x1

    goto :goto_8

    :cond_8
    const/4 v8, 0x0

    :goto_8
    if-nez v8, :cond_9

    return-object v23

    .line 121
    :cond_9
    aget-byte v8, v1, v5

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->u8(B)I

    move-result v8

    .line 122
    .local v8, "packed":I
    and-int/lit8 v23, v21, 0x1

    if-nez v23, :cond_a

    and-int/lit8 v23, v8, 0xf

    goto :goto_9

    :cond_a
    ushr-int/lit8 v23, v8, 0x4

    .line 123
    .local v23, "nibble":I
    :goto_9
    if-nez v23, :cond_b

    const/4 v5, 0x0

    goto :goto_a

    :cond_b
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getPalette()I

    move-result v24

    mul-int/lit8 v24, v24, 0x10

    add-int v24, v24, v23

    move/from16 v5, v24

    .line 114
    .end local v5    # "address":I
    .end local v8    # "packed":I
    .end local v23    # "nibble":I
    :goto_a
    nop

    .line 125
    .local v5, "colorIndex":I
    if-eqz v5, :cond_c

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getWidth()I

    move-result v8

    mul-int/2addr v8, v10

    add-int/2addr v8, v14

    move-object/from16 v1, p3

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->color([BI)I

    move-result v23

    aput v23, v2, v8

    goto :goto_b

    :cond_c
    move-object/from16 v1, p3

    .line 126
    :goto_b
    nop

    .line 103
    .end local v5    # "colorIndex":I
    .end local v14    # "outputX":I
    .end local v15    # "$i$a$-repeat-KingdomHeartsComLiveSpriteReader$decode$1$1":I
    .end local v16    # "sourceX":I
    .end local v17    # "sourceY":I
    .end local v18    # "tileX":I
    .end local v19    # "tileY":I
    .end local v20    # "tileNumber":I
    .end local v21    # "inTile":I
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v1, p2

    const/4 v5, 0x1

    goto/16 :goto_3

    .line 127
    :cond_d
    move-object/from16 v1, p3

    .line 102
    .end local v10    # "outputY":I
    .end local v11    # "$i$a$-repeat-KingdomHeartsComLiveSpriteReader$decode$1":I
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, p2

    const/4 v5, 0x1

    goto/16 :goto_2

    .line 128
    :cond_e
    move-object/from16 v1, p3

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getWidth()I

    move-result v5

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getHeight()I

    move-result v7

    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v5, v7, v8}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    return-object v5
.end method

.method private final parse([BI)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;
    .locals 24
    .param p1, "bytes"    # [B
    .param p2, "index"    # I

    .line 67
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    mul-int/lit8 v2, p2, 0x8

    .line 68
    .local v2, "offset":I
    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->u16([BI)I

    move-result v3

    .line 69
    .local v3, "a0":I
    add-int/lit8 v4, v2, 0x2

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->u16([BI)I

    move-result v4

    .line 70
    .local v4, "a1":I
    add-int/lit8 v5, v2, 0x4

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->u16([BI)I

    move-result v5

    .line 71
    .local v5, "a2":I
    # Native priority zero contains screen UI, not world actors.
    and-int/lit16 v6, v5, 0xc00

    if-nez v6, :field_priority

    const/4 v6, 0x0

    return-object v6

    :field_priority
    and-int/lit16 v6, v3, 0x100

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v6, :cond_0

    move v6, v7

    goto :goto_0

    :cond_0
    move v6, v8

    .line 72
    .local v6, "affine":Z
    :goto_0
    const/4 v9, 0x0

    if-nez v6, :cond_1

    and-int/lit16 v10, v3, 0x200

    if-eqz v10, :cond_1

    return-object v9

    .line 73
    :cond_1
    ushr-int/lit8 v10, v3, 0xe

    const/4 v11, 0x3

    and-int/lit8 v15, v10, 0x3

    .line 74
    .local v15, "shape":I
    if-ne v15, v11, :cond_2

    return-object v9

    .line 75
    :cond_2
    sget-object v10, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->DIMENSIONS:[[Lkotlin/Pair;

    aget-object v10, v10, v15

    ushr-int/lit8 v12, v4, 0xe

    and-int/2addr v11, v12

    aget-object v20, v10, v11

    .line 76
    .local v20, "dimensions":Lkotlin/Pair;
    and-int/lit16 v10, v4, 0x1ff

    .line 77
    .local v10, "x":I
    and-int/lit16 v11, v3, 0xff

    .line 78
    .local v11, "y":I
    const/16 v12, 0x100

    if-lt v10, v12, :cond_3

    add-int/lit16 v10, v10, -0x200

    :cond_3
    move v14, v10

    .line 79
    .end local v10    # "x":I
    .local v14, "x":I
    const/16 v10, 0xa0

    if-lt v11, v10, :cond_4

    add-int/lit16 v11, v11, -0x100

    :cond_4
    move v13, v11

    .line 80
    .end local v11    # "y":I
    .local v13, "y":I
    const/16 v11, 0xf0

    if-ge v14, v11, :cond_9

    if-ge v13, v10, :cond_9

    invoke-virtual/range {v20 .. v20}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    add-int/2addr v10, v14

    if-lez v10, :cond_9

    invoke-virtual/range {v20 .. v20}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    add-int/2addr v10, v13

    if-gtz v10, :cond_5

    move/from16 v22, v13

    move/from16 v23, v14

    move v8, v15

    goto/16 :goto_4

    .line 83
    :cond_5
    new-instance v21, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;

    .line 84
    nop

    .line 85
    nop

    .line 86
    invoke-virtual/range {v20 .. v20}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v12

    .line 87
    invoke-virtual/range {v20 .. v20}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v16

    .line 88
    and-int/lit16 v11, v5, 0x3ff

    .line 89
    ushr-int/lit8 v9, v5, 0xc

    and-int/lit8 v17, v9, 0xf

    .line 90
    and-int/lit16 v9, v3, 0x2000

    if-eqz v9, :cond_6

    move/from16 v18, v7

    goto :goto_1

    :cond_6
    move/from16 v18, v8

    .line 91
    :goto_1
    nop

    .line 92
    if-nez v6, :cond_7

    and-int/lit16 v9, v4, 0x1000

    if-eqz v9, :cond_7

    move/from16 v19, v7

    goto :goto_2

    :cond_7
    move/from16 v19, v8

    .line 93
    :goto_2
    if-nez v6, :cond_8

    and-int/lit16 v9, v4, 0x2000

    if-eqz v9, :cond_8

    goto :goto_3

    :cond_8
    move v7, v8

    .line 83
    :goto_3
    move-object/from16 v9, v21

    move v10, v14

    move v8, v11

    move v11, v13

    move/from16 v22, v13

    .end local v13    # "y":I
    .local v22, "y":I
    move/from16 v13, v16

    move/from16 v23, v14

    .end local v14    # "x":I
    .local v23, "x":I
    move v14, v8

    move v8, v15

    .end local v15    # "shape":I
    .local v8, "shape":I
    move/from16 v15, v17

    move/from16 v16, v18

    move/from16 v17, v6

    move/from16 v18, v19

    move/from16 v19, v7

    invoke-direct/range {v9 .. v19}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;-><init>(IIIIIIZZZZ)V

    return-object v21

    .line 80
    .end local v8    # "shape":I
    .end local v22    # "y":I
    .end local v23    # "x":I
    .restart local v13    # "y":I
    .restart local v14    # "x":I
    .restart local v15    # "shape":I
    :cond_9
    move/from16 v22, v13

    move/from16 v23, v14

    move v8, v15

    .line 81
    .end local v13    # "y":I
    .end local v14    # "x":I
    .end local v15    # "shape":I
    .restart local v8    # "shape":I
    .restart local v22    # "y":I
    .restart local v23    # "x":I
    :goto_4
    return-object v9
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "$this$u16"    # [B
    .param p2, "offset"    # I

    .line 156
    aget-byte v0, p1, p2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->u8(B)I

    move-result v0

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->u8(B)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final u8(B)I
    .locals 1
    .param p1, "$this$u8"    # B

    .line 155
    and-int/lit16 v0, p1, 0xff

    return v0
.end method


# virtual methods
.method public final read(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;)Ljava/util/List;
    .locals 38
    .param p1, "state"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    const-string v1, "state"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    const/4 v1, 0x6

    new-array v1, v1, [Lkotlin/Pair;

    const-wide/32 v3, 0x4000000

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v1, v6

    .line 23
    const-wide/32 v7, 0x7000000

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/16 v7, 0x400

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v8, 0x1

    aput-object v7, v1, v8

    .line 22
    nop

    .line 24
    const-wide/32 v9, 0x5000200

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/16 v9, 0x200

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v7, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    aput-object v9, v1, v4

    .line 22
    nop

    .line 25
    const-wide/32 v9, 0x6010000

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/16 v9, 0x3ff0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v4, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    const/4 v11, 0x3

    aput-object v10, v1, v11

    .line 22
    nop

    .line 26
    const-wide/32 v12, 0x6013ff0

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-static {v10, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/4 v12, 0x4

    aput-object v9, v1, v12

    .line 22
    nop

    .line 27
    const-wide/32 v12, 0x6017fe0

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/16 v12, 0x20

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v9, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    const/4 v13, 0x5

    aput-object v12, v1, v13

    .line 22
    nop

    .line 21
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 29
    .local v1, "requests":Ljava/util/List;
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v13, 0x104

    invoke-virtual {v12, v1, v13, v14}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v12

    .line 30
    .local v12, "reads":Ljava/util/Map;
    invoke-interface {v12, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    if-nez v3, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    return-object v3

    .line 31
    .local v3, "io":[B
    :cond_0
    invoke-interface {v12, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-nez v5, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    return-object v4

    .line 32
    .local v5, "oam":[B
    :cond_1
    invoke-interface {v12, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    if-nez v7, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    return-object v4

    .line 33
    .local v7, "palettes":[B
    :cond_2
    const v13, 0x8000

    new-array v13, v13, [B

    .line 34
    .local v13, "vram":[B
    invoke-interface {v12, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v14, v4

    check-cast v14, [B

    if-nez v14, :cond_3

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    return-object v4

    :cond_3
    const/16 v19, 0xc

    const/16 v20, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object v15, v13

    invoke-static/range {v14 .. v20}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 35
    invoke-interface {v12, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v14, v4

    check-cast v14, [B

    if-nez v14, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    return-object v4

    :cond_4
    const/16 v19, 0xc

    const/16 v20, 0x0

    const/16 v16, 0x3ff0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object v15, v13

    invoke-static/range {v14 .. v20}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 36
    invoke-interface {v12, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v14, v4

    check-cast v14, [B

    if-nez v14, :cond_5

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    return-object v4

    :cond_5
    const/16 v19, 0xc

    const/16 v20, 0x0

    const/16 v16, 0x7fe0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object v15, v13

    invoke-static/range {v14 .. v20}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 37
    invoke-direct {v0, v3, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->u16([BI)I

    move-result v4

    and-int/lit8 v4, v4, 0x40

    if-eqz v4, :cond_6

    move v4, v8

    goto :goto_0

    :cond_6
    move v4, v6

    .line 38
    .local v4, "oneDimensional":Z
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getPlayerX()F

    move-result v9

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getCameraX()F

    move-result v10

    sub-float/2addr v9, v10

    .line 39
    .local v9, "playerScreenX":F
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getPlayerY()F

    move-result v10

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getPlayerZ()F

    move-result v14

    add-float/2addr v10, v14

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getCameraY()F

    move-result v14

    sub-float/2addr v10, v14

    .line 41
    .local v10, "playerScreenY":F
    const/16 v14, 0x80

    invoke-static {v6, v14}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v14

    check-cast v14, Ljava/lang/Iterable;

    .local v14, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 175
    .local v15, "$i$f$mapNotNull":I
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v6, v16

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v16, v14

    .local v16, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/16 v18, 0x0

    .line 183
    .local v18, "$i$f$mapNotNullTo":I
    move-object/from16 v19, v16

    .local v19, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v20, 0x0

    .line 184
    .local v20, "$i$f$forEach":I
    invoke-interface/range {v19 .. v19}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_1
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_f

    move-object/from16 v22, v21

    check-cast v22, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v22 .. v22}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v22

    .local v22, "element$iv$iv$iv":I
    move/from16 v23, v22

    .local v23, "element$iv$iv":I
    const/16 v24, 0x0

    .line 183
    .local v24, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v34, v23

    .local v34, "index":I
    const/16 v35, 0x0

    .line 42
    .local v35, "$i$a$-mapNotNull-KingdomHeartsComLiveSpriteReader$read$1":I
    move/from16 v8, v34

    .end local v34    # "index":I
    .local v8, "index":I
    invoke-direct {v0, v5, v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->parse([BI)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;

    move-result-object v25

    const/16 v26, 0x0

    if-nez v25, :cond_7

    move-object/from16 v36, v1

    move-object/from16 v37, v3

    goto/16 :goto_5

    :cond_7
    move-object/from16 v34, v25

    .line 45
    .local v34, "obj":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;
    move-object/from16 v36, v1

    :cond_9
    const/high16 v1, 0x41880000    # 17.0f

    sub-float v11, v9, v1

    add-float/2addr v1, v9

    invoke-virtual/range {v34 .. v34}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getX()I

    move-result v2

    int-to-float v2, v2

    move-object/from16 v37, v3

    .end local v3    # "io":[B
    .local v37, "io":[B
    invoke-virtual/range {v34 .. v34}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v25, 0x40000000    # 2.0f

    div-float v3, v3, v25

    add-float/2addr v2, v3

    cmpg-float v3, v11, v2

    if-gtz v3, :cond_a

    cmpg-float v1, v2, v1

    if-gtz v1, :cond_a

    const/4 v1, 0x1

    goto :goto_2

    :cond_a
    const/4 v1, 0x0

    :goto_2
    if-eqz v1, :cond_c

    .line 50
    const/high16 v1, 0x42600000    # 56.0f

    sub-float v1, v10, v1

    float-to-int v1, v1

    const/high16 v2, 0x41000000    # 8.0f

    add-float/2addr v2, v10

    float-to-int v2, v2

    invoke-virtual/range {v34 .. v34}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getY()I

    move-result v3

    if-gt v1, v3, :cond_b

    if-gt v3, v2, :cond_b

    const/4 v1, 0x1

    goto :goto_3

    :cond_b
    const/4 v1, 0x0

    :goto_3
    if-eqz v1, :cond_c

    .line 51
    invoke-virtual/range {v34 .. v34}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getY()I

    move-result v1

    invoke-virtual/range {v34 .. v34}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x42300000    # 44.0f

    sub-float v2, v10, v2

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_c

    const/16 v32, 0x1

    goto :goto_4

    :cond_c
    const/16 v32, 0x0

    .line 49
    :goto_4
    nop

    .line 52
    .local v32, "isPlayer":Z
    move-object/from16 v1, v34

    .end local v34    # "obj":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;
    .local v1, "obj":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;
    invoke-direct {v0, v1, v13, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->decode(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;[B[BZ)Landroid/graphics/Bitmap;

    move-result-object v33

    if-nez v33, :cond_d

    goto :goto_5

    .line 53
    .local v33, "bitmap":Landroid/graphics/Bitmap;
    :cond_d
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    .line 54
    nop

    .line 55
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getCameraX()F

    move-result v3

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getX()I

    move-result v11

    int-to-float v11, v11

    add-float v27, v3, v11

    .line 56
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getCameraY()F

    move-result v3

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getY()I

    move-result v11

    int-to-float v11, v11

    add-float v28, v3, v11

    .line 57
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getWidth()I

    move-result v29

    .line 58
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getHeight()I

    move-result v30

    .line 59
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;->getPalette()I

    move-result v31

    .line 60
    nop

    .line 61
    nop

    .line 53
    move-object/from16 v25, v2

    move/from16 v26, v8

    invoke-direct/range {v25 .. v33}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;-><init>(IFFIIIZLandroid/graphics/Bitmap;)V

    .line 62
    move-object/from16 v26, v2

    .line 183
    .end local v1    # "obj":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader$Obj;
    .end local v8    # "index":I
    .end local v32    # "isPlayer":Z
    .end local v33    # "bitmap":Landroid/graphics/Bitmap;
    .end local v35    # "$i$a$-mapNotNull-KingdomHeartsComLiveSpriteReader$read$1":I
    :goto_5
    if-eqz v26, :cond_e

    move-object/from16 v1, v26

    .line 185
    .local v1, "it$iv$iv":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 183
    .local v2, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v6, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 184
    .end local v1    # "it$iv$iv":Ljava/lang/Object;
    .end local v2    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v23    # "element$iv$iv":I
    .end local v24    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_e
    move-object/from16 v2, p1

    move-object/from16 v1, v36

    move-object/from16 v3, v37

    const/4 v8, 0x1

    const/4 v11, 0x3

    .end local v22    # "element$iv$iv$iv":I
    goto/16 :goto_1

    .line 186
    .end local v36    # "requests":Ljava/util/List;
    .end local v37    # "io":[B
    .local v1, "requests":Ljava/util/List;
    .restart local v3    # "io":[B
    :cond_f
    move-object/from16 v36, v1

    .line 187
    .end local v1    # "requests":Ljava/util/List;
    .end local v19    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v20    # "$i$f$forEach":I
    .restart local v36    # "requests":Ljava/util/List;
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v16    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v18    # "$i$f$mapNotNullTo":I
    move-object v1, v6

    check-cast v1, Ljava/util/List;

    .line 175
    nop

    .line 41
    .end local v14    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$mapNotNull":I
    return-object v1
.end method
