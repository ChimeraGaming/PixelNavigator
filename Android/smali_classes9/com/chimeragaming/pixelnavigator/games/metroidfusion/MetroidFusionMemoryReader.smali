.class public final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;
.super Ljava/lang/Object;
.source "MetroidFusionMemoryReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMetroidFusionMemoryReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MetroidFusionMemoryReader.kt\ncom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,96:1\n1611#2,9:97\n1863#2:106\n1864#2:108\n1620#2:109\n1#3:107\n*S KotlinDebug\n*F\n+ 1 MetroidFusionMemoryReader.kt\ncom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader\n*L\n63#1:97,9\n63#1:106\n63#1:108\n63#1:109\n63#1:107\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0010\u0005\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\u0018\u0000 \u00132\u00020\u0001:\u0001\u0013B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\r\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0008J\u0008\u0010\t\u001a\u0004\u0018\u00010\nJ\u000c\u0010\u000b\u001a\u00020\u000c*\u00020\rH\u0002J\u0014\u0010\u000e\u001a\u00020\u000c*\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000cH\u0002J\u0014\u0010\u0011\u001a\u00020\u0012*\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000cH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "headerMatches",
        "",
        "()Ljava/lang/Boolean;",
        "read",
        "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;",
        "u8",
        "",
        "",
        "u16",
        "",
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
.field private static final AREA_NAMES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final BACKGROUNDS_DATA:J = 0x3000084L

.field private static final BACKGROUNDS_DATA_SIZE:I = 0x20

.field private static final BG_PROP_RLE_COMPRESSED:I = 0x10

.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader$Companion;

.field private static final GLOBALS:J = 0x300002cL

.field private static final GLOBALS_SIZE:I = 0x90

.field private static final ROM_HEADER:J = 0x80000a0L

.field private static final ROOM_ENTRY_OFFSET:I = 0x78

.field private static final SAMUS_DATA:J = 0x3001244L

.field private static final SAMUS_DATA_SIZE:I = 0x2c


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader$Companion;

    .line 84
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Main Deck"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Sector 1 (SRX)"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Sector 2 (TRO)"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "Sector 3 (PYR)"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "Sector 4 (AQA)"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "Sector 5 (ARC)"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Sector 6 (NOC)"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Test 1"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Test 2"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "Test 3"

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->AREA_NAMES:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method public static final synthetic access$getAREA_NAMES$cp()Ljava/util/List;
    .locals 1

    .line 27
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->AREA_NAMES:Ljava/util/List;

    return-object v0
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "$this$u16"    # [B
    .param p2, "offset"    # I

    .line 79
    aget-byte v0, p1, p2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u8(B)I

    move-result v0

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u8(B)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final u32([BI)J
    .locals 5
    .param p1, "$this$u32"    # [B
    .param p2, "offset"    # I

    .line 81
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u16([BI)I

    move-result v0

    int-to-long v0, v0

    add-int/lit8 v2, p2, 0x2

    invoke-direct {p0, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u16([BI)I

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

    .line 78
    and-int/lit16 v0, p1, 0xff

    return v0
.end method


# virtual methods
.method public final headerMatches()Ljava/lang/Boolean;
    .locals 6

    .line 29
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x80000a0

    const/16 v3, 0x1e

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 30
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

    .line 31
    .local v3, "title":Ljava/lang/String;
    const/16 v4, 0x10

    invoke-static {v0, v2, v4}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v2

    sget-object v4, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v2, v5

    .line 32
    .local v2, "code":Ljava/lang/String;
    const-string v4, "METROID4USA"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "AMTE"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/16 v4, 0x12

    aget-byte v4, v0, v4

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u8(B)I

    move-result v4

    const/16 v5, 0x96

    if-ne v4, v5, :cond_1

    const/4 v1, 0x1

    :cond_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    nop

    :array_0
    .array-data 2
        0x0s
        0x20s
    .end array-data
.end method

.method public final read()Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;
    .locals 34

    .line 36
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 38
    const/4 v2, 0x3

    new-array v3, v2, [Lkotlin/Pair;

    const-wide/32 v4, 0x300002c

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/16 v5, 0x90

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v3, v6

    .line 39
    const-wide/32 v7, 0x3001244

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/16 v7, 0x2c

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v8, 0x1

    aput-object v7, v3, v8

    .line 38
    nop

    .line 40
    const-wide/32 v9, 0x3000084

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/16 v9, 0x20

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v7, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/4 v10, 0x2

    aput-object v9, v3, v10

    .line 38
    nop

    .line 37
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 42
    nop

    .line 36
    const-wide/16 v11, 0xa0

    invoke-virtual {v1, v3, v11, v12}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v1

    .line 44
    .local v1, "values":Ljava/util/Map;
    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    const/4 v4, 0x0

    if-nez v3, :cond_0

    return-object v4

    .line 45
    .local v3, "globals":[B
    :cond_0
    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-nez v5, :cond_1

    return-object v4

    .line 46
    .local v5, "samus":[B
    :cond_1
    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    if-nez v7, :cond_2

    return-object v4

    .line 47
    .local v7, "backgrounds":[B
    :cond_2
    aget-byte v9, v3, v6

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u8(B)I

    move-result v9

    .line 48
    .local v9, "area":I
    aget-byte v11, v3, v8

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u8(B)I

    move-result v15

    .line 49
    .local v15, "room":I
    const/16 v11, 0x86

    aget-byte v11, v3, v11

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u8(B)I

    move-result v23

    .line 50
    .local v23, "mapX":I
    const/16 v11, 0x87

    aget-byte v11, v3, v11

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u8(B)I

    move-result v24

    .line 53
    .local v24, "mapY":I
    const/16 v11, 0xc

    invoke-direct {v0, v7, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u16([BI)I

    move-result v14

    .line 54
    .local v14, "width":I
    const/16 v11, 0xe

    invoke-direct {v0, v7, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u16([BI)I

    move-result v13

    .line 55
    .local v13, "height":I
    if-ltz v9, :cond_3

    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->AREA_NAMES:Ljava/util/List;

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->size()I

    move-result v11

    if-ge v9, v11, :cond_3

    move v11, v8

    goto :goto_0

    :cond_3
    move v11, v6

    :goto_0
    if-eqz v11, :cond_13

    const/16 v11, 0x64

    if-gt v15, v11, :cond_13

    const/16 v11, 0x81

    if-gt v8, v14, :cond_4

    if-ge v14, v11, :cond_4

    move v12, v8

    goto :goto_1

    :cond_4
    move v12, v6

    :goto_1
    if-eqz v12, :cond_13

    if-gt v8, v13, :cond_5

    if-ge v13, v11, :cond_5

    move v12, v8

    goto :goto_2

    :cond_5
    move v12, v6

    :goto_2
    if-eqz v12, :cond_13

    .line 56
    mul-int v12, v14, v13

    const/16 v4, 0x2000

    if-le v12, v4, :cond_6

    move-object/from16 v32, v1

    move v2, v13

    move v4, v14

    move v6, v15

    const/4 v1, 0x0

    goto/16 :goto_b

    .line 60
    :cond_6
    const/16 v12, 0x16

    invoke-direct {v0, v5, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u16([BI)I

    move-result v12

    int-to-float v12, v12

    const/high16 v17, 0x40800000    # 4.0f

    div-float v25, v12, v17

    .line 61
    .local v25, "x":F
    const/16 v12, 0x18

    invoke-direct {v0, v5, v12}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u16([BI)I

    move-result v12

    int-to-float v12, v12

    div-float v26, v12, v17

    .line 62
    .local v26, "y":F
    const/4 v12, 0x0

    cmpg-float v17, v12, v25

    const/high16 v18, 0x45800000    # 4096.0f

    if-gtz v17, :cond_7

    cmpg-float v17, v25, v18

    if-gtz v17, :cond_7

    move/from16 v17, v8

    goto :goto_3

    :cond_7
    move/from16 v17, v6

    :goto_3
    if-eqz v17, :cond_12

    cmpg-float v12, v12, v26

    if-gtz v12, :cond_8

    cmpg-float v12, v26, v18

    if-gtz v12, :cond_8

    move v12, v8

    goto :goto_4

    :cond_8
    move v12, v6

    :goto_4
    if-nez v12, :cond_9

    move-object/from16 v32, v1

    move v2, v13

    move v4, v14

    move v6, v15

    goto/16 :goto_a

    .line 63
    :cond_9
    new-array v2, v2, [Ljava/lang/Integer;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v2, v6

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v2, v8

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v2, v10

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 97
    .local v10, "$i$f$mapNotNull":I
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    check-cast v12, Ljava/util/Collection;

    .local v12, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v17, v2

    .local v17, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/16 v18, 0x0

    .line 105
    .local v18, "$i$f$mapNotNullTo":I
    move-object/from16 v19, v17

    .local v19, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v20, 0x0

    .line 106
    .local v20, "$i$f$forEach":I
    invoke-interface/range {v19 .. v19}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_5
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_11

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v22

    .local v22, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v27, v22

    .local v27, "element$iv$iv":Ljava/lang/Object;
    const/16 v28, 0x0

    .line 105
    .local v28, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v29, v27

    check-cast v29, Ljava/lang/Number;

    invoke-virtual/range {v29 .. v29}, Ljava/lang/Number;->intValue()I

    move-result v6

    .local v6, "index":I
    const/16 v29, 0x0

    .line 64
    .local v29, "$i$a$-mapNotNull-MetroidFusionMemoryReader$read$layers$1":I
    mul-int/lit8 v30, v6, 0x8

    .line 65
    .local v30, "offset":I
    add-int/lit8 v4, v30, 0x4

    invoke-direct {v0, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u16([BI)I

    move-result v4

    .line 66
    .local v4, "layerWidth":I
    add-int/lit8 v11, v30, 0x6

    invoke-direct {v0, v7, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u16([BI)I

    move-result v11

    .line 67
    .local v11, "layerHeight":I
    add-int/lit8 v32, v6, 0x79

    aget-byte v8, v3, v32

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u8(B)I

    move-result v8

    .line 68
    .local v8, "property":I
    and-int/lit8 v32, v8, 0x10

    if-eqz v32, :cond_f

    move-object/from16 v32, v1

    const/4 v1, 0x1

    .end local v1    # "values":Ljava/util/Map;
    .local v32, "values":Ljava/util/Map;
    if-gt v1, v4, :cond_a

    const/16 v1, 0x81

    if-ge v4, v1, :cond_a

    const/4 v1, 0x1

    goto :goto_6

    :cond_a
    const/4 v1, 0x0

    :goto_6
    if-eqz v1, :cond_e

    const/4 v1, 0x1

    if-gt v1, v11, :cond_b

    const/16 v1, 0x81

    if-ge v11, v1, :cond_c

    const/16 v31, 0x1

    goto :goto_7

    :cond_b
    const/16 v1, 0x81

    :cond_c
    const/16 v31, 0x0

    :goto_7
    if-eqz v31, :cond_e

    .line 69
    mul-int v1, v4, v11

    move-object/from16 v33, v2

    const/16 v2, 0x2000

    .end local v2    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v33, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    if-le v1, v2, :cond_d

    goto :goto_8

    .line 70
    :cond_d
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;

    invoke-direct {v1, v6, v8, v4, v11}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;-><init>(IIII)V

    goto :goto_9

    .line 68
    .end local v33    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v2    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_e
    move-object/from16 v33, v2

    const/16 v2, 0x2000

    .end local v2    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v33    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    goto :goto_8

    .end local v32    # "values":Ljava/util/Map;
    .end local v33    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v1    # "values":Ljava/util/Map;
    .restart local v2    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_f
    move-object/from16 v32, v1

    move-object/from16 v33, v2

    const/16 v2, 0x2000

    .line 70
    .end local v1    # "values":Ljava/util/Map;
    .end local v2    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v32    # "values":Ljava/util/Map;
    .restart local v33    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :goto_8
    const/4 v1, 0x0

    .line 105
    .end local v4    # "layerWidth":I
    .end local v6    # "index":I
    .end local v8    # "property":I
    .end local v11    # "layerHeight":I
    .end local v29    # "$i$a$-mapNotNull-MetroidFusionMemoryReader$read$layers$1":I
    .end local v30    # "offset":I
    :goto_9
    if-eqz v1, :cond_10

    .line 107
    .local v1, "it$iv$iv":Ljava/lang/Object;
    const/4 v4, 0x0

    .line 105
    .local v4, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v12, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 106
    .end local v1    # "it$iv$iv":Ljava/lang/Object;
    .end local v4    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v27    # "element$iv$iv":Ljava/lang/Object;
    .end local v28    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_10
    move v4, v2

    move-object/from16 v1, v32

    move-object/from16 v2, v33

    const/4 v6, 0x0

    const/4 v8, 0x1

    const/16 v11, 0x81

    .end local v22    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_5

    .line 108
    .end local v32    # "values":Ljava/util/Map;
    .end local v33    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v1, "values":Ljava/util/Map;
    .restart local v2    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_11
    move-object/from16 v32, v1

    move-object/from16 v33, v2

    .line 109
    .end local v1    # "values":Ljava/util/Map;
    .end local v2    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v19    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v20    # "$i$f$forEach":I
    .restart local v32    # "values":Ljava/util/Map;
    .restart local v33    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .end local v17    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v18    # "$i$f$mapNotNullTo":I
    move-object/from16 v22, v12

    check-cast v22, Ljava/util/List;

    .line 97
    nop

    .line 63
    .end local v10    # "$i$f$mapNotNull":I
    .end local v33    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .line 72
    .local v22, "layers":Ljava/util/List;
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;

    .line 73
    nop

    .line 74
    const/4 v2, 0x1

    aget-byte v2, v5, v2

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u8(B)I

    move-result v18

    const/16 v2, 0x12

    invoke-direct {v0, v5, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionMemoryReader;->u16([BI)I

    move-result v19

    .line 72
    move-object v11, v1

    move v12, v9

    move v2, v13

    .end local v13    # "height":I
    .local v2, "height":I
    move v13, v15

    move v4, v14

    .end local v14    # "width":I
    .local v4, "width":I
    move/from16 v14, v23

    move v6, v15

    .end local v15    # "room":I
    .local v6, "room":I
    move/from16 v15, v24

    move/from16 v16, v25

    move/from16 v17, v26

    move/from16 v20, v4

    move/from16 v21, v2

    invoke-direct/range {v11 .. v22}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;-><init>(IIIIFFIIIILjava/util/List;)V

    return-object v1

    .line 62
    .end local v2    # "height":I
    .end local v4    # "width":I
    .end local v6    # "room":I
    .end local v22    # "layers":Ljava/util/List;
    .end local v32    # "values":Ljava/util/Map;
    .restart local v1    # "values":Ljava/util/Map;
    .restart local v13    # "height":I
    .restart local v14    # "width":I
    .restart local v15    # "room":I
    :cond_12
    move-object/from16 v32, v1

    move v2, v13

    move v4, v14

    move v6, v15

    .end local v1    # "values":Ljava/util/Map;
    .end local v13    # "height":I
    .end local v14    # "width":I
    .end local v15    # "room":I
    .restart local v2    # "height":I
    .restart local v4    # "width":I
    .restart local v6    # "room":I
    .restart local v32    # "values":Ljava/util/Map;
    :goto_a
    const/4 v1, 0x0

    return-object v1

    .line 55
    .end local v2    # "height":I
    .end local v4    # "width":I
    .end local v6    # "room":I
    .end local v25    # "x":F
    .end local v26    # "y":F
    .end local v32    # "values":Ljava/util/Map;
    .restart local v1    # "values":Ljava/util/Map;
    .restart local v13    # "height":I
    .restart local v14    # "width":I
    .restart local v15    # "room":I
    :cond_13
    move-object/from16 v32, v1

    move-object v1, v4

    move v2, v13

    move v4, v14

    move v6, v15

    .line 57
    .end local v1    # "values":Ljava/util/Map;
    .end local v13    # "height":I
    .end local v14    # "width":I
    .end local v15    # "room":I
    .restart local v2    # "height":I
    .restart local v4    # "width":I
    .restart local v6    # "room":I
    .restart local v32    # "values":Ljava/util/Map;
    :goto_b
    return-object v1
.end method
