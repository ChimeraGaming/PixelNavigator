.class public final Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;
.super Ljava/lang/Object;
.source "CastlevaniaCotmMemoryReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCastlevaniaCotmMemoryReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CastlevaniaCotmMemoryReader.kt\ncom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,94:1\n1#2:95\n295#3,2:96\n2341#3,14:98\n*S KotlinDebug\n*F\n+ 1 CastlevaniaCotmMemoryReader.kt\ncom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader\n*L\n64#1:96,2\n65#1:98,14\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\u0005\n\u0002\u0008\u0004\u0018\u0000 \u00152\u00020\u0001:\u0001\u0015B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\r\u0010\t\u001a\u0004\u0018\u00010\n\u00a2\u0006\u0002\u0010\u000bJ\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rJ\u001e\u0010\u000e\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u00072\u0006\u0010\u000f\u001a\u00020\u0010H\u0002J\u000c\u0010\u0011\u001a\u00020\u0008*\u00020\u0012H\u0002J\u0014\u0010\u0013\u001a\u00020\u0008*\u00020\u00102\u0006\u0010\u0014\u001a\u00020\u0008H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0006\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "lastNathan",
        "Lkotlin/Pair;",
        "",
        "headerMatches",
        "",
        "()Ljava/lang/Boolean;",
        "read",
        "Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmState;",
        "findNathan",
        "oam",
        "",
        "u8",
        "",
        "u16",
        "offset",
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
.field private static final AREA_NAMES:[Ljava/lang/String;

.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader$Companion;

.field private static final GAMEPLAY:I = 0x6

.field private static final GAME_STATE:J = 0x20045d8L

.field private static final LOCATION:J = 0x20253fcL

.field private static final OAM:J = 0x7000000L

.field private static final OAM_COUNT:I = 0x80

.field private static final OAM_ENTRY_SIZE:I = 0x8

.field private static final OAM_SIZE:I = 0x400

.field private static final ROM_HEADER:J = 0x80000a0L


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private lastNathan:Lkotlin/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader$Companion;

    .line 78
    nop

    .line 79
    const/16 v0, 0xf

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Sealed Room"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Catacomb"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Abyss Stairway"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "Audience Room"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "Triumph Hallway"

    aput-object v2, v0, v1

    .line 80
    const-string v1, "Machine Tower"

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 79
    nop

    .line 80
    const-string v1, "Eternal Corridor"

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 79
    nop

    .line 80
    const-string v1, "Chapel Tower"

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 79
    nop

    .line 80
    const-string v1, "Underground Warehouse"

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 79
    nop

    .line 81
    const-string v1, "Underground Gallery"

    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 79
    nop

    .line 81
    const-string v1, "Underground Waterway"

    const/16 v2, 0xa

    aput-object v1, v0, v2

    .line 79
    nop

    .line 81
    const-string v1, "Outer Wall"

    const/16 v2, 0xb

    aput-object v1, v0, v2

    .line 79
    nop

    .line 81
    const-string v1, "Observation Tower"

    const/16 v2, 0xc

    aput-object v1, v0, v2

    .line 79
    nop

    .line 82
    const-string v1, "Ceremonial Room"

    const/16 v2, 0xd

    aput-object v1, v0, v2

    .line 79
    nop

    .line 82
    const-string v1, "Battle Arena"

    const/16 v2, 0xe

    aput-object v1, v0, v2

    .line 79
    nop

    .line 78
    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->AREA_NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method public static final synthetic access$getAREA_NAMES$cp()[Ljava/lang/String;
    .locals 1

    .line 13
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->AREA_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method private final findNathan([B)Lkotlin/Pair;
    .locals 21
    .param p1, "oam"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 47
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 48
    .local v2, "candidates":Ljava/util/List;
    const/4 v3, 0x0

    .local v3, "index":I
    :goto_0
    const/16 v4, 0x80

    if-ge v3, v4, :cond_8

    .line 49
    mul-int/lit8 v4, v3, 0x8

    .line 50
    .local v4, "offset":I
    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->u16([BI)I

    move-result v7

    .line 51
    .local v7, "attr0":I
    add-int/lit8 v8, v4, 0x2

    invoke-direct {v0, v1, v8}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->u16([BI)I

    move-result v8

    .line 52
    .local v8, "attr1":I
    add-int/lit8 v9, v4, 0x4

    invoke-direct {v0, v1, v9}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->u16([BI)I

    move-result v9

    .line 53
    .local v9, "attr2":I
    and-int/lit16 v10, v7, 0x200

    if-nez v10, :cond_7

    .line 54
    ushr-int/lit8 v10, v7, 0xe

    and-int/lit8 v10, v10, 0x3

    .line 55
    .local v10, "shape":I
    ushr-int/lit8 v11, v8, 0xe

    and-int/lit8 v11, v11, 0x3

    .line 56
    .local v11, "size":I
    ushr-int/lit8 v12, v9, 0xc

    and-int/lit8 v12, v12, 0xf

    .line 57
    .local v12, "palette":I
    const/4 v13, 0x2

    if-ne v10, v13, :cond_6

    if-ne v11, v13, :cond_6

    if-eqz v12, :cond_0

    goto/16 :goto_5

    .line 58
    :cond_0
    and-int/lit16 v13, v8, 0x1ff

    .line 59
    .local v13, "rawX":I
    and-int/lit16 v14, v7, 0xff

    .line 60
    .local v14, "rawY":I
    const/16 v15, 0x100

    if-lt v13, v15, :cond_1

    add-int/lit16 v15, v13, -0x200

    goto :goto_1

    :cond_1
    move v15, v13

    .line 61
    .local v15, "x":I
    :goto_1
    const/16 v5, 0xa0

    if-lt v14, v5, :cond_2

    add-int/lit16 v6, v14, -0x100

    goto :goto_2

    :cond_2
    move v6, v14

    .line 62
    .local v6, "y":I
    :goto_2
    const/16 v5, -0x10

    if-gt v5, v15, :cond_3

    const/16 v5, 0xf0

    if-ge v15, v5, :cond_3

    const/4 v5, 0x1

    goto :goto_3

    :cond_3
    const/4 v5, 0x0

    :goto_3
    if-eqz v5, :cond_5

    const/16 v5, -0x20

    if-gt v5, v6, :cond_4

    const/16 v5, 0xa0

    if-ge v6, v5, :cond_4

    const/4 v5, 0x1

    goto :goto_4

    :cond_4
    const/4 v5, 0x0

    :goto_4
    if-eqz v5, :cond_5

    move-object v5, v2

    check-cast v5, Ljava/util/Collection;

    new-instance v1, Lkotlin/Triple;

    move/from16 v18, v4

    .end local v4    # "offset":I
    .local v18, "offset":I
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move/from16 v19, v7

    .end local v7    # "attr0":I
    .local v19, "attr0":I
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    move/from16 v20, v8

    .end local v8    # "attr1":I
    .local v20, "attr1":I
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {v1, v4, v7, v8}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v5, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .end local v18    # "offset":I
    .end local v19    # "attr0":I
    .end local v20    # "attr1":I
    .restart local v4    # "offset":I
    .restart local v7    # "attr0":I
    .restart local v8    # "attr1":I
    :cond_5
    move/from16 v18, v4

    move/from16 v19, v7

    move/from16 v20, v8

    .end local v4    # "offset":I
    .end local v7    # "attr0":I
    .end local v8    # "attr1":I
    .restart local v18    # "offset":I
    .restart local v19    # "attr0":I
    .restart local v20    # "attr1":I
    goto :goto_5

    .line 57
    .end local v6    # "y":I
    .end local v13    # "rawX":I
    .end local v14    # "rawY":I
    .end local v15    # "x":I
    .end local v18    # "offset":I
    .end local v19    # "attr0":I
    .end local v20    # "attr1":I
    .restart local v4    # "offset":I
    .restart local v7    # "attr0":I
    .restart local v8    # "attr1":I
    :cond_6
    move/from16 v18, v4

    move/from16 v19, v7

    move/from16 v20, v8

    .end local v4    # "offset":I
    .end local v7    # "attr0":I
    .end local v8    # "attr1":I
    .restart local v18    # "offset":I
    .restart local v19    # "attr0":I
    .restart local v20    # "attr1":I
    goto :goto_5

    .line 53
    .end local v10    # "shape":I
    .end local v11    # "size":I
    .end local v12    # "palette":I
    .end local v18    # "offset":I
    .end local v19    # "attr0":I
    .end local v20    # "attr1":I
    .restart local v4    # "offset":I
    .restart local v7    # "attr0":I
    .restart local v8    # "attr1":I
    :cond_7
    move/from16 v18, v4

    move/from16 v19, v7

    move/from16 v20, v8

    .line 48
    .end local v4    # "offset":I
    .end local v7    # "attr0":I
    .end local v8    # "attr1":I
    .end local v9    # "attr2":I
    :goto_5
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v1, p1

    goto/16 :goto_0

    .line 64
    .end local v3    # "index":I
    :cond_8
    move-object v1, v2

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 96
    .local v3, "$i$f$firstOrNull":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_9
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v7, v5

    check-cast v7, Lkotlin/Triple;

    .local v7, "it":Lkotlin/Triple;
    const/4 v8, 0x0

    .line 64
    .local v8, "$i$a$-firstOrNull-CastlevaniaCotmMemoryReader$findNathan$selected$1":I
    invoke-virtual {v7}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    if-nez v9, :cond_a

    const/4 v7, 0x1

    goto :goto_6

    :cond_a
    const/4 v7, 0x0

    .line 96
    .end local v7    # "it":Lkotlin/Triple;
    .end local v8    # "$i$a$-firstOrNull-CastlevaniaCotmMemoryReader$findNathan$selected$1":I
    :goto_6
    if-eqz v7, :cond_9

    goto :goto_7

    .line 97
    .end local v5    # "element$iv":Ljava/lang/Object;
    :cond_b
    move-object v5, v6

    .line 64
    .end local v1    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$firstOrNull":I
    :goto_7
    check-cast v5, Lkotlin/Triple;

    if-nez v5, :cond_11

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->lastNathan:Lkotlin/Pair;

    if-eqz v1, :cond_10

    .local v1, "previous":Lkotlin/Pair;
    const/4 v3, 0x0

    .line 65
    .local v3, "$i$a$-let-CastlevaniaCotmMemoryReader$findNathan$selected$2":I
    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$minByOrNull$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 98
    .local v5, "$i$f$minByOrNull":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    .line 99
    .local v7, "iterator$iv":Ljava/util/Iterator;
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_c

    move-object v8, v6

    goto/16 :goto_8

    .line 100
    :cond_c
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 101
    .local v8, "minElem$iv":Ljava/lang/Object;
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_d

    goto/16 :goto_8

    .line 102
    :cond_d
    move-object v9, v8

    check-cast v9, Lkotlin/Triple;

    const/4 v10, 0x0

    .line 65
    .local v10, "$i$a$-minByOrNull-CastlevaniaCotmMemoryReader$findNathan$selected$2$1":I
    invoke-virtual {v9}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .local v11, "x":I
    invoke-virtual {v9}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    .line 66
    .local v9, "y":I
    invoke-virtual {v1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    sub-int v12, v11, v12

    .line 67
    .local v12, "dx":I
    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    sub-int v13, v9, v13

    .line 68
    .local v13, "dy":I
    mul-int v14, v12, v12

    mul-int v15, v13, v13

    add-int/2addr v14, v15

    .line 102
    .end local v9    # "y":I
    .end local v10    # "$i$a$-minByOrNull-CastlevaniaCotmMemoryReader$findNathan$selected$2$1":I
    .end local v11    # "x":I
    .end local v12    # "dx":I
    .end local v13    # "dy":I
    move v9, v14

    .line 104
    .local v9, "minValue$iv":I
    :cond_e
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 105
    .local v10, "e$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lkotlin/Triple;

    const/4 v12, 0x0

    .line 65
    .local v12, "$i$a$-minByOrNull-CastlevaniaCotmMemoryReader$findNathan$selected$2$1":I
    invoke-virtual {v11}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    .local v13, "x":I
    invoke-virtual {v11}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .line 66
    .local v11, "y":I
    invoke-virtual {v1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->intValue()I

    move-result v14

    sub-int v14, v13, v14

    .line 67
    .local v14, "dx":I
    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v15

    sub-int v15, v11, v15

    .line 68
    .local v15, "dy":I
    mul-int v16, v14, v14

    mul-int v17, v15, v15

    add-int v16, v16, v17

    .line 105
    .end local v11    # "y":I
    .end local v12    # "$i$a$-minByOrNull-CastlevaniaCotmMemoryReader$findNathan$selected$2$1":I
    .end local v13    # "x":I
    .end local v14    # "dx":I
    .end local v15    # "dy":I
    move/from16 v11, v16

    .line 106
    .local v11, "v$iv":I
    if-le v9, v11, :cond_f

    .line 107
    move-object v8, v10

    .line 108
    move v9, v11

    .line 110
    .end local v10    # "e$iv":Ljava/lang/Object;
    .end local v11    # "v$iv":I
    :cond_f
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_e

    .line 111
    nop

    .end local v4    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$minByOrNull":I
    .end local v7    # "iterator$iv":Ljava/util/Iterator;
    .end local v8    # "minElem$iv":Ljava/lang/Object;
    .end local v9    # "minValue$iv":I
    :goto_8
    check-cast v8, Lkotlin/Triple;

    .line 69
    nop

    .line 64
    .end local v1    # "previous":Lkotlin/Pair;
    .end local v3    # "$i$a$-let-CastlevaniaCotmMemoryReader$findNathan$selected$2":I
    move-object v5, v8

    goto :goto_9

    :cond_10
    move-object v5, v6

    :goto_9
    if-nez v5, :cond_11

    .line 70
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lkotlin/Triple;

    .line 64
    :cond_11
    move-object v1, v5

    .line 71
    .local v1, "selected":Lkotlin/Triple;
    if-eqz v1, :cond_12

    .line 95
    const/4 v3, 0x0

    .line 71
    .local v3, "$i$a$-let-CastlevaniaCotmMemoryReader$findNathan$1":I
    invoke-virtual {v1}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .local v4, "x":I
    invoke-virtual {v1}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .local v5, "y":I
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    move-object v7, v6

    .line 95
    .local v7, "it":Lkotlin/Pair;
    const/4 v8, 0x0

    .line 71
    .local v8, "$i$a$-also-CastlevaniaCotmMemoryReader$findNathan$1$1":I
    iput-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->lastNathan:Lkotlin/Pair;

    .end local v3    # "$i$a$-let-CastlevaniaCotmMemoryReader$findNathan$1":I
    .end local v4    # "x":I
    .end local v5    # "y":I
    .end local v7    # "it":Lkotlin/Pair;
    .end local v8    # "$i$a$-also-CastlevaniaCotmMemoryReader$findNathan$1$1":I
    :cond_12
    return-object v6
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "$this$u16"    # [B
    .param p2, "offset"    # I

    .line 75
    aget-byte v0, p1, p2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->u8(B)I

    move-result v0

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->u8(B)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final u8(B)I
    .locals 1
    .param p1, "$this$u8"    # B

    .line 74
    and-int/lit16 v0, p1, 0xff

    return v0
.end method


# virtual methods
.method public final headerMatches()Ljava/lang/Boolean;
    .locals 6

    .line 17
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x80000a0

    const/16 v3, 0x1e

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 18
    .local v0, "header":[B
    :cond_0
    const/4 v1, 0x0

    const/16 v2, 0xc

    invoke-static {v0, v1, v2}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v3

    sget-object v4, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v3, v5

    .line 19
    .local v3, "title":Ljava/lang/String;
    const/16 v4, 0x10

    invoke-static {v0, v2, v4}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v2

    sget-object v4, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v2, v5

    .line 20
    .local v2, "code":Ljava/lang/String;
    const-string v4, "DRACULA AGB1"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "AAME"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/16 v4, 0x12

    aget-byte v4, v0, v4

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->u8(B)I

    move-result v4

    const/16 v5, 0x96

    if-ne v4, v5, :cond_1

    const/4 v1, 0x1

    :cond_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1
.end method

.method public final read()Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmState;
    .locals 11

    .line 24
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v1, 0x3

    new-array v1, v1, [Lkotlin/Pair;

    const-wide/32 v2, 0x20045d8

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/4 v7, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v6, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v8, 0x0

    aput-object v2, v1, v8

    const-wide/32 v2, 0x20253fc

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v9, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v1, v7

    const-wide/32 v3, 0x7000000

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    const/16 v3, 0x400

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v10, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const/4 v4, 0x2

    const/4 v5, 0x0

    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    .line 25
    .local v0, "reads":Ljava/util/Map;
    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-eqz v1, :cond_0

    invoke-static {v1}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->u8(B)I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_0

    move v1, v7

    goto :goto_0

    :cond_0
    move v1, v8

    :goto_0
    const/4 v2, 0x0

    if-nez v1, :cond_1

    return-object v2

    .line 26
    :cond_1
    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-nez v1, :cond_2

    return-object v2

    .line 27
    .local v1, "location":[B
    :cond_2
    aget-byte v3, v1, v8

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->u8(B)I

    move-result v3

    .line 28
    .local v3, "area":I
    aget-byte v4, v1, v7

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->u8(B)I

    move-result v4

    .line 29
    .local v4, "room":I
    if-ltz v3, :cond_3

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->AREA_NAMES:[Ljava/lang/String;

    array-length v5, v5

    if-ge v3, v5, :cond_3

    goto :goto_1

    :cond_3
    move v7, v8

    :goto_1
    if-nez v7, :cond_4

    return-object v2

    .line 30
    :cond_4
    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-eqz v5, :cond_5

    .line 95
    .local v5, "p0":[B
    const/4 v6, 0x0

    .local v6, "$i$f$read$stub_for_inlining":I
    const/4 v7, 0x0

    .line 30
    .local v7, "$i$a$-let-CastlevaniaCotmMemoryReader$read$playerOam$1":I
    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmMemoryReader;->findNathan([B)Lkotlin/Pair;

    move-result-object v5

    .end local v5    # "p0":[B
    .end local v6    # "$i$f$read$stub_for_inlining":I
    .end local v7    # "$i$a$-let-CastlevaniaCotmMemoryReader$read$playerOam$1":I
    goto :goto_2

    :cond_5
    move-object v5, v2

    .line 31
    .local v5, "playerOam":Lkotlin/Pair;
    :goto_2
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmState;

    .line 32
    nop

    .line 33
    nop

    .line 34
    if-eqz v5, :cond_6

    invoke-virtual {v5}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    goto :goto_3

    :cond_6
    move-object v7, v2

    .line 35
    :goto_3
    if-eqz v5, :cond_7

    invoke-virtual {v5}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 31
    :cond_7
    invoke-direct {v6, v3, v4, v7, v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmState;-><init>(IILjava/lang/Integer;Ljava/lang/Integer;)V

    return-object v6
.end method
