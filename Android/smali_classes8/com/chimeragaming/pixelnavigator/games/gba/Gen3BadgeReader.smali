.class public final Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;
.super Ljava/lang/Object;
.source "Gen3PartyReader.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGen3PartyReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Gen3PartyReader.kt\ncom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,168:1\n11195#2:169\n11530#2,3:170\n12413#2,2:174\n1#3:173\n*S KotlinDebug\n*F\n+ 1 Gen3PartyReader.kt\ncom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader\n*L\n141#1:169\n141#1:170,3\n153#1:174,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0004\n\u0002\u0010\u0018\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001BE\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\n\u0012\u0010\u0008\u0002\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\n\u0018\u00010\u000c\u00a2\u0006\u0004\u0008\r\u0010\u000eJ\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0011J\u0006\u0010\u0012\u001a\u00020\u0011R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\n0\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "saveBlockPointerAddress",
        "",
        "flagsOffset",
        "firstBadgeFlag",
        "",
        "badgeFlags",
        "",
        "badgeRequirements",
        "",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJI[ILjava/util/List;)V",
        "requirements",
        "readOrNull",
        "",
        "read",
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
.field private final badgeFlags:[I

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final firstBadgeFlag:I

.field private final flagsOffset:J

.field private final requirements:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation
.end field

.field private final saveBlockPointerAddress:J


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJI[ILjava/util/List;)V
    .locals 18
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    .param p2, "saveBlockPointerAddress"    # J
    .param p4, "flagsOffset"    # J
    .param p6, "firstBadgeFlag"    # I
    .param p7, "badgeFlags"    # [I
    .param p8, "badgeRequirements"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
            "JJI[I",
            "Ljava/util/List<",
            "[I>;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p7

    const-string v3, "client"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "badgeFlags"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 133
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 134
    move-wide/from16 v3, p2

    iput-wide v3, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->saveBlockPointerAddress:J

    .line 135
    move-wide/from16 v5, p4

    iput-wide v5, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->flagsOffset:J

    .line 136
    move/from16 v7, p6

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->firstBadgeFlag:I

    .line 137
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->badgeFlags:[I

    .line 140
    if-nez p8, :cond_1

    .line 141
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->badgeFlags:[I

    .local v8, "$this$map$iv":[I
    const/4 v9, 0x0

    .line 169
    .local v9, "$i$f$map":I
    new-instance v10, Ljava/util/ArrayList;

    array-length v11, v8

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v10, Ljava/util/Collection;

    .local v10, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v8

    .local v11, "$this$mapTo$iv$iv":[I
    const/4 v12, 0x0

    .line 170
    .local v12, "$i$f$mapTo":I
    array-length v13, v11

    const/4 v14, 0x0

    :goto_0
    if-ge v14, v13, :cond_0

    aget v15, v11, v14

    .line 171
    .local v15, "item$iv$iv":I
    move/from16 v16, v15

    .local v16, "flag":I
    const/16 v17, 0x0

    .line 141
    .local v17, "$i$a$-map-Gen3BadgeReader$requirements$1":I
    filled-new-array/range {v16 .. v16}, [I

    move-result-object v1

    .line 171
    .end local v16    # "flag":I
    .end local v17    # "$i$a$-map-Gen3BadgeReader$requirements$1":I
    invoke-interface {v10, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 170
    .end local v15    # "item$iv$iv":I
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p1

    goto :goto_0

    .line 172
    :cond_0
    nop

    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$mapTo$iv$iv":[I
    .end local v12    # "$i$f$mapTo":I
    move-object v1, v10

    check-cast v1, Ljava/util/List;

    .line 169
    nop

    .end local v8    # "$this$map$iv":[I
    .end local v9    # "$i$f$map":I
    goto :goto_1

    .line 140
    :cond_1
    move-object/from16 v1, p8

    :goto_1
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->requirements:Ljava/util/List;

    .line 132
    return-void
.end method

.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJI[ILjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 10

    .line 132
    and-int/lit8 v0, p9, 0x8

    if-eqz v0, :cond_0

    .line 136
    const/16 v0, 0x820

    move v7, v0

    goto :goto_0

    .line 132
    :cond_0
    move/from16 v7, p6

    :goto_0
    and-int/lit8 v0, p9, 0x10

    if-eqz v0, :cond_2

    .line 137
    const/16 v0, 0x8

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v0, :cond_1

    add-int v3, v7, v2

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    move-object v8, v1

    goto :goto_2

    .line 132
    :cond_2
    move-object/from16 v8, p7

    :goto_2
    and-int/lit8 v0, p9, 0x20

    if-eqz v0, :cond_3

    .line 138
    const/4 v0, 0x0

    move-object v9, v0

    goto :goto_3

    .line 132
    :cond_3
    move-object/from16 v9, p8

    :goto_3
    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    invoke-direct/range {v1 .. v9}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJI[ILjava/util/List;)V

    .line 139
    return-void
.end method


# virtual methods
.method public final read()[Z
    .locals 1

    .line 160
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->readOrNull()[Z

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->requirements:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Z

    :cond_0
    return-object v0
.end method

.method public final readOrNull()[Z
    .locals 20

    .line 145
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v2, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->saveBlockPointerAddress:J

    const/4 v4, 0x4

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 146
    .local v1, "pointerBytes":[B
    :cond_0
    array-length v3, v1

    if-ge v3, v4, :cond_1

    return-object v2

    .line 147
    :cond_1
    const/4 v3, 0x0

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReaderKt;->access$u32([BI)J

    move-result-wide v4

    .line 148
    .local v4, "saveBlock":J
    const-wide/32 v6, 0x2000000

    cmp-long v6, v6, v4

    const/4 v7, 0x1

    if-gtz v6, :cond_2

    const-wide/32 v8, 0x2040000

    cmp-long v6, v4, v8

    if-gez v6, :cond_2

    move v6, v7

    goto :goto_0

    :cond_2
    move v6, v3

    :goto_0
    if-nez v6, :cond_3

    return-object v2

    .line 149
    :cond_3
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->requirements:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_4

    new-array v2, v3, [Z

    return-object v2

    .line 150
    :cond_4
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->requirements:Ljava/util/List;

    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    .line 173
    .local v8, "it":[I
    const/4 v9, 0x0

    .line 150
    .local v9, "$i$a$-maxOf-Gen3BadgeReader$readOrNull$lastFlag$1":I
    invoke-static {v8}, Lkotlin/collections/ArraysKt;->maxOrThrow([I)I

    move-result v8

    .end local v8    # "it":[I
    .end local v9    # "$i$a$-maxOf-Gen3BadgeReader$readOrNull$lastFlag$1":I
    :cond_5
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [I

    .line 173
    .local v9, "it":[I
    const/4 v10, 0x0

    .line 150
    .local v10, "$i$a$-maxOf-Gen3BadgeReader$readOrNull$lastFlag$1":I
    invoke-static {v9}, Lkotlin/collections/ArraysKt;->maxOrThrow([I)I

    move-result v9

    .end local v9    # "it":[I
    .end local v10    # "$i$a$-maxOf-Gen3BadgeReader$readOrNull$lastFlag$1":I
    if-ge v8, v9, :cond_5

    move v8, v9

    goto :goto_1

    :cond_6
    move v6, v8

    .line 151
    .local v6, "lastFlag":I
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v9, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->flagsOffset:J

    add-long/2addr v9, v4

    div-int/lit8 v11, v6, 0x8

    add-int/2addr v11, v7

    invoke-virtual {v8, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v8

    if-nez v8, :cond_7

    return-object v2

    :cond_7
    move-object v2, v8

    .line 152
    .local v2, "bytes":[B
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->requirements:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    new-array v9, v8, [Z

    move v10, v3

    :goto_2
    if-ge v10, v8, :cond_d

    .line 153
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->requirements:Ljava/util/List;

    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [I

    .local v11, "$this$all$iv":[I
    const/4 v12, 0x0

    .line 174
    .local v12, "$i$f$all":I
    array-length v13, v11

    move v14, v3

    :goto_3
    if-ge v14, v13, :cond_c

    aget v15, v11, v14

    .local v15, "element$iv":I
    move/from16 v16, v15

    .local v16, "flag":I
    const/16 v17, 0x0

    .line 154
    .local v17, "$i$a$-all-Gen3BadgeReader$readOrNull$1$1":I
    div-int/lit8 v3, v16, 0x8

    .line 155
    .local v3, "byte":I
    if-ltz v3, :cond_8

    array-length v7, v2

    if-ge v3, v7, :cond_8

    const/4 v7, 0x1

    goto :goto_4

    :cond_8
    const/4 v7, 0x0

    :goto_4
    if-eqz v7, :cond_9

    aget-byte v7, v2, v3

    rem-int/lit8 v19, v16, 0x8

    const/16 v18, 0x1

    shl-int v19, v18, v19

    and-int v7, v7, v19

    if-eqz v7, :cond_a

    move/from16 v3, v18

    goto :goto_5

    :cond_9
    const/16 v18, 0x1

    :cond_a
    const/4 v3, 0x0

    .line 174
    .end local v3    # "byte":I
    .end local v16    # "flag":I
    .end local v17    # "$i$a$-all-Gen3BadgeReader$readOrNull$1$1":I
    :goto_5
    if-nez v3, :cond_b

    const/4 v3, 0x0

    goto :goto_6

    .end local v15    # "element$iv":I
    :cond_b
    add-int/lit8 v14, v14, 0x1

    move/from16 v7, v18

    const/4 v3, 0x0

    goto :goto_3

    .line 175
    :cond_c
    move/from16 v18, v7

    move/from16 v3, v18

    .end local v11    # "$this$all$iv":[I
    .end local v12    # "$i$f$all":I
    :goto_6
    aput-boolean v3, v9, v10

    .line 152
    add-int/lit8 v10, v10, 0x1

    move/from16 v7, v18

    const/4 v3, 0x0

    goto :goto_2

    :cond_d
    return-object v9

    .line 150
    .end local v2    # "bytes":[B
    .end local v6    # "lastFlag":I
    :cond_e
    new-instance v2, Ljava/util/NoSuchElementException;

    invoke-direct {v2}, Ljava/util/NoSuchElementException;-><init>()V

    throw v2
.end method
