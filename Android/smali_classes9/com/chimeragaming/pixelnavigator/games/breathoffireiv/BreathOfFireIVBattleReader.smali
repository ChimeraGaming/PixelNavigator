.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;
.super Ljava/lang/Object;
.source "BreathOfFireIVBattleReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBreathOfFireIVBattleReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BreathOfFireIVBattleReader.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,153:1\n1#2:154\n295#3,2:155\n11175#4:157\n11510#4,3:158\n*S KotlinDebug\n*F\n+ 1 BreathOfFireIVBattleReader.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader\n*L\n110#1:155,2\n113#1:157\n113#1:158,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\u0018\u0000 \u00192\u00020\u0001:\u0001\u0019B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u0017\u0010\u0008\u001a\u0004\u0018\u00010\t2\u0006\u0010\n\u001a\u00020\u000bH\u0000\u00a2\u0006\u0002\u0008\u000cJ\u001f\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u000f\u001a\u00020\u000b2\u0006\u0010\n\u001a\u00020\u000bH\u0000\u00a2\u0006\u0002\u0008\u0010J\"\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\u000b2\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0015H\u0002J\u0018\u0010\u0017\u001a\u00020\u00152\u0006\u0010\u0013\u001a\u00020\u000b2\u0006\u0010\u0014\u001a\u00020\u0015H\u0002J\u0018\u0010\u0018\u001a\u00020\u00152\u0006\u0010\u0013\u001a\u00020\u000b2\u0006\u0010\u0014\u001a\u00020\u0015H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "read",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;",
        "decodeParty",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePartyMember;",
        "record",
        "",
        "decodeParty$app_debug",
        "decode",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveEnemy;",
        "label",
        "decode$app_debug",
        "ascii",
        "",
        "bytes",
        "offset",
        "",
        "size",
        "u16",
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
.field public static final BATTLE_LABEL_ADDRESS:J = 0x11dff8L

.field public static final BATTLE_LABEL_SIZE:I = 0x3c

.field public static final BATTLE_LABEL_STRIDE:I = 0xa

.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader$Companion;

.field public static final ENEMY_RECORD_ADDRESS:J = 0x1c6f5cL

.field public static final ENEMY_RECORD_BLOCK_SIZE:I = 0x938

.field public static final ENEMY_RECORD_SIZE:I = 0x50

.field public static final ENEMY_RECORD_STRIDE:I = 0x1c8

.field public static final ENEMY_SLOT_COUNT:I = 0x6

.field private static final MAX_STAT:I = 0xf423f

.field public static final PARTY_RECORD_ADDRESS:J = 0x1c7a0cL

.field public static final PARTY_RECORD_BLOCK_SIZE:I = 0x414

.field public static final PARTY_RECORD_SIZE:I = 0x84

.field public static final PARTY_RECORD_STRIDE:I = 0x1c8

.field public static final PARTY_SLOT_COUNT:I = 0x3

.field private static final PLAYABLE_NAMES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader$Companion;

    .line 150
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Ryu"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Nina"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Cray"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "Ershin"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "Scias"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "Ursula"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Fou-Lu"

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->PLAYABLE_NAMES:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method private final ascii([BII)Ljava/lang/String;
    .locals 26
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I
    .param p3, "size"    # I

    .line 110
    move-object/from16 v0, p1

    move/from16 v1, p2

    add-int v2, v1, p3

    array-length v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 155
    .local v3, "$i$f$firstOrNull":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v7, 0x0

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v9, v5

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    .local v9, "it":I
    const/4 v10, 0x0

    .line 110
    .local v10, "$i$a$-firstOrNull-BreathOfFireIVBattleReader$ascii$end$1":I
    aget-byte v11, v0, v9

    if-nez v11, :cond_1

    const/4 v9, 0x1

    goto :goto_0

    :cond_1
    const/4 v9, 0x0

    .line 155
    .end local v9    # "it":I
    .end local v10    # "$i$a$-firstOrNull-BreathOfFireIVBattleReader$ascii$end$1":I
    :goto_0
    if-eqz v9, :cond_0

    goto :goto_1

    .line 156
    .end local v5    # "element$iv":Ljava/lang/Object;
    :cond_2
    move-object v5, v7

    .line 110
    .end local v2    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$firstOrNull":I
    :goto_1
    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2

    .line 111
    :cond_3
    add-int v2, v1, p3

    array-length v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 110
    :goto_2
    nop

    .line 112
    .local v2, "end":I
    if-ne v2, v1, :cond_4

    return-object v7

    .line 113
    :cond_4
    invoke-static {v0, v1, v2}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v3

    .local v3, "$this$map$iv":[B
    const/4 v4, 0x0

    .line 157
    .local v4, "$i$f$map":I
    new-instance v5, Ljava/util/ArrayList;

    array-length v9, v3

    invoke-direct {v5, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v3

    .local v9, "$this$mapTo$iv$iv":[B
    const/4 v10, 0x0

    .line 158
    .local v10, "$i$f$mapTo":I
    array-length v11, v9

    const/4 v12, 0x0

    :goto_3
    if-ge v12, v11, :cond_7

    aget-byte v13, v9, v12

    .line 159
    .local v13, "item$iv$iv":B
    move v14, v13

    .local v14, "byte":B
    const/4 v15, 0x0

    .line 114
    .local v15, "$i$a$-map-BreathOfFireIVBattleReader$ascii$1":I
    and-int/lit16 v6, v14, 0xff

    .line 115
    .local v6, "value":I
    const/16 v8, 0x20

    if-gt v8, v6, :cond_5

    const/16 v8, 0x7f

    if-ge v6, v8, :cond_5

    const/4 v8, 0x1

    goto :goto_4

    :cond_5
    const/4 v8, 0x0

    :goto_4
    if-nez v8, :cond_6

    return-object v7

    .line 116
    :cond_6
    int-to-char v6, v6

    .end local v6    # "value":I
    .end local v14    # "byte":B
    .end local v15    # "$i$a$-map-BreathOfFireIVBattleReader$ascii$1":I
    invoke-static {v6}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v6

    .line 159
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 158
    .end local v13    # "item$iv$iv":B
    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    .line 160
    :cond_7
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$mapTo$iv$iv":[B
    .end local v10    # "$i$f$mapTo":I
    check-cast v5, Ljava/util/List;

    .line 157
    nop

    .end local v3    # "$this$map$iv":[B
    .end local v4    # "$i$f$map":I
    move-object/from16 v17, v5

    check-cast v17, Ljava/lang/Iterable;

    .line 117
    const-string v3, ""

    move-object/from16 v18, v3

    check-cast v18, Ljava/lang/CharSequence;

    const/16 v24, 0x3e

    const/16 v25, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v17 .. v25}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    .line 154
    .local v4, "p0":Ljava/lang/String;
    const/4 v5, 0x0

    .local v5, "$i$f$ascii$stub_for_inlining$7":I
    const/4 v6, 0x0

    .line 117
    .local v6, "$i$a$-takeIf-BreathOfFireIVBattleReader$ascii$2":I
    move-object v8, v4

    check-cast v8, Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-lez v8, :cond_8

    const/16 v16, 0x1

    goto :goto_5

    :cond_8
    const/16 v16, 0x0

    .end local v4    # "p0":Ljava/lang/String;
    .end local v5    # "$i$f$ascii$stub_for_inlining$7":I
    .end local v6    # "$i$a$-takeIf-BreathOfFireIVBattleReader$ascii$2":I
    :goto_5
    if-eqz v16, :cond_9

    move-object v7, v3

    .line 113
    :cond_9
    return-object v7
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 121
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final u32([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 124
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    .line 125
    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    .line 124
    or-int/2addr v0, v1

    .line 126
    add-int/lit8 v1, p2, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    .line 124
    or-int/2addr v0, v1

    .line 127
    add-int/lit8 v1, p2, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    .line 124
    or-int/2addr v0, v1

    .line 127
    return v0
.end method


# virtual methods
.method public final decode$app_debug([B[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveEnemy;
    .locals 22
    .param p1, "label"    # [B
    .param p2, "record"    # [B

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "label"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "record"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    array-length v3, v1

    const/4 v4, 0x0

    const/16 v5, 0xa

    if-lt v3, v5, :cond_f

    array-length v3, v2

    const/16 v6, 0x50

    if-ge v3, v6, :cond_0

    goto/16 :goto_8

    .line 84
    :cond_0
    const/4 v3, 0x0

    aget-byte v6, v1, v3

    const/16 v7, 0xff

    and-int/2addr v6, v7

    if-eq v6, v7, :cond_e

    const/4 v6, 0x1

    aget-byte v8, v1, v6

    and-int/2addr v8, v7

    if-gt v6, v8, :cond_1

    const/4 v9, 0x7

    if-ge v8, v9, :cond_1

    move v8, v6

    goto :goto_0

    :cond_1
    move v8, v3

    :goto_0
    if-nez v8, :cond_2

    goto/16 :goto_7

    .line 85
    :cond_2
    const/4 v8, 0x2

    const/16 v9, 0x8

    invoke-direct {v0, v1, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->ascii([BII)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_3

    return-object v4

    .line 86
    .local v8, "labelName":Ljava/lang/String;
    :cond_3
    invoke-direct {v0, v2, v3, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->ascii([BII)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_4

    return-object v4

    .line 87
    .local v9, "name":Ljava/lang/String;
    :cond_4
    invoke-static {v9, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    return-object v4

    .line 88
    :cond_5
    const/16 v10, 0x14

    invoke-direct {v0, v2, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->u32([BI)I

    move-result v15

    .line 89
    .local v15, "currentHp":I
    const/16 v10, 0x38

    invoke-direct {v0, v2, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->u32([BI)I

    move-result v14

    .line 90
    .local v14, "maxHp":I
    const/16 v10, 0x18

    invoke-direct {v0, v2, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->u32([BI)I

    move-result v13

    .line 91
    .local v13, "currentAp":I
    const/16 v10, 0x3c

    invoke-direct {v0, v2, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->u32([BI)I

    move-result v12

    .line 92
    .local v12, "maxAp":I
    const v10, 0xf4240

    if-ltz v15, :cond_6

    if-ge v15, v10, :cond_6

    move v11, v6

    goto :goto_1

    :cond_6
    move v11, v3

    :goto_1
    if-eqz v11, :cond_d

    if-gt v6, v14, :cond_7

    if-ge v14, v10, :cond_7

    move v11, v6

    goto :goto_2

    :cond_7
    move v11, v3

    :goto_2
    if-eqz v11, :cond_d

    if-le v15, v14, :cond_8

    move v5, v12

    move v6, v13

    move v3, v14

    move v7, v15

    goto/16 :goto_6

    .line 93
    :cond_8
    if-ltz v13, :cond_9

    if-ge v13, v10, :cond_9

    move v11, v6

    goto :goto_3

    :cond_9
    move v11, v3

    :goto_3
    if-eqz v11, :cond_c

    if-ltz v12, :cond_a

    if-ge v12, v10, :cond_a

    move v10, v6

    goto :goto_4

    :cond_a
    move v10, v3

    :goto_4
    if-eqz v10, :cond_c

    if-le v13, v12, :cond_b

    move v5, v12

    move v6, v13

    move v3, v14

    move v7, v15

    goto :goto_5

    .line 94
    :cond_b
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveEnemy;

    .line 95
    nop

    .line 96
    aget-byte v6, v1, v6

    and-int/2addr v6, v7

    .line 97
    invoke-direct {v0, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->u16([BI)I

    move-result v5

    const/16 v7, 0x63

    invoke-static {v5, v3, v7}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    .line 98
    nop

    .line 99
    nop

    .line 100
    nop

    .line 101
    nop

    .line 102
    const/16 v5, 0x42

    invoke-direct {v0, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->u16([BI)I

    move-result v18

    .line 103
    const/16 v5, 0x44

    invoke-direct {v0, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->u16([BI)I

    move-result v19

    .line 104
    const/16 v5, 0x46

    invoke-direct {v0, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->u16([BI)I

    move-result v20

    .line 105
    const/16 v5, 0x48

    invoke-direct {v0, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->u16([BI)I

    move-result v21

    .line 94
    move-object v10, v4

    move-object v11, v9

    move v5, v12

    .end local v12    # "maxAp":I
    .local v5, "maxAp":I
    move v12, v6

    move v6, v13

    .end local v13    # "currentAp":I
    .local v6, "currentAp":I
    move v13, v3

    move v3, v14

    .end local v14    # "maxHp":I
    .local v3, "maxHp":I
    move v14, v15

    move v7, v15

    .end local v15    # "currentHp":I
    .local v7, "currentHp":I
    move v15, v3

    move/from16 v16, v6

    move/from16 v17, v5

    invoke-direct/range {v10 .. v21}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveEnemy;-><init>(Ljava/lang/String;IIIIIIIIII)V

    return-object v4

    .line 93
    .end local v3    # "maxHp":I
    .end local v5    # "maxAp":I
    .end local v6    # "currentAp":I
    .end local v7    # "currentHp":I
    .restart local v12    # "maxAp":I
    .restart local v13    # "currentAp":I
    .restart local v14    # "maxHp":I
    .restart local v15    # "currentHp":I
    :cond_c
    move v5, v12

    move v6, v13

    move v3, v14

    move v7, v15

    .end local v12    # "maxAp":I
    .end local v13    # "currentAp":I
    .end local v14    # "maxHp":I
    .end local v15    # "currentHp":I
    .restart local v3    # "maxHp":I
    .restart local v5    # "maxAp":I
    .restart local v6    # "currentAp":I
    .restart local v7    # "currentHp":I
    :goto_5
    return-object v4

    .line 92
    .end local v3    # "maxHp":I
    .end local v5    # "maxAp":I
    .end local v6    # "currentAp":I
    .end local v7    # "currentHp":I
    .restart local v12    # "maxAp":I
    .restart local v13    # "currentAp":I
    .restart local v14    # "maxHp":I
    .restart local v15    # "currentHp":I
    :cond_d
    move v5, v12

    move v6, v13

    move v3, v14

    move v7, v15

    .end local v12    # "maxAp":I
    .end local v13    # "currentAp":I
    .end local v14    # "maxHp":I
    .end local v15    # "currentHp":I
    .restart local v3    # "maxHp":I
    .restart local v5    # "maxAp":I
    .restart local v6    # "currentAp":I
    .restart local v7    # "currentHp":I
    :goto_6
    return-object v4

    .line 84
    .end local v3    # "maxHp":I
    .end local v5    # "maxAp":I
    .end local v6    # "currentAp":I
    .end local v7    # "currentHp":I
    .end local v8    # "labelName":Ljava/lang/String;
    .end local v9    # "name":Ljava/lang/String;
    :cond_e
    :goto_7
    return-object v4

    .line 79
    :cond_f
    :goto_8
    return-object v4
.end method

.method public final decodeParty$app_debug([B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePartyMember;
    .locals 8
    .param p1, "record"    # [B

    const-string v0, "record"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    array-length v0, p1

    const/16 v1, 0x84

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return-object v2

    .line 65
    :cond_0
    const/16 v0, 0x48

    const/16 v1, 0x8

    invoke-direct {p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->ascii([BII)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v2

    .line 66
    .local v0, "name":Ljava/lang/String;
    :cond_1
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->PLAYABLE_NAMES:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return-object v2

    .line 70
    :cond_2
    const/16 v1, 0x52

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->u16([BI)I

    move-result v1

    .line 71
    .local v1, "level":I
    const/16 v3, 0x5c

    invoke-direct {p0, p1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->u32([BI)I

    move-result v3

    .line 72
    .local v3, "currentHp":I
    const/16 v4, 0x80

    invoke-direct {p0, p1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->u32([BI)I

    move-result v4

    .line 73
    .local v4, "maxHp":I
    const/4 v5, 0x1

    const/4 v6, 0x0

    if-gt v5, v1, :cond_3

    const/16 v7, 0x64

    if-ge v1, v7, :cond_3

    move v7, v5

    goto :goto_0

    :cond_3
    move v7, v6

    :goto_0
    if-eqz v7, :cond_7

    if-gt v5, v4, :cond_4

    const v7, 0xf4240

    if-ge v4, v7, :cond_4

    move v7, v5

    goto :goto_1

    :cond_4
    move v7, v6

    :goto_1
    if-eqz v7, :cond_7

    if-ltz v3, :cond_5

    if-gt v3, v4, :cond_5

    goto :goto_2

    :cond_5
    move v5, v6

    :goto_2
    if-nez v5, :cond_6

    goto :goto_3

    .line 74
    :cond_6
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePartyMember;

    invoke-direct {v2, v0, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePartyMember;-><init>(Ljava/lang/String;III)V

    return-object v2

    .line 73
    :cond_7
    :goto_3
    return-object v2
.end method

.method public final read()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;
    .locals 1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->read(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;
    return-object v0
.end method
