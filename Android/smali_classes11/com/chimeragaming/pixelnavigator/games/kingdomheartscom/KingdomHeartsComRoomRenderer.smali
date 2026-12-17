.class public final Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;
.super Ljava/lang/Object;
.source "KingdomHeartsComRoomRenderer.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nKingdomHeartsComRoomRenderer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 KingdomHeartsComRoomRenderer.kt\ncom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,218:1\n13504#2,3:219\n1863#3,2:222\n*S KotlinDebug\n*F\n+ 1 KingdomHeartsComRoomRenderer.kt\ncom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer\n*L\n51#1:219,3\n178#1:222,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000P\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\t\n\u0002\u0008\u0008\n\u0002\u0010\u0005\n\u0002\u0008\u0005\u0018\u0000 *2\u00020\u0001:\u0001*B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\tJH\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u0013\u001a\u00020\u00112\u0006\u0010\u0014\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\u000bH\u0002JH\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0018\u001a\u00020\u000f2\u0006\u0010\u0019\u001a\u00020\u000f2\u0006\u0010\u001a\u001a\u00020\u000f2\u0006\u0010\u0013\u001a\u00020\u00112\u0006\u0010\u0014\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\u000bH\u0002J\u001a\u0010\u001b\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u000fH\u0002J\u0018\u0010\u001f\u001a\u00020\u000b2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u000fH\u0002J\u0010\u0010 \u001a\u00020\u000f2\u0006\u0010!\u001a\u00020\u000fH\u0002J\u0014\u0010\"\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010#\u001a\u00020\u000fH\u0002J\u0014\u0010$\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010#\u001a\u00020\u000fH\u0002J\u000c\u0010%\u001a\u00020\u000f*\u00020&H\u0002J\u0014\u0010\'\u001a\u00020\u000f*\u00020\u00112\u0006\u0010(\u001a\u00020\u000fH\u0002J\u0014\u0010)\u001a\u00020\u001d*\u00020\u00112\u0006\u0010(\u001a\u00020\u000fH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006+"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "render",
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;",
        "key",
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;",
        "drawLayer",
        "",
        "output",
        "",
        "outputWidth",
        "",
        "cells",
        "",
        "pointerOffset",
        "tiles",
        "palette",
        "transparentZero",
        "drawTile",
        "",
        "outputX",
        "outputY",
        "entry",
        "readRange",
        "address",
        "",
        "size",
        "validRomRange",
        "color",
        "value",
        "floorTo",
        "unit",
        "ceilTo",
        "u8",
        "",
        "u16",
        "offset",
        "u32",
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
.field public static final CELL_PIXEL_HEIGHT:I = 0x10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CELL_PIXEL_WIDTH:I = 0x20
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CELL_TILES_HIGH:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CELL_TILES_WIDE:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CHUNK_BYTES:J = 0x48L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CHUNK_SOURCE_STRIDE:I = 0x20
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer$Companion;

.field public static final MAP_CELL_SIZE:I = 0x20
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_LAYER_RANGE:J = 0x40000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final READ_CHUNK_SIZE:I = 0x3ff0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROM_END:J = 0xa000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROM_START:J = 0x8000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROOM_DEFINITION_SIZE:I = 0x3c
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TILE_SIZE:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->Companion:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method private final ceilTo(II)I
    .locals 1
    .param p1, "$this$ceilTo"    # I
    .param p2, "unit"    # I

    .line 196
    add-int v0, p1, p2

    add-int/lit8 v0, v0, -0x1

    div-int/2addr v0, p2

    mul-int/2addr v0, p2

    return v0
.end method

.method private final color(I)I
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

.method private final drawLayer([IILcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;[BI[B[IZ)Z
    .locals 42
    .param p1, "output"    # [I
    .param p2, "outputWidth"    # I
    .param p3, "key"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;
    .param p4, "cells"    # [B
    .param p5, "pointerOffset"    # I
    .param p6, "tiles"    # [B
    .param p7, "palette"    # [I
    .param p8, "transparentZero"    # Z

    .line 95
    move-object/from16 v9, p0

    move-object/from16 v10, p4

    move/from16 v11, p5

    invoke-static {}, Lkotlin/collections/SetsKt;->createSetBuilder()Ljava/util/Set;

    move-result-object v0

    move-object v1, v0

    .local v1, "$this$drawLayer_u24lambda_u243":Ljava/util/Set;
    const/4 v2, 0x0

    .line 96
    .local v2, "$i$a$-buildSet-KingdomHeartsComRoomRenderer$drawLayer$pointers$1":I
    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getWidthCells()I

    move-result v3

    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getHeightCells()I

    move-result v4

    mul-int/2addr v3, v4

    const/4 v12, 0x0

    move v4, v12

    :goto_0
    const-wide/16 v13, 0x0

    if-ge v4, v3, :cond_1

    move v5, v4

    .local v5, "index":I
    const/4 v6, 0x0

    .line 97
    .local v6, "$i$a$-repeat-KingdomHeartsComRoomRenderer$drawLayer$pointers$1$1":I
    mul-int/lit8 v7, v5, 0x20

    add-int/2addr v7, v11

    invoke-direct {v9, v10, v7}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->u32([BI)J

    move-result-wide v7

    .line 98
    .local v7, "pointer":J
    cmp-long v13, v7, v13

    if-eqz v13, :cond_0

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-interface {v1, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 99
    :cond_0
    nop

    .line 96
    .end local v5    # "index":I
    .end local v6    # "$i$a$-repeat-KingdomHeartsComRoomRenderer$drawLayer$pointers$1$1":I
    .end local v7    # "pointer":J
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 100
    :cond_1
    nop

    .line 95
    .end local v1    # "$this$drawLayer_u24lambda_u243":Ljava/util/Set;
    .end local v2    # "$i$a$-buildSet-KingdomHeartsComRoomRenderer$drawLayer$pointers$1":I
    invoke-static {v0}, Lkotlin/collections/SetsKt;->build(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v15

    .line 101
    .local v15, "pointers":Ljava/util/Set;
    invoke-interface {v15}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    const/16 v16, 0x1

    if-eqz v0, :cond_3

    const/16 v0, 0x14

    if-eq v11, v0, :cond_2

    move/from16 v12, v16

    :cond_2
    return v12

    .line 102
    :cond_3
    move-object v0, v15

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->minOrThrow(Ljava/lang/Iterable;)Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    .line 103
    .local v7, "rangeStart":J
    move-object v0, v15

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->maxOrThrow(Ljava/lang/Iterable;)Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x48

    add-long v17, v0, v2

    .line 104
    .local v17, "rangeEnd":J
    sub-long v5, v17, v7

    .line 105
    .local v5, "rangeSize":J
    long-to-int v0, v5

    invoke-direct {v9, v7, v8, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->validRomRange(JI)Z

    move-result v0

    if-eqz v0, :cond_d

    const-wide/32 v0, 0x40000

    cmp-long v0, v5, v0

    if-lez v0, :cond_4

    move-wide/from16 v38, v5

    move-wide/from16 v40, v7

    goto/16 :goto_8

    .line 106
    :cond_4
    long-to-int v0, v5

    invoke-direct {v9, v7, v8, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->readRange(JI)[B

    move-result-object v0

    if-nez v0, :cond_5

    return v12

    :cond_5
    move-object v4, v0

    .line 108
    .local v4, "chunks":[B
    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getHeightCells()I

    move-result v3

    move v2, v12

    :goto_1
    if-ge v2, v3, :cond_c

    move/from16 v19, v2

    .local v19, "cellY":I
    const/16 v20, 0x0

    .line 109
    .local v20, "$i$a$-repeat-KingdomHeartsComRoomRenderer$drawLayer$1":I
    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getWidthCells()I

    move-result v1

    move v0, v12

    :goto_2
    if-ge v0, v1, :cond_b

    move/from16 v21, v0

    .local v21, "cellX":I
    const/16 v22, 0x0

    .line 110
    .local v22, "$i$a$-repeat-KingdomHeartsComRoomRenderer$drawLayer$1$1":I
    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getWidthCells()I

    move-result v23

    mul-int v23, v23, v19

    add-int v23, v23, v21

    mul-int/lit8 v23, v23, 0x20

    .line 111
    .local v23, "cellOffset":I
    add-int v12, v23, v11

    invoke-direct {v9, v10, v12}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->u32([BI)J

    move-result-wide v24

    .line 112
    .local v24, "pointer":J
    cmp-long v12, v24, v13

    if-eqz v12, :cond_a

    .line 113
    const/4 v12, 0x0

    :goto_3
    const/4 v13, 0x2

    if-ge v12, v13, :cond_9

    move v14, v12

    .local v14, "localY":I
    const/16 v26, 0x0

    .line 114
    .local v26, "$i$a$-repeat-KingdomHeartsComRoomRenderer$drawLayer$1$1$1":I
    const/4 v13, 0x0

    :goto_4
    move/from16 v28, v0

    const/4 v0, 0x4

    if-ge v13, v0, :cond_8

    move/from16 v29, v13

    .local v29, "localX":I
    const/16 v30, 0x0

    .line 115
    .local v30, "$i$a$-repeat-KingdomHeartsComRoomRenderer$drawLayer$1$1$1$1":I
    move/from16 v31, v1

    sub-long v0, v24, v7

    long-to-int v0, v0

    .line 116
    mul-int/lit8 v1, v14, 0x20

    add-int v1, v1, v29

    const/16 v27, 0x2

    mul-int/lit8 v1, v1, 0x2

    .line 115
    add-int/2addr v1, v0

    .line 117
    .local v1, "entryOffset":I
    if-ltz v1, :cond_6

    array-length v0, v4

    add-int/lit8 v0, v0, -0x1

    if-ge v1, v0, :cond_6

    move/from16 v0, v16

    goto :goto_5

    :cond_6
    const/4 v0, 0x0

    :goto_5
    if-eqz v0, :cond_7

    .line 118
    invoke-direct {v9, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->u16([BI)I

    move-result v32

    .line 119
    .local v32, "entry":I
    nop

    .line 120
    nop

    .line 121
    nop

    .line 122
    mul-int/lit8 v0, v21, 0x4

    add-int v0, v0, v29

    mul-int/lit8 v33, v0, 0x8

    .line 123
    mul-int/lit8 v0, v19, 0x2

    add-int/2addr v0, v14

    mul-int/lit8 v34, v0, 0x8

    .line 124
    nop

    .line 125
    nop

    .line 126
    nop

    .line 127
    nop

    .line 119
    move-object/from16 v0, p0

    move/from16 v35, v1

    .end local v1    # "entryOffset":I
    .local v35, "entryOffset":I
    move-object/from16 v1, p1

    move/from16 v36, v2

    move/from16 v2, p2

    move/from16 v37, v3

    move/from16 v3, v33

    move-object/from16 v33, v4

    .end local v4    # "chunks":[B
    .local v33, "chunks":[B
    move/from16 v4, v34

    move-wide/from16 v38, v5

    .end local v5    # "rangeSize":J
    .local v38, "rangeSize":J
    move/from16 v5, v32

    move-object/from16 v6, p6

    move-wide/from16 v40, v7

    .end local v7    # "rangeStart":J
    .local v40, "rangeStart":J
    move-object/from16 v7, p7

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->drawTile([IIIII[B[IZ)V

    .line 129
    goto :goto_6

    .line 117
    .end local v32    # "entry":I
    .end local v33    # "chunks":[B
    .end local v35    # "entryOffset":I
    .end local v38    # "rangeSize":J
    .end local v40    # "rangeStart":J
    .restart local v1    # "entryOffset":I
    .restart local v4    # "chunks":[B
    .restart local v5    # "rangeSize":J
    .restart local v7    # "rangeStart":J
    :cond_7
    move/from16 v35, v1

    move/from16 v36, v2

    move/from16 v37, v3

    move-object/from16 v33, v4

    move-wide/from16 v38, v5

    move-wide/from16 v40, v7

    .line 114
    .end local v1    # "entryOffset":I
    .end local v4    # "chunks":[B
    .end local v5    # "rangeSize":J
    .end local v7    # "rangeStart":J
    .end local v29    # "localX":I
    .end local v30    # "$i$a$-repeat-KingdomHeartsComRoomRenderer$drawLayer$1$1$1$1":I
    .restart local v33    # "chunks":[B
    .restart local v38    # "rangeSize":J
    .restart local v40    # "rangeStart":J
    :goto_6
    add-int/lit8 v13, v13, 0x1

    move/from16 v0, v28

    move/from16 v1, v31

    move-object/from16 v4, v33

    move/from16 v2, v36

    move/from16 v3, v37

    move-wide/from16 v5, v38

    move-wide/from16 v7, v40

    goto :goto_4

    .line 130
    .end local v33    # "chunks":[B
    .end local v38    # "rangeSize":J
    .end local v40    # "rangeStart":J
    .restart local v4    # "chunks":[B
    .restart local v5    # "rangeSize":J
    .restart local v7    # "rangeStart":J
    :cond_8
    move/from16 v31, v1

    move/from16 v36, v2

    move/from16 v37, v3

    move-object/from16 v33, v4

    move-wide/from16 v38, v5

    move-wide/from16 v40, v7

    .line 113
    .end local v4    # "chunks":[B
    .end local v5    # "rangeSize":J
    .end local v7    # "rangeStart":J
    .end local v14    # "localY":I
    .end local v26    # "$i$a$-repeat-KingdomHeartsComRoomRenderer$drawLayer$1$1$1":I
    .restart local v33    # "chunks":[B
    .restart local v38    # "rangeSize":J
    .restart local v40    # "rangeStart":J
    add-int/lit8 v12, v12, 0x1

    move/from16 v0, v28

    const-wide/16 v13, 0x0

    goto/16 :goto_3

    .line 131
    .end local v33    # "chunks":[B
    .end local v38    # "rangeSize":J
    .end local v40    # "rangeStart":J
    .restart local v4    # "chunks":[B
    .restart local v5    # "rangeSize":J
    .restart local v7    # "rangeStart":J
    :cond_9
    move/from16 v28, v0

    move/from16 v31, v1

    move/from16 v36, v2

    move/from16 v37, v3

    move-object/from16 v33, v4

    move-wide/from16 v38, v5

    move-wide/from16 v40, v7

    .end local v4    # "chunks":[B
    .end local v5    # "rangeSize":J
    .end local v7    # "rangeStart":J
    .restart local v33    # "chunks":[B
    .restart local v38    # "rangeSize":J
    .restart local v40    # "rangeStart":J
    goto :goto_7

    .line 112
    .end local v33    # "chunks":[B
    .end local v38    # "rangeSize":J
    .end local v40    # "rangeStart":J
    .restart local v4    # "chunks":[B
    .restart local v5    # "rangeSize":J
    .restart local v7    # "rangeStart":J
    :cond_a
    move/from16 v28, v0

    move/from16 v31, v1

    move/from16 v36, v2

    move/from16 v37, v3

    move-object/from16 v33, v4

    move-wide/from16 v38, v5

    move-wide/from16 v40, v7

    .line 109
    .end local v4    # "chunks":[B
    .end local v5    # "rangeSize":J
    .end local v7    # "rangeStart":J
    .end local v21    # "cellX":I
    .end local v22    # "$i$a$-repeat-KingdomHeartsComRoomRenderer$drawLayer$1$1":I
    .end local v23    # "cellOffset":I
    .end local v24    # "pointer":J
    .restart local v33    # "chunks":[B
    .restart local v38    # "rangeSize":J
    .restart local v40    # "rangeStart":J
    :goto_7
    add-int/lit8 v0, v28, 0x1

    move/from16 v1, v31

    move-object/from16 v4, v33

    move/from16 v2, v36

    move/from16 v3, v37

    move-wide/from16 v5, v38

    move-wide/from16 v7, v40

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    goto/16 :goto_2

    .line 132
    .end local v33    # "chunks":[B
    .end local v38    # "rangeSize":J
    .end local v40    # "rangeStart":J
    .restart local v4    # "chunks":[B
    .restart local v5    # "rangeSize":J
    .restart local v7    # "rangeStart":J
    :cond_b
    move/from16 v36, v2

    move/from16 v37, v3

    move-object/from16 v33, v4

    move-wide/from16 v38, v5

    move-wide/from16 v40, v7

    .line 108
    .end local v4    # "chunks":[B
    .end local v5    # "rangeSize":J
    .end local v7    # "rangeStart":J
    .end local v19    # "cellY":I
    .end local v20    # "$i$a$-repeat-KingdomHeartsComRoomRenderer$drawLayer$1":I
    .restart local v33    # "chunks":[B
    .restart local v38    # "rangeSize":J
    .restart local v40    # "rangeStart":J
    add-int/lit8 v2, v36, 0x1

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    goto/16 :goto_1

    .line 133
    .end local v33    # "chunks":[B
    .end local v38    # "rangeSize":J
    .end local v40    # "rangeStart":J
    .restart local v4    # "chunks":[B
    .restart local v5    # "rangeSize":J
    .restart local v7    # "rangeStart":J
    :cond_c
    return v16

    .line 105
    .end local v4    # "chunks":[B
    :cond_d
    move-wide/from16 v38, v5

    move-wide/from16 v40, v7

    .end local v5    # "rangeSize":J
    .end local v7    # "rangeStart":J
    .restart local v38    # "rangeSize":J
    .restart local v40    # "rangeStart":J
    :goto_8
    const/4 v0, 0x0

    return v0
.end method

.method private final drawTile([IIIII[B[IZ)V
    .locals 20
    .param p1, "output"    # [I
    .param p2, "outputWidth"    # I
    .param p3, "outputX"    # I
    .param p4, "outputY"    # I
    .param p5, "entry"    # I
    .param p6, "tiles"    # [B
    .param p7, "palette"    # [I
    .param p8, "transparentZero"    # Z

    .line 146
    move/from16 v0, p5

    move-object/from16 v1, p6

    and-int/lit16 v2, v0, 0x3ff

    mul-int/lit8 v2, v2, 0x20

    .line 147
    .local v2, "tileOffset":I
    add-int/lit8 v3, v2, 0x20

    array-length v4, v1

    if-le v3, v4, :cond_0

    return-void

    .line 148
    :cond_0
    and-int/lit16 v3, v0, 0x400

    const/4 v5, 0x1

    if-eqz v3, :cond_1

    move v3, v5

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 149
    .local v3, "flipX":Z
    :goto_0
    and-int/lit16 v6, v0, 0x800

    if-eqz v6, :cond_2

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    .line 150
    .local v5, "flipY":Z
    :goto_1
    ushr-int/lit8 v6, v0, 0xc

    mul-int/lit8 v6, v6, 0x10

    .line 151
    .local v6, "paletteBase":I
    const/4 v7, 0x0

    :goto_2
    const/16 v8, 0x8

    if-ge v7, v8, :cond_a

    move v9, v7

    .local v9, "sourceY":I
    const/4 v10, 0x0

    .line 152
    .local v10, "$i$a$-repeat-KingdomHeartsComRoomRenderer$drawTile$1":I
    const/4 v11, 0x0

    :goto_3
    if-ge v11, v8, :cond_9

    move v12, v11

    .local v12, "sourceX":I
    const/4 v13, 0x0

    .line 153
    .local v13, "$i$a$-repeat-KingdomHeartsComRoomRenderer$drawTile$1$1":I
    mul-int/lit8 v14, v9, 0x4

    add-int/2addr v14, v2

    div-int/lit8 v15, v12, 0x2

    add-int/2addr v14, v15

    aget-byte v14, v1, v14

    move-object/from16 v15, p0

    invoke-direct {v15, v14}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->u8(B)I

    move-result v14

    .line 154
    .local v14, "packed":I
    and-int/lit8 v16, v12, 0x1

    if-nez v16, :cond_3

    and-int/lit8 v16, v14, 0xf

    goto :goto_4

    :cond_3
    ushr-int/lit8 v16, v14, 0x4

    .line 155
    .local v16, "index":I
    :goto_4
    if-eqz p8, :cond_5

    if-eqz v16, :cond_4

    goto :goto_5

    :cond_4
    move-object/from16 v8, p7

    goto :goto_9

    .line 156
    :cond_5
    :goto_5
    add-int v4, v6, v16

    move-object/from16 v8, p7

    invoke-static {v8, v4}, Lkotlin/collections/ArraysKt;->getOrNull([II)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_6

    :cond_6
    const v4, -0xff01

    .line 157
    .local v4, "color":I
    :goto_6
    if-eqz v3, :cond_7

    rsub-int/lit8 v17, v12, 0x7

    goto :goto_7

    :cond_7
    move/from16 v17, v12

    :goto_7
    add-int v17, p3, v17

    .line 158
    .local v17, "x":I
    if-eqz v5, :cond_8

    rsub-int/lit8 v18, v9, 0x7

    goto :goto_8

    :cond_8
    move/from16 v18, v9

    :goto_8
    add-int v18, p4, v18

    .line 159
    .local v18, "y":I
    mul-int v19, v18, p2

    add-int v19, v19, v17

    aput v4, p1, v19

    .line 161
    .end local v4    # "color":I
    .end local v17    # "x":I
    .end local v18    # "y":I
    :goto_9
    nop

    .line 152
    .end local v12    # "sourceX":I
    .end local v13    # "$i$a$-repeat-KingdomHeartsComRoomRenderer$drawTile$1$1":I
    .end local v14    # "packed":I
    .end local v16    # "index":I
    add-int/lit8 v11, v11, 0x1

    const/16 v8, 0x8

    goto :goto_3

    .line 162
    :cond_9
    move-object/from16 v15, p0

    move-object/from16 v8, p7

    .line 151
    .end local v9    # "sourceY":I
    .end local v10    # "$i$a$-repeat-KingdomHeartsComRoomRenderer$drawTile$1":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 163
    :cond_a
    move-object/from16 v15, p0

    move-object/from16 v8, p7

    return-void
.end method

.method private final floorTo(II)I
    .locals 1
    .param p1, "$this$floorTo"    # I
    .param p2, "unit"    # I

    .line 195
    div-int v0, p1, p2

    mul-int/2addr v0, p2

    return v0
.end method

.method private final readRange(JI)[B
    .locals 21
    .param p1, "address"    # J
    .param p3, "size"    # I

    .line 166
    move/from16 v0, p3

    if-gtz v0, :cond_0

    const/4 v1, 0x0

    new-array v1, v1, [B

    return-object v1

    .line 167
    :cond_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v1

    move-object v2, v1

    .local v2, "$this$readRange_u24lambda_u2410":Ljava/util/List;
    const/4 v3, 0x0

    .line 168
    .local v3, "$i$a$-buildList-KingdomHeartsComRoomRenderer$readRange$requests$1":I
    const/4 v4, 0x0

    .line 169
    .local v4, "offset":I
    :goto_0
    if-ge v4, v0, :cond_1

    .line 170
    const/16 v5, 0x3ff0

    sub-int v6, v0, v4

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 171
    .local v5, "length":I
    int-to-long v6, v4

    add-long v6, p1, v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 172
    add-int/2addr v4, v5

    .end local v5    # "length":I
    goto :goto_0

    .line 174
    :cond_1
    nop

    .line 167
    .end local v2    # "$this$readRange_u24lambda_u2410":Ljava/util/List;
    .end local v3    # "$i$a$-buildList-KingdomHeartsComRoomRenderer$readRange$requests$1":I
    .end local v4    # "offset":I
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 175
    .local v1, "requests":Ljava/util/List;
    move-object/from16 v2, p0

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v4, 0x1f4

    invoke-virtual {v3, v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v3

    .line 176
    .local v3, "reads":Ljava/util/Map;
    new-array v11, v0, [B

    .line 177
    .local v11, "output":[B
    const/4 v4, 0x0

    .line 178
    .restart local v4    # "offset":I
    move-object v12, v1

    check-cast v12, Ljava/lang/Iterable;

    .local v12, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 222
    .local v13, "$i$f$forEach":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    move v15, v4

    .end local v4    # "offset":I
    .local v15, "offset":I
    :goto_1
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .local v16, "element$iv":Ljava/lang/Object;
    move-object/from16 v4, v16

    check-cast v4, Lkotlin/Pair;

    const/16 v17, 0x0

    .line 178
    .local v17, "$i$a$-forEach-KingdomHeartsComRoomRenderer$readRange$1":I
    invoke-virtual {v4}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v18

    .local v18, "chunkAddress":J
    invoke-virtual {v4}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v20

    .line 179
    .local v20, "length":I
    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    if-nez v4, :cond_2

    const/4 v4, 0x0

    return-object v4

    .line 180
    .local v4, "chunk":[B
    :cond_2
    const/16 v9, 0xc

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v5, v11

    move v6, v15

    invoke-static/range {v4 .. v10}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 181
    add-int v15, v15, v20

    .line 182
    .end local v4    # "chunk":[B
    nop

    .line 222
    .end local v17    # "$i$a$-forEach-KingdomHeartsComRoomRenderer$readRange$1":I
    .end local v18    # "chunkAddress":J
    .end local v20    # "length":I
    nop

    .end local v16    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 223
    :cond_3
    nop

    .line 183
    .end local v12    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$forEach":I
    return-object v11
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "$this$u16"    # [B
    .param p2, "offset"    # I

    .line 198
    aget-byte v0, p1, p2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->u8(B)I

    move-result v0

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->u8(B)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final u32([BI)J
    .locals 5
    .param p1, "$this$u32"    # [B
    .param p2, "offset"    # I

    .line 200
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->u16([BI)I

    move-result v0

    int-to-long v0, v0

    add-int/lit8 v2, p2, 0x2

    invoke-direct {p0, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->u16([BI)I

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

    .line 197
    and-int/lit16 v0, p1, 0xff

    return v0
.end method

.method private final validRomRange(JI)Z
    .locals 4
    .param p1, "address"    # J
    .param p3, "size"    # I

    .line 187
    if-ltz p3, :cond_0

    const-wide/32 v0, 0x8000000

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    int-to-long v0, p3

    add-long/2addr v0, p1

    const-wide/32 v2, 0xa000000

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public final render(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    .locals 40
    .param p1, "key"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    const-string v0, "key"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    nop
    invoke-static {v14}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->isKey(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;)Z
    move-result v0
    if-eqz v0, :not_wood_room
    iget-object v0, v15, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->render(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    move-result-object v0
    return-object v0
    :not_wood_room
    invoke-static {v14}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->isKey(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;)Z
    move-result v0
    if-eqz v0, :procedural_room
    iget-object v0, v15, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->render(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    move-result-object v0
    return-object v0
    :procedural_room


    .line 18
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getMapCellsAddress()J

    move-result-wide v0

    .line 19
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getWidthCells()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getHeightCells()I

    move-result v3

    mul-int/2addr v2, v3

    const/16 v13, 0x20

    mul-int/2addr v2, v13

    .line 17
    invoke-direct {v15, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->readRange(JI)[B

    move-result-object v4

    const/16 v25, 0x0

    if-nez v4, :cond_0

    .line 20
    return-object v25

    .line 21
    .local v4, "cellBytes":[B
    :cond_0
    iget-object v0, v15, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getRoomDefinitionAddress()J

    move-result-wide v1

    const/16 v3, 0x3c

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_1

    return-object v25

    :cond_1
    move-object v12, v0

    .line 22
    .local v12, "roomDefinition":[B
    const/4 v11, 0x0

    invoke-direct {v15, v12, v11}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->u32([BI)J

    move-result-wide v9

    .line 23
    .local v9, "palettePointer":J
    const/4 v0, 0x4

    invoke-direct {v15, v12, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->u16([BI)I

    move-result v8

    .line 24
    .local v8, "paletteSize":I
    const/16 v0, 0x8

    invoke-direct {v15, v12, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->u32([BI)J

    move-result-wide v2

    .line 25
    .local v2, "tilesPointer":J
    const/16 v0, 0xc

    invoke-direct {v15, v12, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->u16([BI)I

    move-result v7

    .line 26
    .local v7, "tilesSize":I
    const/16 v5, 0x10

    invoke-direct {v15, v12, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->u32([BI)J

    move-result-wide v0

    .line 27
    .local v0, "tiles2Pointer":J
    const/16 v6, 0x14

    invoke-direct {v15, v12, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->u16([BI)I

    move-result v6

    .line 28
    .local v6, "tiles2Size":I
    invoke-direct {v15, v9, v10, v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->validRomRange(JI)Z

    move-result v16

    if-eqz v16, :cond_17

    .line 29
    invoke-direct {v15, v2, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->validRomRange(JI)Z

    move-result v16

    if-eqz v16, :cond_16

    .line 30
    invoke-direct {v15, v0, v1, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->validRomRange(JI)Z

    move-result v16

    if-nez v16, :cond_2

    move-wide/from16 v28, v0

    move-wide/from16 v31, v2

    move-object/from16 v21, v4

    move/from16 v36, v6

    move/from16 v26, v7

    move/from16 v34, v8

    move-wide/from16 v38, v9

    move-object/from16 v35, v12

    move-object v3, v14

    goto/16 :goto_7

    .line 33
    :cond_2
    invoke-direct {v15, v9, v10, v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->readRange(JI)[B

    move-result-object v16

    if-nez v16, :cond_3

    return-object v25

    :cond_3
    move-object/from16 v26, v16

    .line 34
    .local v26, "paletteBytes":[B
    invoke-direct {v15, v2, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->readRange(JI)[B

    move-result-object v16

    if-nez v16, :cond_4

    return-object v25

    :cond_4
    move-object/from16 v17, v12

    move v12, v6

    .end local v6    # "tiles2Size":I
    .local v12, "tiles2Size":I
    .local v17, "roomDefinition":[B
    move-object/from16 v6, v16

    .line 35
    .local v6, "tiles":[B
    invoke-direct {v15, v0, v1, v12}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->readRange(JI)[B

    move-result-object v22

    if-nez v22, :cond_5

    return-object v25

    .line 36
    .local v22, "tiles2":[B
    :cond_5
    move/from16 v16, v12

    move-object/from16 v12, v26

    .end local v26    # "paletteBytes":[B
    .local v12, "paletteBytes":[B
    .local v16, "tiles2Size":I
    array-length v11, v12

    div-int/lit8 v11, v11, 0x2

    new-array v5, v11, [I

    const/4 v13, 0x0

    :goto_0
    if-ge v13, v11, :cond_6

    move-wide/from16 v23, v0

    .end local v0    # "tiles2Pointer":J
    .local v23, "tiles2Pointer":J
    mul-int/lit8 v0, v13, 0x2

    invoke-direct {v15, v12, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->u16([BI)I

    move-result v0

    invoke-direct {v15, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->color(I)I

    move-result v0

    aput v0, v5, v13

    add-int/lit8 v13, v13, 0x1

    move-wide/from16 v0, v23

    goto :goto_0

    .end local v23    # "tiles2Pointer":J
    .restart local v0    # "tiles2Pointer":J
    :cond_6
    move-wide/from16 v23, v0

    .end local v0    # "tiles2Pointer":J
    .restart local v23    # "tiles2Pointer":J
    move-object v13, v5

    .line 37
    .local v13, "palette":[I
    array-length v0, v13

    if-nez v0, :cond_7

    const/4 v0, 0x1

    goto :goto_1

    :cond_7
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_8

    return-object v25

    .line 39
    :cond_8
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getWidthCells()I

    move-result v0

    const/16 v20, 0x20

    mul-int/lit8 v11, v0, 0x20

    .line 40
    .local v11, "width":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getHeightCells()I

    move-result v0

    const/16 v5, 0x10

    mul-int/lit8 v1, v0, 0x10

    .line 41
    .local v1, "height":I
    mul-int v0, v11, v1

    new-array v5, v0, [I

    move/from16 v21, v1

    const/4 v1, 0x0

    .end local v1    # "height":I
    .local v21, "height":I
    :goto_2
    if-ge v1, v0, :cond_9

    const/16 v18, 0x0

    aget v26, v13, v18

    aput v26, v5, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_9
    const/16 v18, 0x0

    .line 42
    .local v5, "pixels":[I
    const/16 v26, 0x14

    const/16 v27, 0x0

    move-wide/from16 v28, v23

    .end local v23    # "tiles2Pointer":J
    .local v28, "tiles2Pointer":J
    move-object/from16 v0, p0

    move/from16 v30, v21

    .end local v21    # "height":I
    .local v30, "height":I
    move-object v1, v5

    move-wide/from16 v31, v2

    .end local v2    # "tilesPointer":J
    .local v31, "tilesPointer":J
    move v2, v11

    move-object/from16 v3, p1

    move-object/from16 v33, v5

    .end local v5    # "pixels":[I
    .local v33, "pixels":[I
    move/from16 v5, v26

    move/from16 v26, v7

    .end local v7    # "tilesSize":I
    .local v26, "tilesSize":I
    move-object v7, v13

    move/from16 v34, v8

    .end local v8    # "paletteSize":I
    .local v34, "paletteSize":I
    move/from16 v8, v27

    invoke-direct/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->drawLayer([IILcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;[BI[B[IZ)Z

    move-result v0

    if-nez v0, :cond_a

    return-object v25

    .line 43
    :cond_a
    const/16 v0, 0x18

    const/4 v1, 0x1

    move-object/from16 v7, p0

    move-object/from16 v8, v33

    move-wide v2, v9

    .end local v9    # "palettePointer":J
    .local v2, "palettePointer":J
    move v9, v11

    move-object/from16 v10, p1

    move/from16 v27, v11

    move/from16 v5, v18

    .end local v11    # "width":I
    .local v27, "width":I
    move-object v11, v4

    move-object/from16 v37, v12

    move/from16 v36, v16

    move-object/from16 v35, v17

    .end local v12    # "paletteBytes":[B
    .end local v16    # "tiles2Size":I
    .end local v17    # "roomDefinition":[B
    .local v35, "roomDefinition":[B
    .local v36, "tiles2Size":I
    .local v37, "paletteBytes":[B
    move v12, v0

    move-object v0, v13

    move/from16 v5, v20

    .end local v13    # "palette":[I
    .local v0, "palette":[I
    move-object v13, v6

    move-object v14, v0

    move-wide/from16 v38, v2

    move-object v2, v15

    .end local v2    # "palettePointer":J
    .local v38, "palettePointer":J
    move v15, v1

    invoke-direct/range {v7 .. v15}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->drawLayer([IILcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;[BI[B[IZ)Z

    move-result v1

    if-nez v1, :cond_b

    return-object v25

    .line 44
    :cond_b
    const/16 v21, 0x1c

    const/16 v24, 0x1

    move-object/from16 v16, p0

    move-object/from16 v17, v33

    move/from16 v18, v27

    move-object/from16 v19, p1

    move-object/from16 v20, v4

    move-object/from16 v23, v0

    invoke-direct/range {v16 .. v24}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->drawLayer([IILcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;[BI[B[IZ)Z

    move-result v1

    if-nez v1, :cond_c

    return-object v25

    .line 46
    :cond_c
    invoke-static/range {v33 .. v33}, Lkotlin/collections/ArraysKt;->first([I)I

    move-result v1

    .line 47
    .local v1, "background":I
    const/4 v3, 0x0

    .local v3, "minX":I
    move/from16 v3, v27

    .line 48
    const/4 v7, 0x0

    .local v7, "minY":I
    move/from16 v7, v30

    .line 49
    const/4 v8, 0x0

    .local v8, "maxX":I
    const/4 v8, -0x1

    .line 50
    const/4 v9, 0x0

    .local v9, "maxY":I
    const/4 v9, -0x1

    .line 51
    move-object/from16 v10, v33

    .local v10, "$this$forEachIndexed$iv":[I
    const/4 v11, 0x0

    .line 219
    .local v11, "$i$f$forEachIndexed":I
    const/4 v12, 0x0

    .line 220
    .local v12, "index$iv":I
    array-length v13, v10

    move v14, v12

    const/4 v12, 0x0

    .end local v12    # "index$iv":I
    .local v14, "index$iv":I
    :goto_3
    if-ge v12, v13, :cond_12

    aget v15, v10, v12

    .local v15, "item$iv":I
    add-int/lit8 v16, v14, 0x1

    .local v14, "index":I
    .local v16, "index$iv":I
    move/from16 v17, v15

    .local v17, "pixel":I
    const/16 v18, 0x0

    .line 52
    .local v18, "$i$a$-forEachIndexed-KingdomHeartsComRoomRenderer$render$1":I
    move/from16 v5, v17

    .end local v17    # "pixel":I
    .local v5, "pixel":I
    if-eq v5, v1, :cond_10

    .line 53
    move-object/from16 v17, v0

    move/from16 v19, v1

    move/from16 v0, v27

    .end local v1    # "background":I
    .end local v27    # "width":I
    .local v0, "width":I
    .local v17, "palette":[I
    .local v19, "background":I
    rem-int v1, v14, v0

    .line 54
    .local v1, "x":I
    move-object/from16 v21, v4

    .end local v4    # "cellBytes":[B
    .local v21, "cellBytes":[B
    div-int v4, v14, v0

    .line 55
    .local v4, "y":I
    if-ge v1, v3, :cond_d

    move v3, v1

    .line 56
    :cond_d
    if-le v1, v8, :cond_e

    move v8, v1

    .line 57
    :cond_e
    if-ge v4, v7, :cond_f

    move v7, v4

    .line 58
    :cond_f
    if-le v4, v9, :cond_11

    move v9, v4

    goto :goto_4

    .line 52
    .end local v17    # "palette":[I
    .end local v19    # "background":I
    .end local v21    # "cellBytes":[B
    .local v0, "palette":[I
    .local v1, "background":I
    .local v4, "cellBytes":[B
    .restart local v27    # "width":I
    :cond_10
    move-object/from16 v17, v0

    move/from16 v19, v1

    move-object/from16 v21, v4

    move/from16 v0, v27

    .line 60
    .end local v1    # "background":I
    .end local v4    # "cellBytes":[B
    .end local v27    # "width":I
    .local v0, "width":I
    .restart local v17    # "palette":[I
    .restart local v19    # "background":I
    .restart local v21    # "cellBytes":[B
    :cond_11
    :goto_4
    nop

    .line 220
    .end local v5    # "pixel":I
    .end local v14    # "index":I
    .end local v18    # "$i$a$-forEachIndexed-KingdomHeartsComRoomRenderer$render$1":I
    nop

    .end local v15    # "item$iv":I
    add-int/lit8 v12, v12, 0x1

    move/from16 v27, v0

    move/from16 v14, v16

    move-object/from16 v0, v17

    move/from16 v1, v19

    move-object/from16 v4, v21

    const/16 v5, 0x20

    goto :goto_3

    .line 221
    .end local v16    # "index$iv":I
    .end local v17    # "palette":[I
    .end local v19    # "background":I
    .end local v21    # "cellBytes":[B
    .local v0, "palette":[I
    .restart local v1    # "background":I
    .restart local v4    # "cellBytes":[B
    .local v14, "index$iv":I
    .restart local v27    # "width":I
    :cond_12
    move-object/from16 v17, v0

    move/from16 v19, v1

    move-object/from16 v21, v4

    move/from16 v0, v27

    .line 61
    .end local v1    # "background":I
    .end local v4    # "cellBytes":[B
    .end local v10    # "$this$forEachIndexed$iv":[I
    .end local v11    # "$i$f$forEachIndexed":I
    .end local v14    # "index$iv":I
    .end local v27    # "width":I
    .local v0, "width":I
    .restart local v17    # "palette":[I
    .restart local v19    # "background":I
    .restart local v21    # "cellBytes":[B
    if-lt v8, v3, :cond_15

    if-ge v9, v7, :cond_13

    move/from16 v27, v0

    move/from16 v23, v3

    move/from16 v11, v30

    move-object/from16 v1, v33

    move-object/from16 v3, p1

    goto/16 :goto_6

    .line 62
    :cond_13
    const/16 v1, 0x20

    invoke-direct {v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->floorTo(II)I

    move-result v4

    .line 63
    .local v4, "cropLeft":I
    const/16 v5, 0x10

    invoke-direct {v2, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->floorTo(II)I

    move-result v10

    .line 64
    .local v10, "cropTop":I
    add-int/lit8 v11, v8, 0x1

    invoke-direct {v2, v11, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->ceilTo(II)I

    move-result v1

    invoke-static {v1, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v1

    .line 65
    .local v1, "cropRight":I
    add-int/lit8 v11, v9, 0x1

    invoke-direct {v2, v11, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->ceilTo(II)I

    move-result v5

    move/from16 v11, v30

    .end local v30    # "height":I
    .local v11, "height":I
    invoke-static {v5, v11}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v5

    .line 66
    .local v5, "cropBottom":I
    sub-int v12, v1, v4

    .line 67
    .local v12, "croppedWidth":I
    sub-int v13, v5, v10

    .line 68
    .local v13, "croppedHeight":I
    mul-int v14, v12, v13

    new-array v14, v14, [I

    .line 69
    .local v14, "cropped":[I
    const/4 v15, 0x0

    :goto_5
    if-ge v15, v13, :cond_14

    move/from16 v16, v15

    .local v16, "y":I
    const/16 v18, 0x0

    .line 70
    .local v18, "$i$a$-repeat-KingdomHeartsComRoomRenderer$render$2":I
    nop

    .line 71
    nop

    .line 72
    mul-int v2, v16, v12

    .line 73
    add-int v20, v10, v16

    mul-int v20, v20, v0

    move/from16 v23, v3

    .end local v3    # "minX":I
    .local v23, "minX":I
    add-int v3, v20, v4

    .line 74
    add-int v20, v10, v16

    mul-int v20, v20, v0

    move/from16 v27, v0

    .end local v0    # "width":I
    .restart local v27    # "width":I
    add-int v0, v20, v1

    .line 70
    move/from16 v20, v1

    move-object/from16 v1, v33

    .end local v33    # "pixels":[I
    .local v1, "pixels":[I
    .local v20, "cropRight":I
    invoke-static {v1, v14, v2, v3, v0}, Lkotlin/collections/ArraysKt;->copyInto([I[IIII)[I

    .line 76
    nop

    .line 69
    .end local v16    # "y":I
    .end local v18    # "$i$a$-repeat-KingdomHeartsComRoomRenderer$render$2":I
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v2, p0

    move/from16 v1, v20

    move/from16 v3, v23

    move/from16 v0, v27

    goto :goto_5

    .line 77
    .end local v20    # "cropRight":I
    .end local v23    # "minX":I
    .end local v27    # "width":I
    .restart local v0    # "width":I
    .local v1, "cropRight":I
    .restart local v3    # "minX":I
    .restart local v33    # "pixels":[I
    :cond_14
    move/from16 v27, v0

    move/from16 v23, v3

    .end local v0    # "width":I
    .end local v3    # "minX":I
    .restart local v23    # "minX":I
    .restart local v27    # "width":I
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;

    .line 78
    nop

    .line 79
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v14, v12, v13, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    const-string v3, "createBitmap(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    nop

    .line 81
    nop

    .line 77
    move-object/from16 v3, p1

    invoke-direct {v0, v3, v2, v4, v10}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;-><init>(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;Landroid/graphics/Bitmap;II)V

    return-object v0

    .line 61
    .end local v1    # "cropRight":I
    .end local v4    # "cropLeft":I
    .end local v5    # "cropBottom":I
    .end local v10    # "cropTop":I
    .end local v11    # "height":I
    .end local v12    # "croppedWidth":I
    .end local v13    # "croppedHeight":I
    .end local v14    # "cropped":[I
    .end local v23    # "minX":I
    .end local v27    # "width":I
    .restart local v0    # "width":I
    .restart local v3    # "minX":I
    .restart local v30    # "height":I
    :cond_15
    move/from16 v27, v0

    move/from16 v23, v3

    move/from16 v11, v30

    move-object/from16 v1, v33

    move-object/from16 v3, p1

    .end local v0    # "width":I
    .end local v3    # "minX":I
    .end local v30    # "height":I
    .end local v33    # "pixels":[I
    .local v1, "pixels":[I
    .restart local v11    # "height":I
    .restart local v23    # "minX":I
    .restart local v27    # "width":I
    :goto_6
    return-object v25

    .line 29
    .end local v1    # "pixels":[I
    .end local v11    # "height":I
    .end local v17    # "palette":[I
    .end local v19    # "background":I
    .end local v21    # "cellBytes":[B
    .end local v22    # "tiles2":[B
    .end local v23    # "minX":I
    .end local v26    # "tilesSize":I
    .end local v27    # "width":I
    .end local v28    # "tiles2Pointer":J
    .end local v31    # "tilesPointer":J
    .end local v34    # "paletteSize":I
    .end local v35    # "roomDefinition":[B
    .end local v36    # "tiles2Size":I
    .end local v37    # "paletteBytes":[B
    .end local v38    # "palettePointer":J
    .local v0, "tiles2Pointer":J
    .local v2, "tilesPointer":J
    .local v4, "cellBytes":[B
    .local v6, "tiles2Size":I
    .local v7, "tilesSize":I
    .local v8, "paletteSize":I
    .local v9, "palettePointer":J
    .local v12, "roomDefinition":[B
    :cond_16
    move-wide/from16 v28, v0

    move-wide/from16 v31, v2

    move-object/from16 v21, v4

    move/from16 v36, v6

    move/from16 v26, v7

    move/from16 v34, v8

    move-wide/from16 v38, v9

    move-object/from16 v35, v12

    move-object v3, v14

    .end local v0    # "tiles2Pointer":J
    .end local v2    # "tilesPointer":J
    .end local v4    # "cellBytes":[B
    .end local v6    # "tiles2Size":I
    .end local v7    # "tilesSize":I
    .end local v8    # "paletteSize":I
    .end local v9    # "palettePointer":J
    .end local v12    # "roomDefinition":[B
    .restart local v21    # "cellBytes":[B
    .restart local v26    # "tilesSize":I
    .restart local v28    # "tiles2Pointer":J
    .restart local v31    # "tilesPointer":J
    .restart local v34    # "paletteSize":I
    .restart local v35    # "roomDefinition":[B
    .restart local v36    # "tiles2Size":I
    .restart local v38    # "palettePointer":J
    goto :goto_7

    .line 28
    .end local v21    # "cellBytes":[B
    .end local v26    # "tilesSize":I
    .end local v28    # "tiles2Pointer":J
    .end local v31    # "tilesPointer":J
    .end local v34    # "paletteSize":I
    .end local v35    # "roomDefinition":[B
    .end local v36    # "tiles2Size":I
    .end local v38    # "palettePointer":J
    .restart local v0    # "tiles2Pointer":J
    .restart local v2    # "tilesPointer":J
    .restart local v4    # "cellBytes":[B
    .restart local v6    # "tiles2Size":I
    .restart local v7    # "tilesSize":I
    .restart local v8    # "paletteSize":I
    .restart local v9    # "palettePointer":J
    .restart local v12    # "roomDefinition":[B
    :cond_17
    move-wide/from16 v28, v0

    move-wide/from16 v31, v2

    move-object/from16 v21, v4

    move/from16 v36, v6

    move/from16 v26, v7

    move/from16 v34, v8

    move-wide/from16 v38, v9

    move-object/from16 v35, v12

    move-object v3, v14

    .line 31
    .end local v0    # "tiles2Pointer":J
    .end local v2    # "tilesPointer":J
    .end local v4    # "cellBytes":[B
    .end local v6    # "tiles2Size":I
    .end local v7    # "tilesSize":I
    .end local v8    # "paletteSize":I
    .end local v9    # "palettePointer":J
    .end local v12    # "roomDefinition":[B
    .restart local v21    # "cellBytes":[B
    .restart local v26    # "tilesSize":I
    .restart local v28    # "tiles2Pointer":J
    .restart local v31    # "tilesPointer":J
    .restart local v34    # "paletteSize":I
    .restart local v35    # "roomDefinition":[B
    .restart local v36    # "tiles2Size":I
    .restart local v38    # "palettePointer":J
    :goto_7
    return-object v25
.end method
