.class public final Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;
.super Ljava/lang/Object;
.source "WishesOfTomorrowShinyStarterEnforcer.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWishesOfTomorrowShinyStarterEnforcer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WishesOfTomorrowShinyStarterEnforcer.kt\ncom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,114:1\n1#2:115\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0007\u0008\u0000\u0018\u0000 \u00152\u00020\u0001:\u0001\u0015B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\u000e\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fJ\u0008\u0010\u0010\u001a\u00020\rH\u0002J\u0008\u0010\u0011\u001a\u00020\rH\u0002J\u0018\u0010\u0012\u001a\u00020\t2\u0006\u0010\u0013\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u0005H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "saveBlockPointerAddress",
        "",
        "partyCountAddress",
        "partyAddress",
        "partySlotSize",
        "",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJJI)V",
        "poll",
        "",
        "enabled",
        "",
        "forcePreviewRolls",
        "forceReceivedStarterShiny",
        "shinyValue",
        "personality",
        "trainerId",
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
.field public static final ALL_STARTERS_SHINY:I = 0x7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer$Companion;

.field public static final GBA_EWRAM_END:J = 0x203ffffL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GBA_EWRAM_START:J = 0x2000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PARTY_LEVEL_OFFSET:I = 0x54
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SHINY_MODIFIER_MASK:I = 0x4000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SHINY_MODIFIER_WORD_OFFSET:I = 0x1e
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SHINY_THRESHOLD:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final STARTER_LEVEL:I = 0x5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final STARTER_ROLL_COMPLETE:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final STARTER_SHINY_ROLL_OFFSET:J = 0x1592L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final partyAddress:J

.field private final partyCountAddress:J

.field private final partySlotSize:I

.field private final saveBlockPointerAddress:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->Companion:Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJJI)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    .param p2, "saveBlockPointerAddress"    # J
    .param p4, "partyCountAddress"    # J
    .param p6, "partyAddress"    # J
    .param p8, "partySlotSize"    # I

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 17
    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->saveBlockPointerAddress:J

    .line 18
    iput-wide p4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->partyCountAddress:J

    .line 19
    iput-wide p6, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->partyAddress:J

    .line 20
    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->partySlotSize:I

    .line 15
    return-void
.end method

.method private final forcePreviewRolls()V
    .locals 14

    .line 29
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->saveBlockPointerAddress:J

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    .line 30
    if-eqz v0, :cond_9

    .line 29
    nop

    .line 30
    move-object v1, v0

    .line 115
    .local v1, "it":[B
    const/4 v2, 0x0

    .line 30
    .local v2, "$i$a$-takeIf-WishesOfTomorrowShinyStarterEnforcer$forcePreviewRolls$pointerBytes$1":I
    array-length v4, v1

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-lt v4, v3, :cond_0

    move v1, v5

    goto :goto_0

    :cond_0
    move v1, v6

    .end local v1    # "it":[B
    .end local v2    # "$i$a$-takeIf-WishesOfTomorrowShinyStarterEnforcer$forcePreviewRolls$pointerBytes$1":I
    :goto_0
    const/4 v2, 0x0

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v2

    .line 29
    :goto_1
    if-eqz v0, :cond_9

    .line 31
    .local v0, "pointerBytes":[B
    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v3

    .line 32
    .local v3, "saveBlock":J
    const-wide/32 v7, 0x2000000

    cmp-long v1, v7, v3

    if-gtz v1, :cond_2

    const-wide/32 v7, 0x2040000

    cmp-long v1, v3, v7

    if-gez v1, :cond_2

    move v1, v5

    goto :goto_2

    :cond_2
    move v1, v6

    :goto_2
    if-nez v1, :cond_3

    return-void

    .line 34
    :cond_3
    const-wide/16 v7, 0x1592

    add-long/2addr v7, v3

    .line 35
    .local v7, "address":J
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v9, 0x2

    invoke-virtual {v1, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-eqz v1, :cond_8

    move-object v10, v1

    .line 115
    .local v10, "it":[B
    const/4 v11, 0x0

    .line 35
    .local v11, "$i$a$-takeIf-WishesOfTomorrowShinyStarterEnforcer$forcePreviewRolls$original$1":I
    array-length v12, v10

    if-lt v12, v9, :cond_4

    move v10, v5

    goto :goto_3

    :cond_4
    move v10, v6

    .end local v10    # "it":[B
    .end local v11    # "$i$a$-takeIf-WishesOfTomorrowShinyStarterEnforcer$forcePreviewRolls$original$1":I
    :goto_3
    if-eqz v10, :cond_5

    move-object v2, v1

    :cond_5
    if-nez v2, :cond_6

    goto :goto_4

    :cond_6
    move-object v1, v2

    .line 36
    .local v1, "original":[B
    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v2

    .line 37
    .local v2, "mask":I
    or-int/lit8 v10, v2, 0x8

    or-int/lit8 v10, v10, 0x7

    .line 38
    .local v10, "updatedMask":I
    if-eq v10, v2, :cond_7

    .line 39
    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 40
    nop

    .line 41
    int-to-byte v12, v10

    ushr-int/lit8 v13, v10, 0x8

    int-to-byte v13, v13

    new-array v9, v9, [B

    aput-byte v12, v9, v6

    aput-byte v13, v9, v5

    .line 39
    invoke-virtual {v11, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->write(J[B)Z

    .line 44
    :cond_7
    return-void

    .line 35
    .end local v1    # "original":[B
    .end local v2    # "mask":I
    .end local v10    # "updatedMask":I
    :cond_8
    :goto_4
    return-void

    .line 30
    .end local v0    # "pointerBytes":[B
    .end local v3    # "saveBlock":J
    .end local v7    # "address":J
    :cond_9
    return-void
.end method

.method private final forceReceivedStarterShiny()V
    .locals 13

    .line 56
    nop

    .line 57
    nop

    .line 56
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->partyCountAddress:J

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    .line 57
    if-eqz v0, :cond_9

    .line 56
    nop

    .line 57
    invoke-static {v0}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 56
    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    .line 57
    nop

    .line 56
    nop

    .line 57
    and-int/lit16 v0, v0, 0xff

    .line 56
    nop

    .line 58
    .local v0, "count":I
    if-eq v0, v3, :cond_0

    return-void

    .line 59
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->partyAddress:J

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->partySlotSize:I

    invoke-virtual {v1, v4, v5, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    .line 60
    if-eqz v1, :cond_8

    .line 59
    nop

    .line 60
    move-object v2, v1

    .line 115
    .local v2, "it":[B
    const/4 v4, 0x0

    .line 60
    .local v4, "$i$a$-takeIf-WishesOfTomorrowShinyStarterEnforcer$forceReceivedStarterShiny$original$1":I
    array-length v5, v2

    const/16 v6, 0x54

    const/4 v7, 0x0

    if-le v5, v6, :cond_1

    move v2, v3

    goto :goto_0

    :cond_1
    move v2, v7

    .end local v2    # "it":[B
    .end local v4    # "$i$a$-takeIf-WishesOfTomorrowShinyStarterEnforcer$forceReceivedStarterShiny$original$1":I
    :goto_0
    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .line 59
    :goto_1
    if-eqz v1, :cond_8

    .line 61
    .local v1, "original":[B
    aget-byte v2, v1, v6

    and-int/lit16 v2, v2, 0xff

    const/4 v4, 0x5

    if-eq v2, v4, :cond_3

    return-void

    .line 63
    :cond_3
    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v4

    .line 64
    .local v4, "personality":J
    const/4 v2, 0x4

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v8

    .line 65
    .local v8, "trainerId":J
    invoke-direct {p0, v4, v5, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->shinyValue(JJ)I

    move-result v2

    const/16 v6, 0x8

    if-ge v2, v6, :cond_4

    move v2, v3

    goto :goto_2

    :cond_4
    move v2, v7

    .line 66
    .local v2, "naturallyShiny":Z
    :goto_2
    const/16 v6, 0x1e

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v10

    .line 67
    .local v10, "header":I
    and-int/lit16 v11, v10, 0x4000

    if-eqz v11, :cond_5

    goto :goto_3

    :cond_5
    move v3, v7

    .line 68
    .local v3, "modifierEnabled":Z
    :goto_3
    xor-int v7, v2, v3

    if-eqz v7, :cond_6

    return-void

    .line 70
    :cond_6
    array-length v7, v1

    invoke-static {v1, v7}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v7

    const-string v11, "copyOf(...)"

    invoke-static {v7, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    .local v7, "updated":[B
    nop

    .line 72
    nop

    .line 73
    if-eqz v2, :cond_7

    .line 74
    and-int/lit16 v11, v10, -0x4001

    goto :goto_4

    .line 76
    :cond_7
    or-int/lit16 v11, v10, 0x4000

    .line 71
    :goto_4
    invoke-static {v7, v6, v11}, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcerKt;->access$putU16([BII)V

    .line 79
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v11, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->partyAddress:J

    invoke-virtual {v6, v11, v12, v7}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->write(J[B)Z

    .line 80
    return-void

    .line 60
    .end local v1    # "original":[B
    .end local v2    # "naturallyShiny":Z
    .end local v3    # "modifierEnabled":Z
    .end local v4    # "personality":J
    .end local v7    # "updated":[B
    .end local v8    # "trainerId":J
    .end local v10    # "header":I
    :cond_8
    return-void

    .line 57
    .end local v0    # "count":I
    :cond_9
    return-void
.end method

.method private final shinyValue(JJ)I
    .locals 3
    .param p1, "personality"    # J
    .param p3, "trainerId"    # J

    .line 83
    long-to-int v0, p3

    const v1, 0xffff

    and-int/2addr v0, v1

    long-to-int v2, p3

    ushr-int/lit8 v2, v2, 0x10

    xor-int/2addr v0, v2

    .line 84
    long-to-int v2, p1

    and-int/2addr v1, v2

    .line 83
    xor-int/2addr v0, v1

    .line 84
    long-to-int v1, p1

    ushr-int/lit8 v1, v1, 0x10

    .line 83
    xor-int/2addr v0, v1

    .line 84
    return v0
.end method


# virtual methods
.method public final poll(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 23
    if-nez p1, :cond_0

    return-void

    .line 24
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->forcePreviewRolls()V

    .line 25
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/WishesOfTomorrowShinyStarterEnforcer;->forceReceivedStarterShiny()V

    .line 26
    return-void
.end method
