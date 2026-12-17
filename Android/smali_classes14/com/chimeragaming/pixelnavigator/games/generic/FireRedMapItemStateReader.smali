.class public final Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;
.super Ljava/lang/Object;
.source "FireRedAssetCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFireRedAssetCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FireRedAssetCatalog.kt\ncom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,327:1\n1#2:328\n1#2:339\n1611#3,9:329\n1863#3:338\n1864#3:340\n1620#3:341\n774#3:342\n865#3,2:343\n*S KotlinDebug\n*F\n+ 1 FireRedAssetCatalog.kt\ncom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader\n*L\n268#1:339\n268#1:329,9\n268#1:338\n268#1:340\n268#1:341\n271#1:342\n271#1:343,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0012\n\u0000\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\u001c\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\r\u0018\u00010\u000c2\u000c\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000cJ\u0017\u0010\u000f\u001a\u0004\u0018\u00010\u00082\u0006\u0010\u0010\u001a\u00020\rH\u0002\u00a2\u0006\u0002\u0010\u0011J\u0010\u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0013\u001a\u00020\u0014H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "saveBlockPointer",
        "",
        "flagsOffset",
        "hiddenItemFlagStart",
        "",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJI)V",
        "unclaimedOrNull",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;",
        "items",
        "flagFor",
        "item",
        "(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;)Ljava/lang/Integer;",
        "u32",
        "bytes",
        "",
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


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final flagsOffset:J

.field private final hiddenItemFlagStart:I

.field private final saveBlockPointer:J


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJI)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    .param p2, "saveBlockPointer"    # J
    .param p4, "flagsOffset"    # J
    .param p6, "hiddenItemFlagStart"    # I

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 257
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 258
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 259
    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;->saveBlockPointer:J

    .line 260
    iput-wide p4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;->flagsOffset:J

    .line 261
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;->hiddenItemFlagStart:I

    .line 257
    return-void
.end method

.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 7

    .line 257
    and-int/lit8 p7, p7, 0x8

    if-eqz p7, :cond_0

    .line 261
    const/16 p6, 0x3e8

    move v6, p6

    goto :goto_0

    .line 257
    :cond_0
    move v6, p6

    :goto_0
    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJI)V

    .line 262
    return-void
.end method

.method private final flagFor(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;)Ljava/lang/Integer;
    .locals 6
    .param p1, "item"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    .line 278
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getKind()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    sparse-switch v1, :sswitch_data_0

    :cond_0
    :goto_0
    goto/16 :goto_6

    :sswitch_0
    const-string v1, "painted"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :sswitch_1
    const-string v1, "pickup"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 279
    :cond_1
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getFlag()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 328
    .local v1, "it":I
    const/4 v5, 0x0

    .line 279
    .local v5, "$i$a$-takeIf-FireRedMapItemStateReader$flagFor$1":I
    if-ltz v1, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    .end local v1    # "it":I
    .end local v5    # "$i$a$-takeIf-FireRedMapItemStateReader$flagFor$1":I
    :goto_1
    if-eqz v2, :cond_9

    move-object v4, v0

    goto :goto_7

    .line 278
    :sswitch_2
    const-string v1, "hidden"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 280
    :cond_3
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getFlag()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 328
    .restart local v1    # "it":I
    const/4 v5, 0x0

    .line 280
    .local v5, "$i$a$-takeIf-FireRedMapItemStateReader$flagFor$2":I
    if-ltz v1, :cond_4

    move v1, v2

    goto :goto_2

    :cond_4
    move v1, v3

    .end local v1    # "it":I
    .end local v5    # "$i$a$-takeIf-FireRedMapItemStateReader$flagFor$2":I
    :goto_2
    if-eqz v1, :cond_5

    goto :goto_3

    :cond_5
    move-object v0, v4

    :goto_3
    if-nez v0, :cond_8

    .line 281
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;->getHiddenId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 328
    .restart local v1    # "it":I
    const/4 v5, 0x0

    .line 281
    .local v5, "$i$a$-takeIf-FireRedMapItemStateReader$flagFor$3":I
    if-ltz v1, :cond_6

    goto :goto_4

    :cond_6
    move v2, v3

    .end local v1    # "it":I
    .end local v5    # "$i$a$-takeIf-FireRedMapItemStateReader$flagFor$3":I
    :goto_4
    if-eqz v2, :cond_7

    goto :goto_5

    :cond_7
    move-object v0, v4

    :goto_5
    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;->hiddenItemFlagStart:I

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_7

    .line 280
    :cond_8
    move-object v4, v0

    goto :goto_7

    .line 282
    :goto_6
    nop

    .line 283
    :cond_9
    :goto_7
    return-object v4

    nop

    :sswitch_data_0
    .sparse-switch
        -0x48916256 -> :sswitch_2
        -0x3aeaf584 -> :sswitch_1
        -0x2fc49a83 -> :sswitch_0
    .end sparse-switch
.end method

.method private final u32([B)J
    .locals 7
    .param p1, "bytes"    # [B

    .line 286
    const/4 v0, 0x0

    aget-byte v0, p1, v0

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    .line 287
    const/4 v4, 0x1

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    .line 286
    or-long/2addr v0, v4

    .line 288
    const/4 v4, 0x2

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    .line 286
    or-long/2addr v0, v4

    .line 289
    const/4 v4, 0x3

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v2, v4

    const/16 v4, 0x18

    shl-long/2addr v2, v4

    .line 286
    or-long/2addr v0, v2

    .line 289
    return-wide v0
.end method


# virtual methods
.method public final unclaimedOrNull(Ljava/util/List;)Ljava/util/List;
    .locals 20
    .param p1, "items"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "items"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 264
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 265
    :cond_0
    nop

    .line 266
    nop

    .line 265
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;->saveBlockPointer:J

    const/4 v5, 0x4

    invoke-virtual {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_12

    move-object v4, v2

    .line 328
    .local v4, "it":[B
    const/4 v6, 0x0

    .line 265
    .local v6, "$i$a$-takeIf-FireRedMapItemStateReader$unclaimedOrNull$pointer$1":I
    array-length v7, v4

    const/4 v9, 0x1

    if-ne v7, v5, :cond_1

    move v4, v9

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    .end local v4    # "it":[B
    .end local v6    # "$i$a$-takeIf-FireRedMapItemStateReader$unclaimedOrNull$pointer$1":I
    :goto_0
    if-eqz v4, :cond_2

    goto :goto_1

    :cond_2
    move-object v2, v3

    .line 266
    :goto_1
    if-eqz v2, :cond_12

    .line 265
    nop

    .line 266
    nop

    .line 328
    .local v2, "p0":[B
    const/4 v4, 0x0

    .local v4, "$i$f$unclaimedOrNull$stub_for_inlining":I
    const/4 v5, 0x0

    .line 266
    .local v5, "$i$a$-let-FireRedMapItemStateReader$unclaimedOrNull$pointer$2":I
    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;->u32([B)J

    move-result-wide v4

    .line 265
    .end local v2    # "p0":[B
    .end local v4    # "$i$f$unclaimedOrNull$stub_for_inlining":I
    .end local v5    # "$i$a$-let-FireRedMapItemStateReader$unclaimedOrNull$pointer$2":I
    nop

    .line 267
    .local v4, "pointer":J
    const-wide/32 v6, 0x2000000

    cmp-long v2, v6, v4

    if-gtz v2, :cond_3

    const-wide/32 v6, 0x2040000

    cmp-long v2, v4, v6

    if-gez v2, :cond_3

    move v2, v9

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    :goto_2
    if-nez v2, :cond_4

    return-object v3

    .line 268
    :cond_4
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 329
    .local v6, "$i$f$mapNotNull":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v2

    .local v10, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 337
    .local v11, "$i$f$mapNotNullTo":I
    move-object v12, v10

    .local v12, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 338
    .local v13, "$i$f$forEach":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_3
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_6

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .local v15, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v16, v15

    .local v16, "element$iv$iv":Ljava/lang/Object;
    const/16 v17, 0x0

    .line 337
    .local v17, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v8, v16

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    .local v8, "p0":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    const/16 v18, 0x0

    .local v18, "$i$f$unclaimedOrNull$stub_for_inlining$1":I
    const/16 v19, 0x0

    .line 268
    .local v19, "$i$a$-mapNotNull-FireRedMapItemStateReader$unclaimedOrNull$flags$1":I
    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;->flagFor(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;)Ljava/lang/Integer;

    move-result-object v8

    .line 337
    .end local v8    # "p0":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    .end local v18    # "$i$f$unclaimedOrNull$stub_for_inlining$1":I
    .end local v19    # "$i$a$-mapNotNull-FireRedMapItemStateReader$unclaimedOrNull$flags$1":I
    if-eqz v8, :cond_5

    .line 339
    .local v8, "it$iv$iv":Ljava/lang/Object;
    const/16 v18, 0x0

    .line 337
    .local v18, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v7, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 338
    .end local v8    # "it$iv$iv":Ljava/lang/Object;
    .end local v16    # "element$iv$iv":Ljava/lang/Object;
    .end local v17    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v18    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_5
    nop

    .end local v15    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_3

    .line 340
    :cond_6
    nop

    .line 341
    .end local v12    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$forEach":I
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$mapNotNullTo":I
    check-cast v7, Ljava/util/List;

    .line 329
    nop

    .line 268
    .end local v2    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapNotNull":I
    move-object v2, v7

    .line 269
    .local v2, "flags":Ljava/util/List;
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_7

    return-object v1

    .line 270
    :cond_7
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v7, v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;->flagsOffset:J

    add-long/2addr v7, v4

    move-object v10, v2

    check-cast v10, Ljava/lang/Iterable;

    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_11

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .line 328
    .local v11, "it":I
    const/4 v12, 0x0

    .line 270
    .local v12, "$i$a$-maxOf-FireRedMapItemStateReader$unclaimedOrNull$bytes$1":I
    div-int/lit8 v11, v11, 0x8

    .end local v11    # "it":I
    .end local v12    # "$i$a$-maxOf-FireRedMapItemStateReader$unclaimedOrNull$bytes$1":I
    :cond_8
    :goto_4
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_9

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    .line 328
    .local v12, "it":I
    const/4 v13, 0x0

    .line 270
    .local v13, "$i$a$-maxOf-FireRedMapItemStateReader$unclaimedOrNull$bytes$1":I
    div-int/lit8 v12, v12, 0x8

    .end local v12    # "it":I
    .end local v13    # "$i$a$-maxOf-FireRedMapItemStateReader$unclaimedOrNull$bytes$1":I
    if-ge v11, v12, :cond_8

    move v11, v12

    goto :goto_4

    :cond_9
    add-int/2addr v11, v9

    invoke-virtual {v6, v7, v8, v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v6

    if-nez v6, :cond_a

    return-object v3

    :cond_a
    move-object v3, v6

    .line 271
    .local v3, "bytes":[B
    move-object v6, v1

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 342
    .local v7, "$i$f$filter":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v6

    .local v10, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 343
    .local v11, "$i$f$filterTo":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_5
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_10

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    .local v14, "item":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    const/4 v15, 0x0

    .line 272
    .local v15, "$i$a$-filter-FireRedMapItemStateReader$unclaimedOrNull$1":I
    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItemStateReader;->flagFor(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;)Ljava/lang/Integer;

    move-result-object v16

    if-eqz v16, :cond_e

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v16

    .line 273
    .local v16, "flag":I
    div-int/lit8 v9, v16, 0x8

    .line 274
    .local v9, "byte":I
    if-ltz v9, :cond_b

    array-length v0, v3

    if-ge v9, v0, :cond_b

    const/4 v0, 0x1

    goto :goto_6

    :cond_b
    const/4 v0, 0x0

    :goto_6
    if-eqz v0, :cond_d

    aget-byte v0, v3, v9

    rem-int/lit8 v18, v16, 0x8

    const/16 v17, 0x1

    shl-int v18, v17, v18

    and-int v0, v0, v18

    if-nez v0, :cond_c

    goto :goto_7

    :cond_c
    const/4 v0, 0x0

    goto :goto_8

    :cond_d
    const/16 v17, 0x1

    :goto_7
    move/from16 v0, v17

    goto :goto_8

    .line 272
    .end local v9    # "byte":I
    .end local v16    # "flag":I
    :cond_e
    move/from16 v17, v9

    move/from16 v0, v17

    .line 343
    .end local v14    # "item":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;
    .end local v15    # "$i$a$-filter-FireRedMapItemStateReader$unclaimedOrNull$1":I
    :goto_8
    if-eqz v0, :cond_f

    invoke-interface {v8, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_f
    move-object/from16 v0, p0

    move/from16 v9, v17

    goto :goto_5

    .line 344
    .end local v13    # "element$iv$iv":Ljava/lang/Object;
    :cond_10
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$filterTo":I
    move-object v0, v8

    check-cast v0, Ljava/util/List;

    .line 342
    nop

    .line 271
    .end local v6    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filter":I
    return-object v0

    .line 270
    .end local v3    # "bytes":[B
    :cond_11
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    .line 266
    .end local v2    # "flags":Ljava/util/List;
    .end local v4    # "pointer":J
    :cond_12
    return-object v3
.end method
