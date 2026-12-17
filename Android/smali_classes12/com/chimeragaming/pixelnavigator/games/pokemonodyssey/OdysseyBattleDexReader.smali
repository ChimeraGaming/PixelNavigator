.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;
.super Ljava/lang/Object;
.source "OdysseyBattleDexReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nOdysseyBattleDexReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 OdysseyBattleDexReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,56:1\n1611#2,9:57\n1863#2:66\n1864#2:68\n1620#2:69\n1#3:67\n1#3:70\n*S KotlinDebug\n*F\n+ 1 OdysseyBattleDexReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader\n*L\n19#1:57,9\n19#1:66\n19#1:68\n19#1:69\n19#1:67\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0018\u0000 \u00102\u00020\u0001:\u0001\u0010B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\nJ\u000e\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0008\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "saveBlock2",
        "",
        "Ljava/lang/Long;",
        "read",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleOpponent;",
        "isCaught",
        "",
        "species",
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
.field private static final BATTLE_MONS:J = 0x2023be4L

.field private static final BATTLE_MON_SIZE:I = 0x58

.field private static final CAUGHT_FLAGS_OFFSET:J = 0xb20L

.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader$Companion;

.field private static final SAVE_BLOCK_2_POINTER:J = 0x300500cL


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private saveBlock2:Ljava/lang/Long;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method


# virtual methods
.method public final isCaught(I)Z
    .locals 9
    .param p1, "species"    # I

    .line 35
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;->saveBlock2:Ljava/lang/Long;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v2, 0x300500c

    const/4 v4, 0x4

    invoke-virtual {v0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .local v0, "it":[B
    const/4 v3, 0x0

    .line 36
    .local v3, "$i$a$-let-OdysseyBattleDexReader$isCaught$block$1":I
    array-length v5, v0

    if-ge v5, v4, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReaderKt;->access$u32([BI)J

    move-result-wide v4

    const-wide v6, 0xffffffffL

    and-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    .line 70
    .local v4, "pointer":J
    const/4 v6, 0x0

    .line 36
    .local v6, "$i$a$-also-OdysseyBattleDexReader$isCaught$block$1$1":I
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    iput-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;->saveBlock2:Ljava/lang/Long;

    .line 35
    .end local v0    # "it":[B
    .end local v3    # "$i$a$-let-OdysseyBattleDexReader$isCaught$block$1":I
    .end local v4    # "pointer":J
    .end local v6    # "$i$a$-also-OdysseyBattleDexReader$isCaught$block$1$1":I
    :goto_0
    nop

    :cond_2
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 38
    .local v2, "block":J
    :goto_1
    add-int/lit8 v0, p1, -0x1

    .line 39
    .local v0, "bit":I
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v5, 0xb20

    add-long/2addr v5, v2

    div-int/lit8 v7, v0, 0x8

    int-to-long v7, v7

    add-long/2addr v5, v7

    const/4 v7, 0x1

    invoke-virtual {v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-static {v4}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    .line 40
    .local v4, "value":I
    rem-int/lit8 v5, v0, 0x8

    shl-int v5, v7, v5

    and-int/2addr v5, v4

    if-eqz v5, :cond_3

    move v1, v7

    :cond_3
    return v1

    .line 39
    .end local v4    # "value":I
    :cond_4
    return v1

    .line 37
    .end local v0    # "bit":I
    .end local v2    # "block":J
    :cond_5
    return v1
.end method

.method public final read()Ljava/util/List;
    .locals 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleOpponent;",
            ">;"
        }
    .end annotation

    .line 18
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v2, 0x2023be4

    const/16 v4, 0x160

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-nez v1, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 19
    .local v1, "bytes":[B
    :cond_0
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Integer;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v2, v5

    const/4 v4, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 57
    .local v4, "$i$f$mapNotNull":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v2

    .local v7, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 65
    .local v8, "$i$f$mapNotNullTo":I
    move-object v9, v7

    .local v9, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 66
    .local v10, "$i$f$forEach":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v13, v12

    .local v13, "element$iv$iv":Ljava/lang/Object;
    const/4 v14, 0x0

    .line 65
    .local v14, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object v15, v13

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v15

    .local v15, "battler":I
    const/16 v16, 0x0

    .line 20
    .local v16, "$i$a$-mapNotNull-OdysseyBattleDexReader$read$1":I
    mul-int/lit8 v5, v15, 0x58

    .line 21
    .local v5, "offset":I
    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReaderKt;->access$u16([BI)I

    move-result v3

    .line 22
    .local v3, "species":I
    move-object/from16 v23, v2

    .end local v2    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v23, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    add-int/lit8 v2, v5, 0x2c

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReaderKt;->access$u16([BI)I

    move-result v2

    .line 23
    .local v2, "maxHp":I
    move/from16 v24, v4

    const/4 v4, 0x1

    .end local v4    # "$i$f$mapNotNull":I
    .local v24, "$i$f$mapNotNull":I
    if-gt v4, v3, :cond_1

    const/16 v4, 0x401

    if-ge v3, v4, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_3

    if-nez v2, :cond_2

    move/from16 v25, v2

    move/from16 v27, v5

    move-object/from16 v26, v7

    goto :goto_2

    .line 24
    :cond_2
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleOpponent;

    .line 25
    nop

    .line 26
    add-int/lit8 v17, v5, 0x15

    move/from16 v25, v2

    .end local v2    # "maxHp":I
    .local v25, "maxHp":I
    aget-byte v2, v1, v17

    and-int/lit16 v2, v2, 0xff

    .line 27
    add-int/lit8 v17, v5, 0x16

    move-object/from16 v26, v7

    .end local v7    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .local v26, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    aget-byte v7, v1, v17

    and-int/lit16 v7, v7, 0xff

    .line 28
    add-int/lit8 v17, v5, 0x2a

    move/from16 v27, v5

    .end local v5    # "offset":I
    .local v27, "offset":I
    aget-byte v5, v1, v17

    and-int/lit16 v5, v5, 0xff

    .line 29
    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;->isCaught(I)Z

    move-result v22

    .line 24
    move-object/from16 v17, v4

    move/from16 v18, v3

    move/from16 v19, v2

    move/from16 v20, v7

    move/from16 v21, v5

    invoke-direct/range {v17 .. v22}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleOpponent;-><init>(IIIIZ)V

    .line 30
    goto :goto_3

    .line 23
    .end local v25    # "maxHp":I
    .end local v26    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v27    # "offset":I
    .restart local v2    # "maxHp":I
    .restart local v5    # "offset":I
    .restart local v7    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    :cond_3
    move/from16 v25, v2

    move/from16 v27, v5

    move-object/from16 v26, v7

    .end local v2    # "maxHp":I
    .end local v5    # "offset":I
    .end local v7    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v25    # "maxHp":I
    .restart local v26    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v27    # "offset":I
    :goto_2
    const/4 v4, 0x0

    .line 65
    .end local v3    # "species":I
    .end local v15    # "battler":I
    .end local v16    # "$i$a$-mapNotNull-OdysseyBattleDexReader$read$1":I
    .end local v25    # "maxHp":I
    .end local v27    # "offset":I
    :goto_3
    if-eqz v4, :cond_4

    move-object v2, v4

    .line 67
    .local v2, "it$iv$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 65
    .local v3, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v6, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 66
    .end local v2    # "it$iv$iv":Ljava/lang/Object;
    .end local v3    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v13    # "element$iv$iv":Ljava/lang/Object;
    .end local v14    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_4
    move-object/from16 v2, v23

    move/from16 v4, v24

    move-object/from16 v7, v26

    const/4 v3, 0x1

    const/4 v5, 0x0

    .end local v12    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_0

    .line 68
    .end local v23    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v24    # "$i$f$mapNotNull":I
    .end local v26    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .local v2, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$f$mapNotNull":I
    .restart local v7    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    :cond_5
    move-object/from16 v23, v2

    .line 69
    .end local v2    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v9    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$forEach":I
    .restart local v23    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapNotNullTo":I
    move-object v2, v6

    check-cast v2, Ljava/util/List;

    .line 57
    nop

    .line 19
    .end local v4    # "$i$f$mapNotNull":I
    .end local v23    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    return-object v2
.end method
