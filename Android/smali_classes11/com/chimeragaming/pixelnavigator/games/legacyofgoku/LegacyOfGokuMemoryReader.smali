.class public final Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;
.super Ljava/lang/Object;
.source "LegacyOfGokuMemoryReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLegacyOfGokuMemoryReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LegacyOfGokuMemoryReader.kt\ncom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,223:1\n1557#2:224\n1628#2,3:225\n1755#2,3:228\n1863#2,2:231\n1663#2,8:233\n*S KotlinDebug\n*F\n+ 1 LegacyOfGokuMemoryReader.kt\ncom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader\n*L\n91#1:224\n91#1:225,3\n92#1:228,3\n100#1:231,2\n127#1:233,8\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\u0018\u0000 \u00182\u00020\u0001:\u0001\u0018B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\r\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0008J\u0008\u0010\t\u001a\u0004\u0018\u00010\nJ0\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\r\u0018\u00010\u000c2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\u000fH\u0002J\u001a\u0010\u0013\u001a\u0004\u0018\u00010\u00142\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u000fH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "headerMatches",
        "",
        "()Ljava/lang/Boolean;",
        "read",
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuLiveState;",
        "readActors",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActor;",
        "playerX",
        "",
        "playerY",
        "mapWidth",
        "mapHeight",
        "readChunked",
        "",
        "address",
        "",
        "size",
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
.field private static final ACTOR_AUTHORED_STATE:I = 0x3c

.field private static final ACTOR_CALLBACK:I = 0x38

.field private static final ACTOR_GRAPHICS_ID:I = 0x15

.field private static final ACTOR_MANAGER:J = 0x3000610L

.field private static final ACTOR_MARGIN:I = 0x80

.field private static final ACTOR_POOL_LAST:J = 0x2005000L

.field private static final ACTOR_POOL_START:J = 0x2003840L

.field private static final ACTOR_RECORD_SIZE:I = 0x40

.field private static final ACTOR_WORLD_X:I = 0x20

.field private static final ACTOR_WORLD_Y:I = 0x22

.field private static final CAMERA_X_OFFSET:I = 0x18

.field private static final CAMERA_Y_OFFSET:I = 0x1a

.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

.field public static final MAP_COUNT:I = 0x2a

.field private static final MAP_DESCRIPTOR_OFFSET:I = 0x10

.field public static final MAP_DESCRIPTOR_STRIDE:J = 0x34L

.field public static final MAP_DESCRIPTOR_TABLE:J = 0x81c7c48L

.field private static final MAP_HEIGHT_OFFSET:I = 0xa

.field private static final MAP_ID_OFFSET:I = 0xc

.field private static final MAP_STATE:J = 0x30005f0L

.field private static final MAP_STATE_SIZE:I = 0x1c

.field private static final MAP_WIDTH_OFFSET:I = 0x8

.field private static final MAX_ACTORS:I = 0x60

.field private static final MAX_MAP_SIZE:I = 0x2000

.field private static final MIN_MAP_SIZE:I = 0xa0

.field private static final PLAYER_ACTOR:J = 0x2003880L

.field private static final PLAYER_ACTOR_POINTER:J = 0x30007b8L

.field private static final PLAYER_WORLD_POSITION:J = 0x20038a0L

.field private static final READ_CHUNK:I = 0x300

.field private static final ROM_HEADER:J = 0x80000a0L

.field private static final ROM_HEADER_SIZE:I = 0x1e

.field private static final SCENE_DESCRIPTOR_OFFSET:I = 0x14

.field public static final SCENE_DESCRIPTOR_STRIDE:J = 0x2cL

.field public static final SCENE_DESCRIPTOR_TABLE:J = 0x81c9214L


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method private final readActors(IIII)Ljava/util/List;
    .locals 43
    .param p1, "playerX"    # I
    .param p2, "playerY"    # I
    .param p3, "mapWidth"    # I
    .param p4, "mapHeight"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActor;",
            ">;"
        }
    .end annotation

    .line 83
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v2, 0x30007b8

    const/4 v4, 0x4

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 84
    .local v1, "playerPointerBytes":[B
    :cond_0
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    const/4 v5, 0x0

    invoke-virtual {v3, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->u32$app_debug([BI)J

    move-result-wide v6

    .line 85
    .local v6, "playerPointer":J
    const-wide/32 v8, 0x2003880

    cmp-long v3, v6, v8

    if-eqz v3, :cond_1

    return-object v2

    .line 87
    :cond_1
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v8, 0x3000610

    invoke-virtual {v3, v8, v9, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v3

    if-nez v3, :cond_2

    return-object v2

    .line 88
    .local v3, "countBytes":[B
    :cond_2
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    invoke-virtual {v4, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->u32$app_debug([BI)J

    move-result-wide v8

    long-to-int v4, v8

    .line 89
    .local v4, "count":I
    const/4 v8, 0x1

    if-gt v8, v4, :cond_3

    const/16 v9, 0x61

    if-ge v4, v9, :cond_3

    move v9, v8

    goto :goto_0

    :cond_3
    move v9, v5

    :goto_0
    if-nez v9, :cond_4

    return-object v2

    .line 90
    :cond_4
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    mul-int/lit8 v10, v4, 0x4

    const-wide/32 v11, 0x3000614

    invoke-virtual {v9, v11, v12, v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v9

    if-nez v9, :cond_5

    return-object v2

    .line 91
    .local v9, "pointerBytes":[B
    :cond_5
    invoke-static {v5, v4}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v10

    check-cast v10, Ljava/lang/Iterable;

    .local v10, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 224
    .local v11, "$i$f$map":I
    new-instance v12, Ljava/util/ArrayList;

    const/16 v13, 0xa

    invoke-static {v10, v13}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v12, Ljava/util/Collection;

    .local v12, "destination$iv$iv":Ljava/util/Collection;
    move-object v13, v10

    .local v13, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 225
    .local v14, "$i$f$mapTo":I
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_1
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_6

    move-object/from16 v16, v15

    check-cast v16, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v16 .. v16}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v16

    .line 226
    .local v16, "item$iv$iv":I
    move/from16 v17, v16

    .local v17, "it":I
    const/16 v18, 0x0

    .line 91
    .local v18, "$i$a$-map-LegacyOfGokuMemoryReader$readActors$pointers$1":I
    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    mul-int/lit8 v8, v17, 0x4

    invoke-virtual {v5, v9, v8}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->u32$app_debug([BI)J

    move-result-wide v17

    .end local v17    # "it":I
    .end local v18    # "$i$a$-map-LegacyOfGokuMemoryReader$readActors$pointers$1":I
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 226
    invoke-interface {v12, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v5, 0x0

    const/4 v8, 0x1

    goto :goto_1

    .line 227
    .end local v16    # "item$iv$iv":I
    :cond_6
    nop

    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .end local v13    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$mapTo":I
    move-object v5, v12

    check-cast v5, Ljava/util/List;

    .line 224
    nop

    .line 91
    .end local v10    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$map":I
    nop

    .line 92
    .local v5, "pointers":Ljava/util/List;
    move-object v8, v5

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 228
    .local v10, "$i$f$any":I
    instance-of v11, v8, Ljava/util/Collection;

    if-eqz v11, :cond_7

    move-object v11, v8

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_7

    const/4 v2, 0x0

    goto :goto_3

    .line 229
    :cond_7
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_9

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->longValue()J

    move-result-wide v13

    .local v13, "it":J
    const/4 v15, 0x0

    .line 92
    .local v15, "$i$a$-any-LegacyOfGokuMemoryReader$readActors$1":I
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    invoke-static {v2, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->access$isActorPointer(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;J)Z

    move-result v2

    .line 229
    .end local v13    # "it":J
    .end local v15    # "$i$a$-any-LegacyOfGokuMemoryReader$readActors$1":I
    if-nez v2, :cond_8

    const/4 v2, 0x1

    goto :goto_3

    :cond_8
    const/4 v2, 0x0

    goto :goto_2

    .line 230
    .end local v12    # "element$iv":Ljava/lang/Object;
    :cond_9
    const/4 v2, 0x0

    .line 92
    .end local v8    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$any":I
    :goto_3
    if-nez v2, :cond_1c

    move-object v2, v5

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    if-eq v2, v8, :cond_a

    move-object/from16 v37, v1

    move-object/from16 v38, v3

    move/from16 v39, v4

    move-object/from16 v42, v5

    move-object/from16 v36, v9

    goto/16 :goto_e

    .line 93
    :cond_a
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    const/4 v2, 0x0

    return-object v2

    .line 94
    :cond_b
    move-object v2, v5

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->minOrThrow(Ljava/lang/Iterable;)Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v10

    .line 95
    .local v10, "firstPointer":J
    move-object v2, v5

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->maxOrThrow(Ljava/lang/Iterable;)Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    .line 96
    .local v12, "lastPointer":J
    sub-long v14, v12, v10

    long-to-int v2, v14

    const/16 v8, 0x40

    add-int/2addr v2, v8

    invoke-direct {v0, v10, v11, v2}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->readChunked(JI)[B

    move-result-object v2

    if-nez v2, :cond_c

    .line 97
    const/4 v2, 0x0

    return-object v2

    .line 99
    .local v2, "pool":[B
    :cond_c
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v14

    move-object v15, v14

    .local v15, "$this$readActors_u24lambda_u243":Ljava/util/List;
    const/16 v16, 0x0

    .line 100
    .local v16, "$i$a$-buildList-LegacyOfGokuMemoryReader$readActors$2":I
    move-object/from16 v17, v5

    check-cast v17, Ljava/lang/Iterable;

    .local v17, "$this$forEach$iv":Ljava/lang/Iterable;
    const/16 v18, 0x0

    .line 231
    .local v18, "$i$f$forEach":I
    invoke-interface/range {v17 .. v17}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_4
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_19

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    .local v20, "element$iv":Ljava/lang/Object;
    move-object/from16 v21, v20

    check-cast v21, Ljava/lang/Number;

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->longValue()J

    move-result-wide v34

    .local v34, "pointer":J
    const/16 v21, 0x0

    .line 101
    .local v21, "$i$a$-forEach-LegacyOfGokuMemoryReader$readActors$2$1":I
    move-object/from16 v36, v9

    .end local v9    # "pointerBytes":[B
    .local v36, "pointerBytes":[B
    sub-long v8, v34, v10

    long-to-int v8, v8

    .line 102
    .local v8, "offset":I
    if-ltz v8, :cond_d

    array-length v9, v2

    const/16 v22, 0x40

    add-int/lit8 v9, v9, -0x40

    if-gt v8, v9, :cond_d

    const/4 v9, 0x1

    goto :goto_5

    :cond_d
    const/4 v9, 0x0

    :goto_5
    if-eqz v9, :cond_18

    .line 105
    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    add-int/lit8 v0, v8, 0x20

    invoke-virtual {v9, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->i16$app_debug([BI)I

    move-result v0

    .line 106
    .local v0, "worldX":I
    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    move-object/from16 v37, v1

    .end local v1    # "playerPointerBytes":[B
    .local v37, "playerPointerBytes":[B
    add-int/lit8 v1, v8, 0x22

    invoke-virtual {v9, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->i16$app_debug([BI)I

    move-result v1

    .line 107
    .local v1, "worldY":I
    cmp-long v9, v34, v6

    if-nez v9, :cond_e

    const/4 v9, 0x1

    goto :goto_6

    :cond_e
    const/4 v9, 0x0

    .line 108
    .local v9, "isPlayer":Z
    :goto_6
    if-nez v9, :cond_14

    .line 109
    move-object/from16 v38, v3

    .end local v3    # "countBytes":[B
    .local v38, "countBytes":[B
    const/16 v3, -0x80

    if-gt v3, v0, :cond_f

    move/from16 v3, p3

    move/from16 v39, v4

    .end local v4    # "count":I
    .local v39, "count":I
    add-int/lit16 v4, v3, 0x80

    if-gt v0, v4, :cond_10

    const/4 v4, 0x1

    goto :goto_7

    .end local v39    # "count":I
    .restart local v4    # "count":I
    :cond_f
    move/from16 v3, p3

    move/from16 v39, v4

    .end local v4    # "count":I
    .restart local v39    # "count":I
    :cond_10
    const/4 v4, 0x0

    :goto_7
    if-eqz v4, :cond_13

    .line 110
    const/16 v4, -0x80

    if-gt v4, v1, :cond_11

    move/from16 v4, p4

    move/from16 v40, v0

    .end local v0    # "worldX":I
    .local v40, "worldX":I
    add-int/lit16 v0, v4, 0x80

    if-gt v1, v0, :cond_12

    const/4 v0, 0x1

    goto :goto_8

    .end local v40    # "worldX":I
    .restart local v0    # "worldX":I
    :cond_11
    move/from16 v4, p4

    move/from16 v40, v0

    .end local v0    # "worldX":I
    .restart local v40    # "worldX":I
    :cond_12
    const/4 v0, 0x0

    :goto_8
    if-nez v0, :cond_15

    goto :goto_9

    .line 109
    .end local v40    # "worldX":I
    .restart local v0    # "worldX":I
    :cond_13
    move/from16 v4, p4

    move/from16 v40, v0

    .line 112
    .end local v0    # "worldX":I
    .restart local v40    # "worldX":I
    :goto_9
    move-object/from16 v42, v5

    goto :goto_c

    .line 108
    .end local v38    # "countBytes":[B
    .end local v39    # "count":I
    .end local v40    # "worldX":I
    .restart local v0    # "worldX":I
    .restart local v3    # "countBytes":[B
    .restart local v4    # "count":I
    :cond_14
    move/from16 v40, v0

    move-object/from16 v38, v3

    move/from16 v39, v4

    move/from16 v3, p3

    move/from16 v4, p4

    .line 114
    .end local v0    # "worldX":I
    .end local v3    # "countBytes":[B
    .end local v4    # "count":I
    .restart local v38    # "countBytes":[B
    .restart local v39    # "count":I
    .restart local v40    # "worldX":I
    :cond_15
    nop

    .line 115
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActor;

    .line 116
    nop

    .line 117
    const-wide/32 v22, 0x2003840

    sub-long v22, v34, v22

    move/from16 v41, v1

    const/16 v1, 0x40

    .end local v1    # "worldY":I
    .local v41, "worldY":I
    int-to-long v3, v1

    div-long v3, v22, v3

    long-to-int v3, v3

    .line 118
    add-int/lit8 v4, v8, 0x15

    aget-byte v4, v2, v4

    and-int/lit16 v4, v4, 0xff

    .line 119
    if-eqz v9, :cond_16

    move/from16 v27, p1

    goto :goto_a

    :cond_16
    move/from16 v27, v40

    .line 120
    :goto_a
    if-eqz v9, :cond_17

    move/from16 v28, p2

    goto :goto_b

    :cond_17
    move/from16 v28, v41

    .line 121
    :goto_b
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    move-object/from16 v42, v5

    .end local v5    # "pointers":Ljava/util/List;
    .local v42, "pointers":Ljava/util/List;
    add-int/lit8 v5, v8, 0x38

    invoke-virtual {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->u32$app_debug([BI)J

    move-result-wide v29

    .line 122
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    add-int/lit8 v5, v8, 0x3c

    invoke-virtual {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->u32$app_debug([BI)J

    move-result-wide v31

    .line 123
    nop

    .line 115
    move-object/from16 v22, v0

    move-wide/from16 v23, v34

    move/from16 v25, v3

    move/from16 v26, v4

    move/from16 v33, v9

    invoke-direct/range {v22 .. v33}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActor;-><init>(JIIIIJJZ)V

    .line 114
    invoke-interface {v15, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    goto :goto_c

    .line 102
    .end local v9    # "isPlayer":Z
    .end local v37    # "playerPointerBytes":[B
    .end local v38    # "countBytes":[B
    .end local v39    # "count":I
    .end local v40    # "worldX":I
    .end local v41    # "worldY":I
    .end local v42    # "pointers":Ljava/util/List;
    .local v1, "playerPointerBytes":[B
    .restart local v3    # "countBytes":[B
    .restart local v4    # "count":I
    .restart local v5    # "pointers":Ljava/util/List;
    :cond_18
    move-object/from16 v37, v1

    move-object/from16 v38, v3

    move/from16 v39, v4

    move-object/from16 v42, v5

    .line 231
    .end local v1    # "playerPointerBytes":[B
    .end local v3    # "countBytes":[B
    .end local v4    # "count":I
    .end local v5    # "pointers":Ljava/util/List;
    .end local v8    # "offset":I
    .end local v21    # "$i$a$-forEach-LegacyOfGokuMemoryReader$readActors$2$1":I
    .end local v34    # "pointer":J
    .restart local v37    # "playerPointerBytes":[B
    .restart local v38    # "countBytes":[B
    .restart local v39    # "count":I
    .restart local v42    # "pointers":Ljava/util/List;
    :goto_c
    move-object/from16 v0, p0

    move-object/from16 v9, v36

    move-object/from16 v1, v37

    move-object/from16 v3, v38

    move/from16 v4, v39

    move-object/from16 v5, v42

    const/16 v8, 0x40

    .end local v20    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_4

    .line 232
    .end local v36    # "pointerBytes":[B
    .end local v37    # "playerPointerBytes":[B
    .end local v38    # "countBytes":[B
    .end local v39    # "count":I
    .end local v42    # "pointers":Ljava/util/List;
    .restart local v1    # "playerPointerBytes":[B
    .restart local v3    # "countBytes":[B
    .restart local v4    # "count":I
    .restart local v5    # "pointers":Ljava/util/List;
    .local v9, "pointerBytes":[B
    :cond_19
    move-object/from16 v37, v1

    move-object/from16 v38, v3

    move/from16 v39, v4

    move-object/from16 v42, v5

    move-object/from16 v36, v9

    .line 127
    .end local v1    # "playerPointerBytes":[B
    .end local v3    # "countBytes":[B
    .end local v4    # "count":I
    .end local v5    # "pointers":Ljava/util/List;
    .end local v9    # "pointerBytes":[B
    .end local v17    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v18    # "$i$f$forEach":I
    .restart local v36    # "pointerBytes":[B
    .restart local v37    # "playerPointerBytes":[B
    .restart local v38    # "countBytes":[B
    .restart local v39    # "count":I
    .restart local v42    # "pointers":Ljava/util/List;
    nop

    .line 99
    .end local v15    # "$this$readActors_u24lambda_u243":Ljava/util/List;
    .end local v16    # "$i$a$-buildList-LegacyOfGokuMemoryReader$readActors$2":I
    invoke-static {v14}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 127
    nop

    .local v0, "$this$distinctBy$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 233
    .local v1, "$i$f$distinctBy":I
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 234
    .local v3, "set$iv":Ljava/util/HashSet;
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 235
    .local v4, "list$iv":Ljava/util/ArrayList;
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1a
    :goto_d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 236
    .local v8, "e$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActor;

    .local v9, "p0":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActor;
    const/4 v14, 0x0

    .local v14, "$i$f$readActors$stub_for_inlining":I
    const/4 v15, 0x0

    .line 127
    .local v15, "$i$a$-distinctBy-LegacyOfGokuMemoryReader$readActors$3":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActor;->getPointer()J

    move-result-wide v14

    .end local v9    # "p0":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActor;
    .end local v14    # "$i$f$readActors$stub_for_inlining":I
    .end local v15    # "$i$a$-distinctBy-LegacyOfGokuMemoryReader$readActors$3":I
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    .line 236
    nop

    .line 237
    .local v9, "key$iv":Ljava/lang/Object;
    invoke-virtual {v3, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1a

    .line 238
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 240
    .end local v8    # "e$iv":Ljava/lang/Object;
    .end local v9    # "key$iv":Ljava/lang/Object;
    :cond_1b
    move-object v0, v4

    check-cast v0, Ljava/util/List;

    .line 99
    .end local v0    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$distinctBy":I
    .end local v3    # "set$iv":Ljava/util/HashSet;
    .end local v4    # "list$iv":Ljava/util/ArrayList;
    return-object v0

    .line 92
    .end local v2    # "pool":[B
    .end local v10    # "firstPointer":J
    .end local v12    # "lastPointer":J
    .end local v36    # "pointerBytes":[B
    .end local v37    # "playerPointerBytes":[B
    .end local v38    # "countBytes":[B
    .end local v39    # "count":I
    .end local v42    # "pointers":Ljava/util/List;
    .local v1, "playerPointerBytes":[B
    .local v3, "countBytes":[B
    .local v4, "count":I
    .restart local v5    # "pointers":Ljava/util/List;
    .local v9, "pointerBytes":[B
    :cond_1c
    move-object/from16 v37, v1

    move-object/from16 v38, v3

    move/from16 v39, v4

    move-object/from16 v42, v5

    move-object/from16 v36, v9

    .end local v1    # "playerPointerBytes":[B
    .end local v3    # "countBytes":[B
    .end local v4    # "count":I
    .end local v5    # "pointers":Ljava/util/List;
    .end local v9    # "pointerBytes":[B
    .restart local v36    # "pointerBytes":[B
    .restart local v37    # "playerPointerBytes":[B
    .restart local v38    # "countBytes":[B
    .restart local v39    # "count":I
    .restart local v42    # "pointers":Ljava/util/List;
    :goto_e
    const/4 v0, 0x0

    return-object v0
.end method

.method private final readChunked(JI)[B
    .locals 10
    .param p1, "address"    # J
    .param p3, "size"    # I

    .line 131
    new-array v7, p3, [B

    .line 132
    .local v7, "result":[B
    const/4 v0, 0x0

    move v8, v0

    .line 133
    .local v8, "offset":I
    :goto_0
    if-ge v8, p3, :cond_1

    .line 134
    const/16 v0, 0x300

    sub-int v1, p3, v8

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 135
    .local v9, "count":I
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    int-to-long v1, v8

    add-long/2addr v1, p1

    invoke-virtual {v0, v1, v2, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 136
    .local v0, "bytes":[B
    :cond_0
    const/16 v5, 0xc

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, v7

    move v2, v8

    invoke-static/range {v0 .. v6}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 137
    add-int/2addr v8, v9

    .end local v0    # "bytes":[B
    .end local v9    # "count":I
    goto :goto_0

    .line 139
    :cond_1
    return-object v7
.end method


# virtual methods
.method public final headerMatches()Ljava/lang/Boolean;
    .locals 4

    .line 31
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x80000a0

    const/16 v3, 0x1e

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 32
    .local v0, "header":[B
    :cond_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->headerMatches$app_debug([B)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1
.end method

.method public final read()Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuLiveState;
    .locals 28

    .line 36
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v2, 0x30005f0

    const/16 v4, 0x1c

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    const/4 v5, 0x0

    if-nez v1, :cond_0

    return-object v5

    .line 37
    .local v1, "mapData":[B
    :cond_0
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    const/16 v7, 0xc

    invoke-virtual {v6, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->u32$app_debug([BI)J

    move-result-wide v6

    long-to-int v6, v6

    .line 38
    .local v6, "mapId":I
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    const/16 v8, 0x10

    invoke-virtual {v7, v1, v8}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->u32$app_debug([BI)J

    move-result-wide v19

    .line 39
    .local v19, "descriptor":J
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    const/16 v8, 0x14

    invoke-virtual {v7, v1, v8}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->u32$app_debug([BI)J

    move-result-wide v21

    .line 40
    .local v21, "sceneDescriptor":J
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    const/16 v8, 0x8

    invoke-virtual {v7, v1, v8}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->u16$app_debug([BI)I

    move-result v7

    .line 41
    .local v7, "width":I
    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    const/16 v9, 0xa

    invoke-virtual {v8, v1, v9}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->u16$app_debug([BI)I

    move-result v15

    .line 42
    .local v15, "height":I
    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    const/16 v9, 0x18

    invoke-virtual {v8, v1, v9}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->u16$app_debug([BI)I

    move-result v23

    .line 43
    .local v23, "cameraX":I
    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    const/16 v9, 0x1a

    invoke-virtual {v8, v1, v9}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->u16$app_debug([BI)I

    move-result v24

    .line 44
    .local v24, "cameraY":I
    const/4 v8, 0x1

    const/4 v9, 0x0

    if-ltz v6, :cond_1

    const/16 v10, 0x2a

    if-ge v6, v10, :cond_1

    move v10, v8

    goto :goto_0

    :cond_1
    move v10, v9

    :goto_0
    if-eqz v10, :cond_10

    sget-object v10, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    invoke-virtual {v10, v6}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->descriptorFor$app_debug(I)J

    move-result-wide v10

    cmp-long v10, v19, v10

    if-eqz v10, :cond_2

    move/from16 v27, v15

    goto/16 :goto_7

    .line 45
    :cond_2
    sget-object v10, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    invoke-virtual {v10, v6}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->sceneDescriptorFor$app_debug(I)J

    move-result-wide v10

    cmp-long v10, v21, v10

    if-eqz v10, :cond_3

    return-object v5

    .line 46
    :cond_3
    const/16 v10, 0x2001

    const/16 v11, 0xa0

    if-gt v11, v7, :cond_4

    if-ge v7, v10, :cond_4

    move v12, v8

    goto :goto_1

    :cond_4
    move v12, v9

    :goto_1
    if-eqz v12, :cond_f

    if-gt v11, v15, :cond_5

    if-ge v15, v10, :cond_5

    move v10, v8

    goto :goto_2

    :cond_5
    move v10, v9

    :goto_2
    if-nez v10, :cond_6

    move/from16 v27, v15

    goto/16 :goto_6

    .line 48
    :cond_6
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v11, 0x20038a0

    const/4 v13, 0x4

    invoke-virtual {v10, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v10

    if-nez v10, :cond_7

    return-object v5

    :cond_7
    move-object v14, v10

    .line 49
    .local v14, "player":[B
    sget-object v10, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    invoke-virtual {v10, v14, v9}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->u16$app_debug([BI)I

    move-result v13

    .line 50
    .local v13, "playerX":I
    sget-object v10, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    const/4 v11, 0x2

    invoke-virtual {v10, v14, v11}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->u16$app_debug([BI)I

    move-result v12

    .line 51
    .local v12, "playerY":I
    if-ltz v13, :cond_8

    if-ge v13, v7, :cond_8

    move v10, v8

    goto :goto_3

    :cond_8
    move v10, v9

    :goto_3
    if-eqz v10, :cond_e

    if-ltz v12, :cond_9

    if-ge v12, v15, :cond_9

    goto :goto_4

    :cond_9
    move v8, v9

    :goto_4
    if-nez v8, :cond_a

    move v4, v12

    move/from16 v25, v13

    move-object/from16 v26, v14

    move/from16 v27, v15

    goto :goto_5

    .line 56
    :cond_a
    invoke-direct {v0, v13, v12, v7, v15}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->readActors(IIII)Ljava/util/List;

    move-result-object v18

    if-nez v18, :cond_b

    return-object v5

    .line 61
    .local v18, "actors":Ljava/util/List;
    :cond_b
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v8, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    if-nez v2, :cond_c

    return-object v5

    .line 62
    .local v2, "confirmedMapData":[B
    :cond_c
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    invoke-virtual {v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->sameMapIdentity$app_debug([B[B)Z

    move-result v3

    if-nez v3, :cond_d

    return-object v5

    .line 64
    :cond_d
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuLiveState;

    .line 65
    nop

    .line 66
    nop

    .line 67
    nop

    .line 68
    nop

    .line 69
    nop

    .line 70
    nop

    .line 71
    nop

    .line 72
    nop

    .line 73
    nop

    .line 64
    move-object v8, v3

    move v9, v6

    move-wide/from16 v10, v19

    move v4, v12

    .end local v12    # "playerY":I
    .local v4, "playerY":I
    move v12, v7

    move/from16 v25, v13

    .end local v13    # "playerX":I
    .local v25, "playerX":I
    move v13, v15

    move-object/from16 v26, v14

    .end local v14    # "player":[B
    .local v26, "player":[B
    move/from16 v14, v25

    move/from16 v27, v15

    .end local v15    # "height":I
    .local v27, "height":I
    move v15, v4

    move/from16 v16, v23

    move/from16 v17, v24

    invoke-direct/range {v8 .. v18}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuLiveState;-><init>(IJIIIIIILjava/util/List;)V

    return-object v3

    .line 51
    .end local v2    # "confirmedMapData":[B
    .end local v4    # "playerY":I
    .end local v18    # "actors":Ljava/util/List;
    .end local v25    # "playerX":I
    .end local v26    # "player":[B
    .end local v27    # "height":I
    .restart local v12    # "playerY":I
    .restart local v13    # "playerX":I
    .restart local v14    # "player":[B
    .restart local v15    # "height":I
    :cond_e
    move v4, v12

    move/from16 v25, v13

    move-object/from16 v26, v14

    move/from16 v27, v15

    .end local v12    # "playerY":I
    .end local v13    # "playerX":I
    .end local v14    # "player":[B
    .end local v15    # "height":I
    .restart local v4    # "playerY":I
    .restart local v25    # "playerX":I
    .restart local v26    # "player":[B
    .restart local v27    # "height":I
    :goto_5
    return-object v5

    .line 46
    .end local v4    # "playerY":I
    .end local v25    # "playerX":I
    .end local v26    # "player":[B
    .end local v27    # "height":I
    .restart local v15    # "height":I
    :cond_f
    move/from16 v27, v15

    .end local v15    # "height":I
    .restart local v27    # "height":I
    :goto_6
    return-object v5

    .line 44
    .end local v27    # "height":I
    .restart local v15    # "height":I
    :cond_10
    move/from16 v27, v15

    .end local v15    # "height":I
    .restart local v27    # "height":I
    :goto_7
    return-object v5
.end method
