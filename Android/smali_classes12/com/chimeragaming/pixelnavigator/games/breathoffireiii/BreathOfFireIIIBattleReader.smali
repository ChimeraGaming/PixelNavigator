.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;
.super Ljava/lang/Object;
.source "BreathOfFireIIIBattleReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBreathOfFireIIIBattleReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BreathOfFireIIIBattleReader.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,120:1\n13437#2,2:121\n13437#2,2:123\n11175#2:157\n11510#2,3:158\n1611#3,9:125\n1863#3:134\n1864#3:137\n1620#3:138\n774#3:139\n865#3,2:140\n1611#3,9:142\n1863#3:151\n1864#3:153\n1620#3:154\n295#3,2:155\n1#4:135\n1#4:136\n1#4:152\n*S KotlinDebug\n*F\n+ 1 BreathOfFireIIIBattleReader.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader\n*L\n37#1:121,2\n38#1:123,2\n93#1:157\n93#1:158,3\n41#1:125,9\n41#1:134\n41#1:137\n41#1:138\n44#1:139\n44#1:140,2\n46#1:142,9\n46#1:151\n46#1:153\n46#1:154\n87#1:155,2\n41#1:136\n46#1:152\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u0018\u0000 \u00172\u00020\u0001:\u0001\u0017B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u001f\u0010\u0008\u001a\u0004\u0018\u00010\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0000\u00a2\u0006\u0002\u0008\u000eJ\u001f\u0010\u000f\u001a\u0004\u0018\u00010\u00102\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0000\u00a2\u0006\u0002\u0008\u0011J\"\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u0014\u001a\u00020\u000b2\u0006\u0010\u0015\u001a\u00020\u000bH\u0002J\u0018\u0010\u0016\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u0014\u001a\u00020\u000bH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "read",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;",
        "decodeEnemy",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;",
        "slot",
        "",
        "bytes",
        "",
        "decodeEnemy$app_debug",
        "decodeParty",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILivePartyMember;",
        "decodeParty$app_debug",
        "asciiName",
        "",
        "offset",
        "length",
        "u16",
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
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader$Companion;

.field public static final ENEMY_RECORD_SIZE:I = 0x68

.field private static final ENEMY_SLOT_ADDRESSES:[J

.field private static final MAX_STAT:I = 0x270f

.field public static final PARTY_RECORD_SIZE:I = 0x60

.field private static final PARTY_SLOT_ADDRESSES:[J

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
    .locals 5

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader$Companion;

    .line 107
    nop

    .line 108
    nop

    .line 109
    nop

    .line 108
    nop

    .line 110
    nop

    .line 108
    nop

    .line 111
    const/4 v0, 0x4

    new-array v1, v0, [J

    fill-array-data v1, :array_0

    .line 108
    nop

    .line 107
    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->ENEMY_SLOT_ADDRESSES:[J

    .line 113
    const/4 v1, 0x3

    new-array v2, v1, [J

    fill-array-data v2, :array_1

    sput-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->PARTY_SLOT_ADDRESSES:[J

    .line 117
    const/4 v2, 0x7

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "Ryu"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "Nina"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-string v4, "Garr"

    aput-object v4, v2, v3

    const-string v3, "Teepo"

    aput-object v3, v2, v1

    const-string v1, "Rei"

    aput-object v1, v2, v0

    const/4 v0, 0x5

    const-string v1, "Momo"

    aput-object v1, v2, v0

    const/4 v0, 0x6

    const-string v1, "Peco"

    aput-object v1, v2, v0

    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->PLAYABLE_NAMES:Ljava/util/Set;

    return-void

    :array_0
    .array-data 8
        0x1eb6a4
        0x1eb7bc
        0x1eb8d4
        0x1eb9ec
    .end array-data

    :array_1
    .array-data 8
        0x145f04
        0x146044
        0x146184
    .end array-data
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 32
    return-void
.end method

.method public static final synthetic access$getENEMY_SLOT_ADDRESSES$cp()[J
    .locals 1

    .line 32
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->ENEMY_SLOT_ADDRESSES:[J

    return-object v0
.end method

.method public static final synthetic access$getPARTY_SLOT_ADDRESSES$cp()[J
    .locals 1

    .line 32
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->PARTY_SLOT_ADDRESSES:[J

    return-object v0
.end method

.method private final asciiName([BII)Ljava/lang/String;
    .locals 18
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .line 87
    move-object/from16 v0, p1

    move/from16 v1, p2

    add-int v2, v1, p3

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

    .line 87
    .local v10, "$i$a$-firstOrNull-BreathOfFireIIIBattleReader$asciiName$end$1":I
    aget-byte v11, v0, v9

    if-nez v11, :cond_1

    const/4 v9, 0x1

    goto :goto_0

    :cond_1
    const/4 v9, 0x0

    .line 155
    .end local v9    # "it":I
    .end local v10    # "$i$a$-firstOrNull-BreathOfFireIIIBattleReader$asciiName$end$1":I
    :goto_0
    if-eqz v9, :cond_0

    goto :goto_1

    .line 156
    .end local v5    # "element$iv":Ljava/lang/Object;
    :cond_2
    move-object v5, v7

    .line 87
    .end local v2    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$firstOrNull":I
    :goto_1
    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2

    :cond_3
    add-int v2, v1, p3

    .line 88
    .local v2, "end":I
    :goto_2
    if-ne v2, v1, :cond_4

    return-object v7

    .line 89
    :cond_4
    invoke-static {v0, v1, v2}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v3

    .line 93
    .local v3, "nameBytes":[B
    move-object v4, v3

    .local v4, "$this$map$iv":[B
    const/4 v5, 0x0

    .line 157
    .local v5, "$i$f$map":I
    new-instance v9, Ljava/util/ArrayList;

    array-length v10, v4

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v9, Ljava/util/Collection;

    .local v9, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v4

    .local v10, "$this$mapTo$iv$iv":[B
    const/4 v11, 0x0

    .line 158
    .local v11, "$i$f$mapTo":I
    array-length v12, v10

    const/4 v13, 0x0

    :goto_3
    if-ge v13, v12, :cond_8

    aget-byte v14, v10, v13

    .line 159
    .local v14, "item$iv$iv":B
    move v15, v14

    .local v15, "byte":B
    const/16 v16, 0x0

    .line 94
    .local v16, "$i$a$-map-BreathOfFireIIIBattleReader$asciiName$normalized$1":I
    and-int/lit16 v6, v15, 0xff

    .line 95
    .local v6, "value":I
    const/16 v8, 0x20

    const/16 v7, 0xff

    if-ne v6, v7, :cond_5

    goto :goto_5

    .line 96
    :cond_5
    if-gt v8, v6, :cond_6

    const/16 v7, 0x7f

    if-ge v6, v7, :cond_6

    const/4 v7, 0x1

    goto :goto_4

    :cond_6
    const/4 v7, 0x0

    :goto_4
    if-eqz v7, :cond_7

    int-to-char v8, v6

    .line 98
    .end local v6    # "value":I
    :goto_5
    nop

    .end local v15    # "byte":B
    .end local v16    # "$i$a$-map-BreathOfFireIIIBattleReader$asciiName$normalized$1":I
    invoke-static {v8}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v6

    .line 159
    invoke-interface {v9, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 158
    .end local v14    # "item$iv$iv":B
    add-int/lit8 v13, v13, 0x1

    const/4 v7, 0x0

    goto :goto_3

    .line 97
    .restart local v6    # "value":I
    .restart local v14    # "item$iv$iv":B
    .restart local v15    # "byte":B
    .restart local v16    # "$i$a$-map-BreathOfFireIIIBattleReader$asciiName$normalized$1":I
    :cond_7
    const/4 v7, 0x0

    return-object v7

    .line 160
    .end local v6    # "value":I
    .end local v14    # "item$iv$iv":B
    .end local v15    # "byte":B
    .end local v16    # "$i$a$-map-BreathOfFireIIIBattleReader$asciiName$normalized$1":I
    :cond_8
    nop

    .end local v9    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$mapTo$iv$iv":[B
    .end local v11    # "$i$f$mapTo":I
    move-object v6, v9

    check-cast v6, Ljava/util/List;

    .line 157
    nop

    .end local v4    # "$this$map$iv":[B
    .end local v5    # "$i$f$map":I
    move-object v8, v6

    check-cast v8, Ljava/lang/Iterable;

    .line 99
    const-string v4, ""

    move-object v9, v4

    check-cast v9, Ljava/lang/CharSequence;

    const/16 v15, 0x3e

    const/16 v16, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v16}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 93
    nop

    .line 100
    .local v4, "normalized":Ljava/lang/String;
    move-object v5, v4

    .line 135
    .local v5, "it":Ljava/lang/String;
    const/4 v6, 0x0

    .line 100
    .local v6, "$i$a$-takeIf-BreathOfFireIIIBattleReader$asciiName$1":I
    move-object v8, v5

    check-cast v8, Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-lez v8, :cond_9

    const/16 v17, 0x1

    goto :goto_6

    :cond_9
    const/16 v17, 0x0

    .end local v5    # "it":Ljava/lang/String;
    .end local v6    # "$i$a$-takeIf-BreathOfFireIIIBattleReader$asciiName$1":I
    :goto_6
    if-eqz v17, :cond_a

    move-object v7, v4

    :cond_a
    return-object v7
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 104
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method


# virtual methods
.method public final decodeEnemy$app_debug(I[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;
    .locals 19
    .param p1, "slot"    # I
    .param p2, "bytes"    # [B

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const-string v2, "bytes"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    array-length v2, v1

    const/16 v3, 0x68

    const/4 v4, 0x0

    if-ge v2, v3, :cond_0

    return-object v4

    .line 55
    :cond_0
    const/16 v2, 0x8

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->asciiName([BII)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_1

    return-object v4

    .line 56
    .local v7, "name":Ljava/lang/String;
    :cond_1
    const/16 v2, 0x20

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->u16([BI)I

    move-result v2

    .line 57
    .local v2, "currentHp":I
    const/16 v5, 0x2c

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->u16([BI)I

    move-result v15

    .line 58
    .local v15, "maxHp":I
    const/16 v5, 0x270f

    if-gt v2, v5, :cond_4

    const/4 v5, 0x1

    if-gt v5, v15, :cond_2

    const/16 v6, 0x2710

    if-ge v15, v6, :cond_2

    move v3, v5

    :cond_2
    if-eqz v3, :cond_4

    if-le v2, v15, :cond_3

    move/from16 v18, v15

    goto :goto_0

    .line 59
    :cond_3
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;

    .line 60
    nop

    .line 61
    nop

    .line 62
    nop

    .line 63
    nop

    .line 64
    const/16 v4, 0x22

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->u16([BI)I

    move-result v10

    .line 65
    const/16 v4, 0x2e

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->u16([BI)I

    move-result v11

    .line 66
    const/16 v4, 0x30

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->u16([BI)I

    move-result v12

    .line 67
    const/16 v4, 0x32

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->u16([BI)I

    move-result v13

    .line 68
    const/16 v4, 0x34

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->u16([BI)I

    move-result v14

    .line 69
    const/16 v4, 0x36

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->u16([BI)I

    move-result v4

    .line 70
    const/16 v5, 0x24

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->u16([BI)I

    move-result v16

    .line 71
    const/16 v5, 0x28

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->u16([BI)I

    move-result v17

    .line 59
    move-object v5, v3

    move/from16 v6, p1

    move v8, v2

    move v9, v15

    move/from16 v18, v15

    .end local v15    # "maxHp":I
    .local v18, "maxHp":I
    move v15, v4

    invoke-direct/range {v5 .. v17}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;-><init>(ILjava/lang/String;IIIIIIIIII)V

    return-object v3

    .line 58
    .end local v18    # "maxHp":I
    .restart local v15    # "maxHp":I
    :cond_4
    move/from16 v18, v15

    .end local v15    # "maxHp":I
    .restart local v18    # "maxHp":I
    :goto_0
    return-object v4
.end method

.method public final decodeParty$app_debug(I[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILivePartyMember;
    .locals 6
    .param p1, "slot"    # I
    .param p2, "bytes"    # [B

    const-string v0, "bytes"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 76
    array-length v0, p2

    const/16 v1, 0x60

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return-object v2

    .line 79
    :cond_0
    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-direct {p0, p2, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->asciiName([BII)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v2

    .line 80
    .local v0, "name":Ljava/lang/String;
    :cond_1
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->PLAYABLE_NAMES:Ljava/util/Set;

    invoke-interface {v3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return-object v2

    .line 81
    :cond_2
    const/4 v3, 0x6

    aget-byte v3, p2, v3

    and-int/lit16 v3, v3, 0xff

    .line 82
    .local v3, "level":I
    const/4 v4, 0x1

    if-gt v4, v3, :cond_3

    const/16 v5, 0x64

    if-ge v3, v5, :cond_3

    move v1, v4

    :cond_3
    if-nez v1, :cond_4

    return-object v2

    .line 83
    :cond_4
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILivePartyMember;

    invoke-direct {v1, p1, v0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILivePartyMember;-><init>(ILjava/lang/String;I)V

    return-object v1
.end method

.method public final read()Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    .locals 1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->read(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    return-object v0
.end method
