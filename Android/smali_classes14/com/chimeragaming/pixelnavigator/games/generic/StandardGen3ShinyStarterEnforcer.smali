.class public final Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;
.super Ljava/lang/Object;
.source "StandardGen3ShinyStarterEnforcer.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nStandardGen3ShinyStarterEnforcer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 StandardGen3ShinyStarterEnforcer.kt\ncom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,143:1\n1#2:144\n13504#3,3:145\n13504#3,3:148\n*S KotlinDebug\n*F\n+ 1 StandardGen3ShinyStarterEnforcer.kt\ncom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer\n*L\n73#1:145,3\n86#1:148,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0006\n\u0002\u0010\u0011\n\u0002\u0008\u000b\u0008\u0000\u0018\u0000 \"2\u00020\u0001:\u0001\"B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\u000e\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fJ\u0017\u0010\u0010\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u0012\u001a\u00020\u0011H\u0000\u00a2\u0006\u0002\u0008\u0013J\u001f\u0010\u0014\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0015\u001a\u00020\u0005H\u0002\u00a2\u0006\u0002\u0010\u0016J-\u0010\u0017\u001a\n\u0012\u0004\u0012\u00020\u0011\u0018\u00010\u00182\u0006\u0010\u0019\u001a\u00020\u00112\u0006\u0010\u001a\u001a\u00020\u00052\u0006\u0010\u0015\u001a\u00020\u0005H\u0002\u00a2\u0006\u0002\u0010\u001bJ3\u0010\u001c\u001a\u00020\r2\u0006\u0010\u0019\u001a\u00020\u00112\u000c\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u00182\u0006\u0010\u001a\u001a\u00020\u00052\u0006\u0010\u0015\u001a\u00020\u0005H\u0002\u00a2\u0006\u0002\u0010\u001eJ\u001b\u0010\u001f\u001a\u00020\u00082\u000c\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u0018H\u0002\u00a2\u0006\u0002\u0010 J\u0018\u0010!\u001a\u00020\u00082\u0006\u0010\u001a\u001a\u00020\u00052\u0006\u0010\u0015\u001a\u00020\u0005H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006#"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "partyCountAddress",
        "",
        "partyAddress",
        "partySlotSize",
        "",
        "maximumStarterLevel",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJII)V",
        "poll",
        "",
        "enabled",
        "",
        "transform",
        "",
        "original",
        "transform$app_debug",
        "shinyPersonality",
        "trainerId",
        "(JJ)Ljava/lang/Long;",
        "decrypt",
        "",
        "bytes",
        "personality",
        "([BJJ)[[B",
        "encrypt",
        "logical",
        "([B[[BJJ)V",
        "checksum",
        "([[B)I",
        "shinyValue",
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
.field public static final BLOCK_COUNT:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final BLOCK_SIZE:I = 0xc
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final BOX_DATA_SIZE:I = 0x50
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CHECKSUM_OFFSET:I = 0x1c
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer$Companion;

.field public static final ENCRYPTED_DATA_OFFSET:I = 0x20
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final IV_BLOCK:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final IV_MASK:J = 0x3fffffffL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final IV_WORD_OFFSET:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MINIMUM_PARTY_SIZE:I = 0x55
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final ORDERS:[[I

.field public static final PARTY_LEVEL_OFFSET:I = 0x54
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SHINY_THRESHOLD:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final maximumStarterLevel:I

.field private final partyAddress:J

.field private final partyCountAddress:J

.field private final partySlotSize:I


# direct methods
.method static constructor <clinit>()V
    .locals 28

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->Companion:Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer$Companion;

    .line 117
    nop

    .line 118
    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v3, 0x3

    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v4

    filled-new-array {v0, v1, v3, v2}, [I

    move-result-object v5

    filled-new-array {v0, v2, v1, v3}, [I

    move-result-object v6

    filled-new-array {v0, v2, v3, v1}, [I

    move-result-object v7

    .line 119
    filled-new-array {v0, v3, v1, v2}, [I

    move-result-object v8

    .line 118
    nop

    .line 119
    filled-new-array {v0, v3, v2, v1}, [I

    move-result-object v9

    .line 118
    nop

    .line 119
    filled-new-array {v1, v0, v2, v3}, [I

    move-result-object v10

    .line 118
    nop

    .line 119
    filled-new-array {v1, v0, v3, v2}, [I

    move-result-object v11

    .line 118
    nop

    .line 120
    filled-new-array {v1, v2, v0, v3}, [I

    move-result-object v12

    .line 118
    nop

    .line 120
    filled-new-array {v1, v2, v3, v0}, [I

    move-result-object v13

    .line 118
    nop

    .line 120
    filled-new-array {v1, v3, v0, v2}, [I

    move-result-object v14

    .line 118
    nop

    .line 120
    filled-new-array {v1, v3, v2, v0}, [I

    move-result-object v15

    .line 118
    nop

    .line 121
    filled-new-array {v2, v0, v1, v3}, [I

    move-result-object v16

    .line 118
    nop

    .line 121
    filled-new-array {v2, v0, v3, v1}, [I

    move-result-object v17

    .line 118
    nop

    .line 121
    filled-new-array {v2, v1, v0, v3}, [I

    move-result-object v18

    .line 118
    nop

    .line 121
    filled-new-array {v2, v1, v3, v0}, [I

    move-result-object v19

    .line 118
    nop

    .line 122
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v20

    .line 118
    nop

    .line 122
    filled-new-array {v2, v3, v1, v0}, [I

    move-result-object v21

    .line 118
    nop

    .line 122
    filled-new-array {v3, v0, v1, v2}, [I

    move-result-object v22

    .line 118
    nop

    .line 122
    filled-new-array {v3, v0, v2, v1}, [I

    move-result-object v23

    .line 118
    nop

    .line 123
    filled-new-array {v3, v1, v0, v2}, [I

    move-result-object v24

    .line 118
    nop

    .line 123
    filled-new-array {v3, v1, v2, v0}, [I

    move-result-object v25

    .line 118
    nop

    .line 123
    filled-new-array {v3, v2, v0, v1}, [I

    move-result-object v26

    .line 118
    nop

    .line 123
    filled-new-array {v3, v2, v1, v0}, [I

    move-result-object v27

    filled-new-array/range {v4 .. v27}, [[I

    move-result-object v0

    .line 118
    nop

    .line 117
    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->ORDERS:[[I

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJII)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    .param p2, "partyCountAddress"    # J
    .param p4, "partyAddress"    # J
    .param p6, "partySlotSize"    # I
    .param p7, "maximumStarterLevel"    # I

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 8
    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->partyCountAddress:J

    .line 9
    iput-wide p4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->partyAddress:J

    .line 10
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->partySlotSize:I

    .line 11
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->maximumStarterLevel:I

    .line 6
    return-void
.end method

.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJIIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 9

    .line 6
    and-int/lit8 v0, p8, 0x10

    if-eqz v0, :cond_0

    .line 11
    const/16 v0, 0xf

    move v8, v0

    goto :goto_0

    .line 6
    :cond_0
    move/from16 v8, p7

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move v7, p6

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJII)V

    .line 12
    return-void
.end method

.method public static final synthetic access$getORDERS$cp()[[I
    .locals 1

    .line 6
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->ORDERS:[[I

    return-object v0
.end method

.method private final checksum([[B)I
    .locals 11
    .param p1, "logical"    # [[B

    .line 97
    move-object v0, p1

    check-cast v0, [Ljava/lang/Object;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v5, v0, v3

    check-cast v5, [B

    .line 144
    nop

    .local v5, "block":[B
    const/4 v6, 0x0

    .line 97
    .local v6, "$i$a$-sumOfInt-StandardGen3ShinyStarterEnforcer$checksum$1":I
    const/16 v7, 0xc

    invoke-static {v2, v7}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v7

    check-cast v7, Lkotlin/ranges/IntProgression;

    const/4 v8, 0x2

    invoke-static {v7, v8}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move v8, v2

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_0

    move-object v9, v7

    check-cast v9, Lkotlin/collections/IntIterator;

    invoke-virtual {v9}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v9

    .line 144
    nop

    .local v9, "it":I
    const/4 v10, 0x0

    .line 97
    .local v10, "$i$a$-sumOfInt-StandardGen3ShinyStarterEnforcer$checksum$1$1":I
    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v9

    .end local v9    # "it":I
    .end local v10    # "$i$a$-sumOfInt-StandardGen3ShinyStarterEnforcer$checksum$1$1":I
    add-int/2addr v8, v9

    goto :goto_1

    .end local v5    # "block":[B
    .end local v6    # "$i$a$-sumOfInt-StandardGen3ShinyStarterEnforcer$checksum$1":I
    :cond_0
    add-int/2addr v4, v8

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const v0, 0xffff

    and-int/2addr v0, v4

    return v0
.end method

.method private final decrypt([BJJ)[[B
    .locals 16
    .param p1, "bytes"    # [B
    .param p2, "personality"    # J
    .param p4, "trainerId"    # J

    .line 67
    move-object/from16 v0, p1

    xor-long v1, p2, p4

    .line 68
    .local v1, "key":J
    const/4 v3, 0x4

    new-array v4, v3, [[B

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/16 v7, 0xc

    if-ge v6, v3, :cond_0

    new-array v7, v7, [B

    aput-object v7, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 69
    .local v4, "physical":[[B
    :cond_0
    const/4 v6, 0x0

    .local v6, "block":I
    :goto_1
    if-ge v6, v3, :cond_4

    invoke-static {v5, v7}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v8

    check-cast v8, Lkotlin/ranges/IntProgression;

    invoke-static {v8, v3}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v8

    invoke-virtual {v8}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result v9

    .local v9, "offset":I
    invoke-virtual {v8}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v10

    invoke-virtual {v8}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v8

    if-lez v8, :cond_1

    if-le v9, v10, :cond_2

    :cond_1
    if-gez v8, :cond_3

    if-gt v10, v9, :cond_3

    .line 70
    :cond_2
    :goto_2
    aget-object v11, v4, v6

    mul-int/lit8 v12, v6, 0xc

    add-int/lit8 v12, v12, 0x20

    add-int/2addr v12, v9

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v12

    xor-long/2addr v12, v1

    invoke-static {v11, v9, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$putU32([BIJ)V

    .line 69
    if-eq v9, v10, :cond_3

    add-int/2addr v9, v8

    goto :goto_2

    .end local v9    # "offset":I
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 72
    .end local v6    # "block":I
    :cond_4
    new-array v6, v3, [[B

    move v8, v5

    :goto_3
    if-ge v8, v3, :cond_5

    new-array v9, v7, [B

    aput-object v9, v6, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_5
    move-object v3, v6

    .line 73
    .local v3, "logical":[[B
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->ORDERS:[[I

    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->ORDERS:[[I

    check-cast v7, [Ljava/lang/Object;

    array-length v7, v7

    int-to-long v7, v7

    rem-long v7, p2, v7

    long-to-int v7, v7

    aget-object v6, v6, v7

    .local v6, "$this$forEachIndexed$iv":[I
    const/4 v7, 0x0

    .line 145
    .local v7, "$i$f$forEachIndexed":I
    const/4 v8, 0x0

    .line 146
    .local v8, "index$iv":I
    array-length v9, v6

    move v10, v5

    :goto_4
    if-ge v10, v9, :cond_6

    aget v11, v6, v10

    .local v11, "item$iv":I
    add-int/lit8 v12, v8, 0x1

    .local v8, "physicalIndex":I
    .local v12, "index$iv":I
    move v13, v11

    .local v13, "logicalIndex":I
    const/4 v14, 0x0

    .line 74
    .local v14, "$i$a$-forEachIndexed-StandardGen3ShinyStarterEnforcer$decrypt$1":I
    aget-object v15, v4, v8

    aput-object v15, v3, v13

    .line 75
    nop

    .line 146
    .end local v8    # "physicalIndex":I
    .end local v13    # "logicalIndex":I
    .end local v14    # "$i$a$-forEachIndexed-StandardGen3ShinyStarterEnforcer$decrypt$1":I
    nop

    .end local v11    # "item$iv":I
    add-int/lit8 v10, v10, 0x1

    move v8, v12

    goto :goto_4

    .line 147
    .end local v12    # "index$iv":I
    .local v8, "index$iv":I
    :cond_6
    nop

    .line 76
    .end local v6    # "$this$forEachIndexed$iv":[I
    .end local v7    # "$i$f$forEachIndexed":I
    .end local v8    # "index$iv":I
    move-object v6, v3

    check-cast v6, [[B

    .line 144
    .local v6, "it":[[B
    const/4 v7, 0x0

    .line 76
    .local v7, "$i$a$-takeIf-StandardGen3ShinyStarterEnforcer$decrypt$2":I
    move-object/from16 v8, p0

    invoke-direct {v8, v6}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->checksum([[B)I

    move-result v9

    const/16 v10, 0x1c

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v10

    if-ne v9, v10, :cond_7

    const/4 v5, 0x1

    .end local v6    # "it":[[B
    .end local v7    # "$i$a$-takeIf-StandardGen3ShinyStarterEnforcer$decrypt$2":I
    :cond_7
    if-eqz v5, :cond_8

    move-object v5, v3

    goto :goto_5

    :cond_8
    const/4 v5, 0x0

    :goto_5
    check-cast v5, [[B

    return-object v5
.end method

.method private final encrypt([B[[BJJ)V
    .locals 19
    .param p1, "bytes"    # [B
    .param p2, "logical"    # [[B
    .param p3, "personality"    # J
    .param p5, "trainerId"    # J

    .line 85
    xor-long v0, p3, p5

    .line 86
    .local v0, "key":J
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->ORDERS:[[I

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->ORDERS:[[I

    check-cast v3, [Ljava/lang/Object;

    array-length v3, v3

    int-to-long v3, v3

    rem-long v3, p3, v3

    long-to-int v3, v3

    aget-object v2, v2, v3

    .local v2, "$this$forEachIndexed$iv":[I
    const/4 v3, 0x0

    .line 148
    .local v3, "$i$f$forEachIndexed":I
    const/4 v4, 0x0

    .line 149
    .local v4, "index$iv":I
    array-length v5, v2

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, v5, :cond_4

    aget v8, v2, v7

    .local v8, "item$iv":I
    add-int/lit8 v9, v4, 0x1

    .local v4, "physicalIndex":I
    .local v9, "index$iv":I
    move v10, v8

    .local v10, "logicalIndex":I
    const/4 v11, 0x0

    .line 87
    .local v11, "$i$a$-forEachIndexed-StandardGen3ShinyStarterEnforcer$encrypt$1":I
    const/16 v12, 0xc

    invoke-static {v6, v12}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v12

    check-cast v12, Lkotlin/ranges/IntProgression;

    const/4 v13, 0x4

    invoke-static {v12, v13}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v12

    invoke-virtual {v12}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result v13

    .local v13, "offset":I
    invoke-virtual {v12}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v14

    invoke-virtual {v12}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v12

    if-lez v12, :cond_0

    if-le v13, v14, :cond_1

    :cond_0
    if-gez v12, :cond_2

    if-gt v14, v13, :cond_2

    .line 88
    :cond_1
    :goto_1
    nop

    .line 89
    mul-int/lit8 v15, v4, 0xc

    add-int/lit8 v15, v15, 0x20

    add-int/2addr v15, v13

    .line 90
    aget-object v6, p2, v10

    invoke-static {v6, v13}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v16

    move-object v6, v2

    move/from16 v18, v3

    .end local v2    # "$this$forEachIndexed$iv":[I
    .end local v3    # "$i$f$forEachIndexed":I
    .local v6, "$this$forEachIndexed$iv":[I
    .local v18, "$i$f$forEachIndexed":I
    xor-long v2, v16, v0

    .line 88
    move-wide/from16 v16, v0

    move-object/from16 v0, p1

    .end local v0    # "key":J
    .local v16, "key":J
    invoke-static {v0, v15, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$putU32([BIJ)V

    .line 87
    if-eq v13, v14, :cond_3

    add-int/2addr v13, v12

    move-object v2, v6

    move-wide/from16 v0, v16

    move/from16 v3, v18

    const/4 v6, 0x0

    goto :goto_1

    .end local v6    # "$this$forEachIndexed$iv":[I
    .end local v16    # "key":J
    .end local v18    # "$i$f$forEachIndexed":I
    .restart local v0    # "key":J
    .restart local v2    # "$this$forEachIndexed$iv":[I
    .restart local v3    # "$i$f$forEachIndexed":I
    :cond_2
    move-wide/from16 v16, v0

    move-object v6, v2

    move/from16 v18, v3

    move-object/from16 v0, p1

    .line 93
    .end local v0    # "key":J
    .end local v2    # "$this$forEachIndexed$iv":[I
    .end local v3    # "$i$f$forEachIndexed":I
    .end local v13    # "offset":I
    .restart local v6    # "$this$forEachIndexed$iv":[I
    .restart local v16    # "key":J
    .restart local v18    # "$i$f$forEachIndexed":I
    :cond_3
    nop

    .line 149
    .end local v4    # "physicalIndex":I
    .end local v10    # "logicalIndex":I
    .end local v11    # "$i$a$-forEachIndexed-StandardGen3ShinyStarterEnforcer$encrypt$1":I
    nop

    .end local v8    # "item$iv":I
    add-int/lit8 v7, v7, 0x1

    move-object v2, v6

    move v4, v9

    move-wide/from16 v0, v16

    move/from16 v3, v18

    const/4 v6, 0x0

    goto :goto_0

    .line 150
    .end local v6    # "$this$forEachIndexed$iv":[I
    .end local v9    # "index$iv":I
    .end local v16    # "key":J
    .end local v18    # "$i$f$forEachIndexed":I
    .restart local v0    # "key":J
    .restart local v2    # "$this$forEachIndexed$iv":[I
    .restart local v3    # "$i$f$forEachIndexed":I
    .local v4, "index$iv":I
    :cond_4
    nop

    .line 94
    .end local v2    # "$this$forEachIndexed$iv":[I
    .end local v3    # "$i$f$forEachIndexed":I
    .end local v4    # "index$iv":I
    return-void
.end method

.method private final shinyPersonality(JJ)Ljava/lang/Long;
    .locals 20
    .param p1, "original"    # J
    .param p3, "trainerId"    # J

    .line 45
    move-wide/from16 v0, p1

    move-wide/from16 v2, p3

    long-to-int v4, v0

    and-int/lit16 v4, v4, 0xff

    .line 46
    .local v4, "lowByte":I
    const/16 v5, 0x19

    int-to-long v5, v5

    rem-long v7, v0, v5

    long-to-int v7, v7

    .line 47
    .local v7, "nature":I
    const/16 v8, 0xa

    int-to-long v8, v8

    rem-long v10, v0, v8

    long-to-int v10, v10

    .line 48
    .local v10, "evolutionRoll":I
    long-to-int v11, v2

    const v12, 0xffff

    and-int/2addr v11, v12

    long-to-int v12, v2

    const/16 v13, 0x10

    ushr-int/2addr v12, v13

    xor-int/2addr v11, v12

    .line 53
    .local v11, "trainerXor":I
    const/4 v12, 0x0

    .local v12, "upperLowByte":I
    :goto_0
    const/16 v14, 0x100

    if-ge v12, v14, :cond_2

    .line 54
    shl-int/lit8 v14, v12, 0x8

    or-int/2addr v14, v4

    .line 55
    .local v14, "low":I
    const/4 v15, 0x0

    .local v15, "shiny":I
    :goto_1
    const/16 v13, 0x8

    if-ge v15, v13, :cond_1

    .line 56
    xor-int v13, v11, v14

    xor-int/2addr v13, v15

    .line 57
    .local v13, "high":I
    int-to-long v0, v13

    const-wide/32 v17, 0xffff

    and-long v0, v0, v17

    const/16 v16, 0x10

    shl-long v0, v0, v16

    int-to-long v2, v14

    and-long v2, v2, v17

    or-long/2addr v0, v2

    .line 58
    .local v0, "candidate":J
    rem-long v2, v0, v5

    move/from16 v17, v4

    move-wide/from16 v18, v5

    .end local v4    # "lowByte":I
    .local v17, "lowByte":I
    int-to-long v4, v7

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    rem-long v2, v0, v8

    int-to-long v4, v10

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    .line 59
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    return-object v2

    .line 55
    .end local v0    # "candidate":J
    .end local v13    # "high":I
    :cond_0
    add-int/lit8 v15, v15, 0x1

    move-wide/from16 v0, p1

    move-wide/from16 v2, p3

    move/from16 v13, v16

    move/from16 v4, v17

    move-wide/from16 v5, v18

    goto :goto_1

    .end local v17    # "lowByte":I
    .restart local v4    # "lowByte":I
    :cond_1
    move/from16 v17, v4

    move-wide/from16 v18, v5

    const/16 v16, 0x10

    .line 53
    .end local v4    # "lowByte":I
    .end local v14    # "low":I
    .end local v15    # "shiny":I
    .restart local v17    # "lowByte":I
    add-int/lit8 v12, v12, 0x1

    move-wide/from16 v0, p1

    move-wide/from16 v2, p3

    move/from16 v13, v16

    goto :goto_0

    .line 63
    .end local v12    # "upperLowByte":I
    .end local v17    # "lowByte":I
    .restart local v4    # "lowByte":I
    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private final shinyValue(JJ)I
    .locals 3
    .param p1, "personality"    # J
    .param p3, "trainerId"    # J

    .line 100
    long-to-int v0, p3

    const v1, 0xffff

    and-int/2addr v0, v1

    long-to-int v2, p3

    ushr-int/lit8 v2, v2, 0x10

    xor-int/2addr v0, v2

    .line 101
    long-to-int v2, p1

    and-int/2addr v1, v2

    .line 100
    xor-int/2addr v0, v1

    .line 101
    long-to-int v1, p1

    ushr-int/lit8 v1, v1, 0x10

    .line 100
    xor-int/2addr v0, v1

    .line 101
    return v0
.end method


# virtual methods
.method public final poll(Z)V
    .locals 7
    .param p1, "enabled"    # Z

    .line 14
    if-nez p1, :cond_0

    return-void

    .line 15
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->partyCountAddress:J

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-static {v0}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 16
    .local v0, "count":I
    if-eq v0, v3, :cond_1

    return-void

    .line 17
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->partyAddress:J

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->partySlotSize:I

    invoke-virtual {v1, v4, v5, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-eqz v1, :cond_7

    move-object v2, v1

    .line 144
    .local v2, "it":[B
    const/4 v4, 0x0

    .line 17
    .local v4, "$i$a$-takeIf-StandardGen3ShinyStarterEnforcer$poll$original$1":I
    array-length v5, v2

    const/16 v6, 0x55

    if-lt v5, v6, :cond_2

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    .end local v2    # "it":[B
    .end local v4    # "$i$a$-takeIf-StandardGen3ShinyStarterEnforcer$poll$original$1":I
    :goto_0
    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    if-nez v1, :cond_4

    goto :goto_2

    .line 18
    .local v1, "original":[B
    :cond_4
    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->transform$app_debug([B)[B

    move-result-object v2

    if-nez v2, :cond_5

    return-void

    .line 19
    .local v2, "updated":[B
    :cond_5
    invoke-static {v2, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-nez v3, :cond_6

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->partyAddress:J

    invoke-virtual {v3, v4, v5, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->write(J[B)Z

    .line 20
    :cond_6
    return-void

    .line 17
    .end local v1    # "original":[B
    .end local v2    # "updated":[B
    :cond_7
    :goto_2
    return-void

    .line 15
    .end local v0    # "count":I
    :cond_8
    return-void
.end method

# The second TRE gift can be moved to either party slot before the app starts.
# Validate the original gift's encounter metadata and trainer ownership before
# rewriting its PID; all other Gen III records keep the starter-only behavior.
.method public final pollTreGiftSentret(Z)V
    .locals 11
    .param p1, "enabled"    # Z

    if-eqz p1, :tre_gift_done

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->partyCountAddress:J
    const-wide/32 v2, 0x0202516d
    cmp-long v0, v0, v2
    if-nez v0, :tre_gift_done

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->partyCountAddress:J
    const/4 v3, 0x1
    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B
    move-result-object v4
    if-eqz v4, :tre_gift_done
    array-length v5, v4
    if-lez v5, :tre_gift_done
    const/4 v5, 0x0
    aget-byte v5, v4, v5
    and-int/lit16 v5, v5, 0xff
    const/4 v3, 0x2
    if-ne v5, v3, :tre_gift_done

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->partyAddress:J
    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->partySlotSize:I
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-virtual {v0, v1, v2, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B
    move-result-object v6
    if-eqz v6, :tre_gift_done
    int-to-long v9, v8
    add-long/2addr v9, v1
    invoke-virtual {v0, v9, v10, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B
    move-result-object v7
    if-eqz v7, :tre_gift_done

    invoke-virtual {p0, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->transformTreGift$app_debug([B[B)[B
    move-result-object v4
    if-eqz v4, :tre_gift_try_second
    move-object v5, v6
    move-wide v9, v1
    goto :tre_gift_compare

    :tre_gift_try_second
    invoke-virtual {p0, v7, v6}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->transformTreGift$app_debug([B[B)[B
    move-result-object v4
    if-eqz v4, :tre_gift_done
    move-object v5, v7

    :tre_gift_compare
    invoke-static {v4, v5}, Ljava/util/Arrays;->equals([B[B)Z
    move-result v3
    if-nez v3, :tre_gift_done

    # The game can reorder or update party records while a menu/battle is
    # open. Never overwrite a record that changed since this poll began.
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->partyCountAddress:J
    const/4 v3, 0x1
    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B
    move-result-object v6
    if-eqz v6, :tre_gift_done
    array-length v3, v6
    if-lez v3, :tre_gift_done
    const/4 v3, 0x0
    aget-byte v3, v6, v3
    and-int/lit16 v3, v3, 0xff
    const/4 v6, 0x2
    if-ne v3, v6, :tre_gift_done
    invoke-virtual {v0, v9, v10, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B
    move-result-object v6
    invoke-static {v5, v6}, Ljava/util/Arrays;->equals([B[B)Z
    move-result v3
    if-eqz v3, :tre_gift_done
    invoke-virtual {v0, v9, v10, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->write(J[B)Z

    :tre_gift_done
    return-void
.end method

.method public final transformTreGift$app_debug([B[B)[B
    .locals 8
    .param p1, "sentret"    # [B
    .param p2, "other"    # [B

    if-eqz p1, :tre_gift_invalid
    if-eqz p2, :tre_gift_invalid
    const-string v0, "STANDARD_ENCRYPTED"
    const-string v1, "pokemon_team_rocket_edition_dragonsden"
    const/16 v2, 0xa1
    invoke-static {p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->decode([BLjava/lang/String;Ljava/lang/String;I)Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;
    move-result-object v3
    if-eqz v3, :tre_gift_invalid
    const/16 v2, 0x29
    invoke-static {p2, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->decode([BLjava/lang/String;Ljava/lang/String;I)Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;
    move-result-object v4
    if-eqz v4, :tre_gift_invalid

    # Verified on the existing two-Pokemon save: gift Sentret is met at
    # location 161, met level 5, and has the same OT as starter Zubat.
    iget v5, v3, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->metLocation:I
    const/16 v6, 0xa1
    if-ne v5, v6, :tre_gift_invalid
    iget v5, v3, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->metLevel:I
    const/4 v6, 0x5
    if-ne v5, v6, :tre_gift_invalid
    const/16 v5, 0x54
    aget-byte v5, p1, v5
    and-int/lit16 v5, v5, 0xff
    if-ne v5, v6, :tre_gift_invalid
    iget-boolean v5, v3, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->egg:Z
    if-nez v5, :tre_gift_invalid
    iget-wide v5, v3, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->otId:J
    iget-wide v0, v4, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->otId:J
    cmp-long v0, v5, v0
    if-nez v0, :tre_gift_invalid

    const/4 v0, 0x1
    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->transformShiny([BZ)[B
    move-result-object v0
    return-object v0

    :tre_gift_invalid
    const/4 v0, 0x0
    return-object v0
.end method

.method public final transform$app_debug([B)[B
    .locals 1
    .param p1, "original"    # [B

    const/4 v0, 0x0
    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->transformShiny([BZ)[B
    move-result-object v0
    return-object v0
.end method

.method private final transformShiny([BZ)[B
    .locals 22
    .param p1, "original"    # [B
    .param p2, "treGiftSentret"    # Z

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    const-string v0, "original"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    array-length v0, v8

    const/16 v1, 0x55

    const/4 v6, 0x0

    if-ge v0, v1, :cond_0

    return-object v6

    .line 24
    :cond_0
    const/16 v0, 0x54

    aget-byte v0, v8, v0

    and-int/lit16 v9, v0, 0xff

    .line 25
    .local v9, "level":I
    const/4 v10, 0x1

    const/4 v11, 0x0

    if-gt v10, v9, :cond_1

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->maximumStarterLevel:I

    if-gt v9, v0, :cond_1

    move v0, v10

    goto :goto_0

    :cond_1
    move v0, v11

    :goto_0
    if-nez v0, :cond_2

    return-object v6

    .line 26
    :cond_2
    invoke-static {v8, v11}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v12

    .line 27
    .local v12, "oldPersonality":J
    const/4 v14, 0x4

    invoke-static {v8, v14}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v4

    .line 28
    .local v4, "trainerId":J
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide v2, v12

    move-wide v15, v4

    .end local v4    # "trainerId":J
    .local v15, "trainerId":J
    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->decrypt([BJJ)[[B

    move-result-object v0

    if-nez v0, :cond_3

    return-object v6

    :cond_3
    move-object v5, v0

    # TRE Johto has one verified starter: Zubat at level 10 or below.
    iget-wide v0, v7, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->partyCountAddress:J
    const-wide/32 v2, 0x0202516d
    cmp-long v0, v0, v2
    if-nez v0, :tre_starter_verified
    if-eqz p2, :tre_check_zubat
    const/4 v0, 0x5
    if-ne v9, v0, :tre_not_starter
    aget-object v0, v5, v11
    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$u16([BI)I
    move-result v0
    const/16 v1, 0xa1
    if-ne v0, v1, :tre_not_starter
    goto :tre_starter_verified
    :tre_check_zubat
    const/16 v0, 0xa
    if-gt v9, v0, :tre_not_starter
    aget-object v0, v5, v11
    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$u16([BI)I
    move-result v0
    const/16 v1, 0x29
    if-ne v0, v1, :tre_not_starter
    :tre_starter_verified

    .line 29
    .local v5, "logical":[[B
    move-wide v3, v15

    .end local v15    # "trainerId":J
    .local v3, "trainerId":J
    invoke-direct {v7, v12, v13, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->shinyValue(JJ)I

    move-result v0

    const/16 v1, 0x8

    if-ge v0, v1, :cond_4

    move v0, v10

    goto :goto_1

    :cond_4
    move v0, v11

    :goto_1
    move v15, v0

    .line 30
    .local v15, "alreadyShiny":Z
    const/4 v0, 0x3

    aget-object v1, v5, v0

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v16

    .line 31
    .local v16, "ivWord":J
    const-wide/32 v1, 0x3fffffff

    and-long v18, v16, v1

    cmp-long v18, v18, v1

    if-nez v18, :cond_5

    goto :goto_2

    :cond_5
    move v10, v11

    .line 32
    .local v10, "ivsMaxed":Z
    :goto_2
    if-eqz v15, :cond_6
    # TRE preserves natural IVs; a shiny Zubat needs no repeat write.
    move/from16 v18, v10
    iget-wide v9, v7, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->partyCountAddress:J
    const-wide/32 v20, 0x0202516d
    cmp-long v10, v9, v20
    if-eqz v10, :tre_already_shiny
    if-eqz v18, :cond_6
    :tre_already_shiny
    return-object v8

    .line 34
    :cond_6
    # TRE changes the shiny personality only; preserve the starter's IVs.
    iget-wide v9, v7, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->partyCountAddress:J
    const-wide/32 v20, 0x0202516d
    cmp-long v10, v9, v20
    if-eqz v10, :tre_keep_ivs
    aget-object v0, v5, v0

    or-long v1, v16, v1

    invoke-static {v0, v14, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$putU32([BIJ)V

    :tre_keep_ivs

    .line 35
    if-eqz v15, :cond_7

    move-wide v0, v12

    goto :goto_3

    :cond_7
    invoke-direct {v7, v12, v13, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->shinyPersonality(JJ)Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    :goto_3
    move-wide v1, v0

    .line 37
    .local v1, "personality":J
    array-length v0, v8

    invoke-static {v8, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    const-string v6, "copyOf(...)"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v14, v0

    .line 38
    .local v14, "updated":[B
    invoke-static {v14, v11, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$putU32([BIJ)V

    .line 39
    const/16 v0, 0x1c

    invoke-direct {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->checksum([[B)I

    move-result v6

    invoke-static {v14, v0, v6}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$putU16([BII)V

    .line 40
    move-object/from16 v0, p0

    move-wide/from16 v18, v1

    .end local v1    # "personality":J
    .local v18, "personality":J
    move-object v1, v14

    move-object v2, v5

    move-wide/from16 v20, v3

    .end local v3    # "trainerId":J
    .local v20, "trainerId":J
    move-wide/from16 v3, v18

    move-object v11, v5

    .end local v5    # "logical":[[B
    .local v11, "logical":[[B
    move-wide/from16 v5, v20

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->encrypt([B[[BJJ)V

    .line 41
    return-object v14

    .line 36
    .end local v11    # "logical":[[B
    .end local v14    # "updated":[B
    .end local v18    # "personality":J
    .end local v20    # "trainerId":J
    .restart local v3    # "trainerId":J
    .restart local v5    # "logical":[[B
    :cond_8
    return-object v6

    :tre_not_starter
    return-object v6
.end method
