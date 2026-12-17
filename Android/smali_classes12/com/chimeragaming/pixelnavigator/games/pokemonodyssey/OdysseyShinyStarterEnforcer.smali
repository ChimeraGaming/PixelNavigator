.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;
.super Ljava/lang/Object;
.source "OdysseyShinyStarterEnforcer.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Status;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nOdysseyShinyStarterEnforcer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 OdysseyShinyStarterEnforcer.kt\ncom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,140:1\n1#2:141\n1557#3:142\n1628#3,3:143\n1557#3:146\n1628#3,3:147\n1755#3,3:150\n1557#3:153\n1628#3,3:154\n1734#3,3:157\n1872#3,3:160\n*S KotlinDebug\n*F\n+ 1 OdysseyShinyStarterEnforcer.kt\ncom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer\n*L\n23#1:142\n23#1:143,3\n27#1:146\n27#1:147,3\n28#1:150,3\n33#1:153\n33#1:154,3\n34#1:157,3\n41#1:160,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0007\n\u0002\u0010\u0008\n\u0002\u0008\u0004\u0008\u0000\u0018\u0000 \u001c2\u00020\u0001:\u0003\u001a\u001b\u001cB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u0008\u001a\u0004\u0018\u00010\t2\u0006\u0010\n\u001a\u00020\u0007J\u0012\u0010\u000b\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\r\u001a\u00020\u000eH\u0002J\u0012\u0010\u000f\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\r\u001a\u00020\u000eH\u0002J\u001f\u0010\u0010\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u0011H\u0002\u00a2\u0006\u0002\u0010\u0014J\u0018\u0010\u0015\u001a\u00020\u00072\u0006\u0010\u0016\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u0011H\u0002J\u000c\u0010\u0017\u001a\u00020\u0007*\u00020\u000eH\u0002J\u000c\u0010\u0018\u001a\u00020\u0019*\u00020\u000eH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "reportedVerified",
        "",
        "poll",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;",
        "enabled",
        "inspect",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Status;",
        "pokemon",
        "",
        "makeShinyWithMaxIvs",
        "shinyPersonality",
        "",
        "original",
        "trainerId",
        "(JJ)Ljava/lang/Long;",
        "isShiny",
        "personality",
        "hasValidPartyIdentity",
        "speciesId",
        "",
        "Status",
        "Result",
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
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Companion;

.field private static final IV_MASK:J = 0x3fffffffL

.field private static final IV_WORD_OFFSET:I = 0x48

.field private static final LEVEL_OFFSET:I = 0x54

.field private static final MAXIMUM_STARTER_LEVEL:I = 0xf

.field private static final MINIMUM_RECORD_SIZE:I = 0x55

.field private static final SHINY_MODIFIER_MASK:I = 0x4000

.field private static final SHINY_MODIFIER_WORD_OFFSET:I = 0x1e

.field private static final SPECIES_OFFSET:I = 0x20

.field private static final STARTER_PARTY_SIZE:I = 0x2

.field private static final STARTER_SPECIES_IDS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private reportedVerified:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Companion;

    .line 126
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Integer;

    const/16 v1, 0x161

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/16 v1, 0x162

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->STARTER_SPECIES_IDS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method private final hasValidPartyIdentity([B)Z
    .locals 4
    .param p1, "$this$hasValidPartyIdentity"    # [B

    .line 104
    array-length v0, p1

    const/16 v1, 0x55

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    .line 105
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->STARTER_SPECIES_IDS:Ljava/util/Set;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->speciesId([B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 106
    const/16 v0, 0x54

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    if-gt v1, v0, :cond_0

    const/16 v3, 0x10

    if-ge v0, v3, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    nop

    :goto_1
    return v2
.end method

.method private final inspect([B)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Status;
    .locals 18
    .param p1, "pokemon"    # [B

    .line 49
    move-object/from16 v0, p1

    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->hasValidPartyIdentity([B)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    return-object v1

    .line 50
    :cond_0
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v2

    .line 51
    .local v2, "personality":J
    const/4 v4, 0x4

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v4

    .line 52
    .local v4, "trainerId":J
    move-object/from16 v6, p0

    invoke-direct {v6, v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->isShiny(JJ)Z

    move-result v7

    .line 53
    .local v7, "naturallyShiny":Z
    const/16 v8, 0x1e

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v8

    and-int/lit16 v8, v8, 0x4000

    const/4 v9, 0x1

    if-eqz v8, :cond_1

    move v8, v9

    goto :goto_0

    :cond_1
    move v8, v1

    .line 54
    .local v8, "modifierEnabled":Z
    :goto_0
    const/16 v10, 0x48

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v10

    .line 55
    .local v10, "ivWord":J
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Status;

    .line 56
    xor-int v13, v7, v8

    .line 57
    const-wide/32 v14, 0x3fffffff

    and-long v16, v10, v14

    cmp-long v14, v16, v14

    if-nez v14, :cond_2

    move v1, v9

    .line 55
    :cond_2
    invoke-direct {v12, v13, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Status;-><init>(ZZ)V

    return-object v12
.end method

.method private final isShiny(JJ)Z
    .locals 3
    .param p1, "personality"    # J
    .param p3, "trainerId"    # J

    .line 98
    long-to-int v0, p3

    const v1, 0xffff

    and-int/2addr v0, v1

    long-to-int v2, p3

    ushr-int/lit8 v2, v2, 0x10

    xor-int/2addr v0, v2

    .line 99
    long-to-int v2, p1

    and-int/2addr v1, v2

    .line 98
    xor-int/2addr v0, v1

    .line 99
    long-to-int v1, p1

    ushr-int/lit8 v1, v1, 0x10

    .line 98
    xor-int/2addr v0, v1

    .line 100
    .local v0, "value":I
    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private final makeShinyWithMaxIvs([B)[B
    .locals 11
    .param p1, "pokemon"    # [B

    .line 62
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->hasValidPartyIdentity([B)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 63
    :cond_0
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v2

    .line 64
    .local v2, "oldPersonality":J
    const/4 v4, 0x4

    invoke-static {p1, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v4

    .line 65
    .local v4, "trainerId":J
    array-length v6, p1

    invoke-static {p1, v6}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v6

    const-string v7, "copyOf(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    .local v6, "result":[B
    invoke-direct {p0, v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->isShiny(JJ)Z

    move-result v7

    if-nez v7, :cond_2

    .line 67
    invoke-direct {p0, v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->shinyPersonality(JJ)Ljava/lang/Long;

    move-result-object v7

    if-eqz v7, :cond_1

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-static {v6, v0, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcerKt;->access$putU32([BIJ)V

    goto :goto_0

    :cond_1
    return-object v1

    .line 69
    :cond_2
    :goto_0
    const/16 v0, 0x1e

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v1

    .line 70
    .local v1, "modifiers":I
    and-int/lit16 v7, v1, -0x4001

    invoke-static {v6, v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcerKt;->access$putU16([BII)V

    .line 71
    const/16 v0, 0x48

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v7

    const-wide/32 v9, 0x3fffffff

    or-long/2addr v7, v9

    invoke-static {v6, v0, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcerKt;->access$putU32([BIJ)V

    .line 72
    return-object v6
.end method

.method private final shinyPersonality(JJ)Ljava/lang/Long;
    .locals 21
    .param p1, "original"    # J
    .param p3, "trainerId"    # J

    .line 76
    move-wide/from16 v0, p1

    move-wide/from16 v2, p3

    const/16 v4, 0x19

    int-to-long v4, v4

    rem-long v6, v0, v4

    long-to-int v6, v6

    .line 77
    .local v6, "targetNature":I
    const-wide/16 v7, 0x1

    and-long v9, v0, v7

    long-to-int v9, v9

    .line 78
    .local v9, "targetAbility":I
    const/16 v10, 0xa

    int-to-long v10, v10

    rem-long v12, v0, v10

    long-to-int v12, v12

    .line 79
    .local v12, "targetEvolutionRoll":I
    long-to-int v13, v0

    and-int/lit16 v13, v13, 0xff

    .line 80
    .local v13, "originalLowByte":I
    long-to-int v14, v2

    const v15, 0xffff

    and-int/2addr v14, v15

    .line 81
    .local v14, "tidLow":I
    long-to-int v7, v2

    const/16 v8, 0x10

    ushr-int/2addr v7, v8

    and-int/2addr v7, v15

    .line 82
    .local v7, "tidHigh":I
    const/4 v15, 0x0

    .local v15, "upperLowByte":I
    :goto_0
    const/16 v8, 0x100

    if-ge v15, v8, :cond_2

    .line 83
    shl-int/lit8 v8, v15, 0x8

    or-int/2addr v8, v13

    .line 84
    .local v8, "low":I
    const/16 v17, 0x0

    move/from16 v0, v17

    .local v0, "shinyValue":I
    :goto_1
    const/16 v1, 0x8

    if-ge v0, v1, :cond_1

    .line 85
    xor-int v1, v8, v14

    xor-int/2addr v1, v7

    xor-int/2addr v1, v0

    .line 86
    .local v1, "high":I
    int-to-long v2, v8

    move/from16 v17, v7

    move/from16 v18, v8

    .end local v7    # "tidHigh":I
    .end local v8    # "low":I
    .local v17, "tidHigh":I
    .local v18, "low":I
    int-to-long v7, v1

    const/16 v16, 0x10

    shl-long v7, v7, v16

    or-long/2addr v2, v7

    const-wide v7, 0xffffffffL

    and-long/2addr v2, v7

    .line 87
    .local v2, "candidate":J
    nop

    .line 88
    rem-long v7, v2, v4

    move-wide/from16 v19, v4

    int-to-long v4, v6

    cmp-long v4, v7, v4

    if-nez v4, :cond_0

    .line 89
    const-wide/16 v4, 0x1

    and-long v7, v2, v4

    long-to-int v7, v7

    if-ne v7, v9, :cond_0

    .line 90
    rem-long v7, v2, v10

    int-to-long v4, v12

    cmp-long v4, v7, v4

    if-nez v4, :cond_0

    .line 91
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    return-object v4

    .line 84
    .end local v1    # "high":I
    .end local v2    # "candidate":J
    :cond_0
    add-int/lit8 v0, v0, 0x1

    move-wide/from16 v2, p3

    move/from16 v7, v17

    move/from16 v8, v18

    move-wide/from16 v4, v19

    goto :goto_1

    .end local v17    # "tidHigh":I
    .end local v18    # "low":I
    .restart local v7    # "tidHigh":I
    .restart local v8    # "low":I
    :cond_1
    move-wide/from16 v19, v4

    move/from16 v17, v7

    move/from16 v18, v8

    const/16 v16, 0x10

    .line 82
    .end local v0    # "shinyValue":I
    .end local v7    # "tidHigh":I
    .end local v8    # "low":I
    .restart local v17    # "tidHigh":I
    add-int/lit8 v15, v15, 0x1

    move-wide/from16 v0, p1

    move-wide/from16 v2, p3

    move/from16 v8, v16

    goto :goto_0

    .line 94
    .end local v15    # "upperLowByte":I
    .end local v17    # "tidHigh":I
    .restart local v7    # "tidHigh":I
    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private final speciesId([B)I
    .locals 2
    .param p1, "$this$speciesId"    # [B

    .line 109
    array-length v0, p1

    const/16 v1, 0x22

    if-lt v0, v1, :cond_0

    const/16 v0, 0x20

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public final poll(Z)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;
    .locals 23
    .param p1, "enabled"    # Z

    .line 10
    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez p1, :cond_0

    .line 11
    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->reportedVerified:Z

    .line 12
    return-object v1

    .line 14
    :cond_0
    nop

    .line 15
    nop

    .line 14
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v4, 0x2024029

    const/4 v6, 0x1

    invoke-virtual {v3, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v3

    .line 15
    if-eqz v3, :cond_18

    .line 14
    nop

    .line 15
    invoke-static {v3}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v3

    if-eqz v3, :cond_18

    .line 14
    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    .line 15
    nop

    .line 14
    nop

    .line 15
    and-int/lit16 v3, v3, 0xff

    .line 14
    nop

    .line 16
    .local v3, "partyCount":I
    const/4 v4, 0x2

    if-eq v3, v4, :cond_1

    .line 17
    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->reportedVerified:Z

    .line 18
    return-object v1

    .line 20
    :cond_1
    mul-int/lit8 v4, v3, 0x64

    .line 21
    .local v4, "byteCount":I
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v7, 0x2024284

    invoke-virtual {v5, v7, v8, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v5

    .line 22
    if-eqz v5, :cond_17

    .line 21
    nop

    .line 22
    move-object v9, v5

    .line 141
    .local v9, "it":[B
    const/4 v10, 0x0

    .line 22
    .local v10, "$i$a$-takeIf-OdysseyShinyStarterEnforcer$poll$original$1":I
    array-length v11, v9

    if-lt v11, v4, :cond_2

    move v9, v6

    goto :goto_0

    :cond_2
    move v9, v2

    .end local v9    # "it":[B
    .end local v10    # "$i$a$-takeIf-OdysseyShinyStarterEnforcer$poll$original$1":I
    :goto_0
    if-eqz v9, :cond_3

    goto :goto_1

    :cond_3
    move-object v5, v1

    .line 21
    :goto_1
    if-eqz v5, :cond_17

    .line 23
    .local v5, "original":[B
    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 142
    .local v10, "$i$f$map":I
    new-instance v11, Ljava/util/ArrayList;

    const/16 v12, 0xa

    invoke-static {v9, v12}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v11, v13}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v11, Ljava/util/Collection;

    .local v11, "destination$iv$iv":Ljava/util/Collection;
    move-object v13, v9

    .local v13, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 143
    .local v14, "$i$f$mapTo":I
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_2
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_4

    move-object/from16 v16, v15

    check-cast v16, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v16 .. v16}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v16

    .line 144
    .local v16, "item$iv$iv":I
    move/from16 v17, v16

    .local v17, "slot":I
    const/16 v18, 0x0

    .line 24
    .local v18, "$i$a$-map-OdysseyShinyStarterEnforcer$poll$records$1":I
    mul-int/lit8 v7, v17, 0x64

    .line 25
    .local v7, "start":I
    add-int/lit8 v8, v7, 0x64

    invoke-static {v5, v7, v8}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v8

    .line 144
    .end local v7    # "start":I
    .end local v17    # "slot":I
    .end local v18    # "$i$a$-map-OdysseyShinyStarterEnforcer$poll$records$1":I
    invoke-interface {v11, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const-wide/32 v7, 0x2024284

    goto :goto_2

    .line 145
    .end local v16    # "item$iv$iv":I
    :cond_4
    nop

    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v13    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$mapTo":I
    move-object v7, v11

    check-cast v7, Ljava/util/List;

    .line 142
    nop

    .line 23
    .end local v9    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$map":I
    nop

    .line 27
    .local v7, "records":Ljava/util/List;
    move-object v8, v7

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 146
    .local v9, "$i$f$map":I
    new-instance v10, Ljava/util/ArrayList;

    invoke-static {v8, v12}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v10, Ljava/util/Collection;

    .local v10, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v8

    .local v11, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 147
    .local v13, "$i$f$mapTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_3
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_5

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 148
    .local v15, "item$iv$iv":Ljava/lang/Object;
    move-object v2, v15

    check-cast v2, [B

    .local v2, "it":[B
    const/16 v17, 0x0

    .line 27
    .local v17, "$i$a$-map-OdysseyShinyStarterEnforcer$poll$1":I
    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->speciesId([B)I

    move-result v2

    .end local v2    # "it":[B
    .end local v17    # "$i$a$-map-OdysseyShinyStarterEnforcer$poll$1":I
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 148
    invoke-interface {v10, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    goto :goto_3

    .line 149
    .end local v15    # "item$iv$iv":Ljava/lang/Object;
    :cond_5
    nop

    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$mapTo":I
    move-object v2, v10

    check-cast v2, Ljava/util/List;

    .line 146
    nop

    .line 27
    .end local v8    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$map":I
    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v2

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->STARTER_SPECIES_IDS:Ljava/util/Set;

    invoke-static {v2, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 28
    move-object v2, v7

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 150
    .local v8, "$i$f$any":I
    instance-of v9, v2, Ljava/util/Collection;

    if-eqz v9, :cond_6

    move-object v9, v2

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_6

    const/4 v2, 0x0

    goto :goto_4

    .line 151
    :cond_6
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, [B

    .local v11, "it":[B
    const/4 v13, 0x0

    .line 28
    .local v13, "$i$a$-any-OdysseyShinyStarterEnforcer$poll$2":I
    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->hasValidPartyIdentity([B)Z

    move-result v14

    .line 151
    .end local v11    # "it":[B
    .end local v13    # "$i$a$-any-OdysseyShinyStarterEnforcer$poll$2":I
    if-nez v14, :cond_7

    move v2, v6

    goto :goto_4

    .line 152
    .end local v10    # "element$iv":Ljava/lang/Object;
    :cond_8
    const/4 v2, 0x0

    .line 28
    .end local v2    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$any":I
    :goto_4
    if-eqz v2, :cond_9

    goto/16 :goto_a

    .line 33
    :cond_9
    move-object v2, v7

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 153
    .local v8, "$i$f$map":I
    new-instance v9, Ljava/util/ArrayList;

    invoke-static {v2, v12}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v9, Ljava/util/Collection;

    .local v9, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v2

    .local v10, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 154
    .local v11, "$i$f$mapTo":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_5
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_b

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 155
    .local v13, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, [B

    .local v14, "it":[B
    const/4 v15, 0x0

    .line 33
    .local v15, "$i$a$-map-OdysseyShinyStarterEnforcer$poll$statuses$1":I
    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->inspect([B)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Status;

    move-result-object v6

    if-nez v6, :cond_a

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;->FAILED:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;

    return-object v1

    .line 155
    .end local v14    # "it":[B
    .end local v15    # "$i$a$-map-OdysseyShinyStarterEnforcer$poll$statuses$1":I
    :cond_a
    invoke-interface {v9, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v6, 0x1

    goto :goto_5

    .line 156
    .end local v13    # "item$iv$iv":Ljava/lang/Object;
    :cond_b
    nop

    .end local v9    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$mapTo":I
    move-object v6, v9

    check-cast v6, Ljava/util/List;

    .line 153
    nop

    .line 33
    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$map":I
    move-object v2, v6

    .line 34
    .local v2, "statuses":Ljava/util/List;
    move-object v6, v2

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$all$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 157
    .local v8, "$i$f$all":I
    instance-of v9, v6, Ljava/util/Collection;

    if-eqz v9, :cond_c

    move-object v9, v6

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_c

    const/4 v6, 0x1

    goto :goto_7

    .line 158
    :cond_c
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_d
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_f

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Status;

    .local v11, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Status;
    const/4 v12, 0x0

    .line 34
    .local v12, "$i$a$-all-OdysseyShinyStarterEnforcer$poll$3":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Status;->isShiny()Z

    move-result v13

    if-eqz v13, :cond_e

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Status;->getHasMaxIvs()Z

    move-result v13

    if-eqz v13, :cond_e

    const/4 v11, 0x1

    goto :goto_6

    :cond_e
    const/4 v11, 0x0

    .line 158
    .end local v11    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Status;
    .end local v12    # "$i$a$-all-OdysseyShinyStarterEnforcer$poll$3":I
    :goto_6
    if-nez v11, :cond_d

    const/4 v6, 0x0

    goto :goto_7

    .line 159
    .end local v10    # "element$iv":Ljava/lang/Object;
    :cond_f
    const/4 v6, 0x1

    .line 34
    .end local v6    # "$this$all$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$all":I
    :goto_7
    if-eqz v6, :cond_11

    .line 35
    iget-boolean v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->reportedVerified:Z

    if-eqz v6, :cond_10

    return-object v1

    .line 36
    :cond_10
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->reportedVerified:Z

    .line 37
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;->VERIFIED:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;

    return-object v1

    .line 39
    :cond_11
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->reportedVerified:Z

    .line 40
    array-length v1, v5

    invoke-static {v5, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    const-string v6, "copyOf(...)"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    .local v1, "updated":[B
    move-object v6, v7

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 160
    .local v15, "$i$f$forEachIndexed":I
    const/4 v8, 0x0

    .line 161
    .local v8, "index$iv":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_8
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_14

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .local v17, "item$iv":Ljava/lang/Object;
    add-int/lit8 v18, v8, 0x1

    .end local v8    # "index$iv":I
    .local v18, "index$iv":I
    if-gez v8, :cond_12

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_12
    move-object/from16 v14, v17

    check-cast v14, [B

    .local v14, "record":[B
    move/from16 v19, v8

    .local v19, "slot":I
    const/16 v20, 0x0

    .line 42
    .local v20, "$i$a$-forEachIndexed-OdysseyShinyStarterEnforcer$poll$4":I
    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->makeShinyWithMaxIvs([B)[B

    move-result-object v8

    if-nez v8, :cond_13

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;->FAILED:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;

    return-object v8

    .line 43
    .local v8, "transformed":[B
    :cond_13
    mul-int/lit8 v10, v19, 0x64

    const/16 v13, 0xc

    const/16 v21, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v9, v1

    move-object/from16 v22, v14

    .end local v14    # "record":[B
    .local v22, "record":[B
    move-object/from16 v14, v21

    invoke-static/range {v8 .. v14}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 44
    nop

    .line 161
    .end local v8    # "transformed":[B
    .end local v19    # "slot":I
    .end local v20    # "$i$a$-forEachIndexed-OdysseyShinyStarterEnforcer$poll$4":I
    .end local v22    # "record":[B
    move/from16 v8, v18

    .end local v17    # "item$iv":Ljava/lang/Object;
    goto :goto_8

    .line 162
    .end local v18    # "index$iv":I
    .local v8, "index$iv":I
    :cond_14
    nop

    .line 45
    .end local v6    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v8    # "index$iv":I
    .end local v15    # "$i$f$forEachIndexed":I
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v8, 0x2024284

    invoke-virtual {v6, v8, v9, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->write(J[B)Z

    move-result v6

    if-eqz v6, :cond_15

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;->APPLIED:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;

    goto :goto_9

    :cond_15
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;->FAILED:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;

    :goto_9
    return-object v6

    .line 30
    .end local v1    # "updated":[B
    .end local v2    # "statuses":Ljava/util/List;
    :cond_16
    :goto_a
    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->reportedVerified:Z

    .line 31
    return-object v1

    .line 22
    .end local v5    # "original":[B
    .end local v7    # "records":Ljava/util/List;
    :cond_17
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;->FAILED:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;

    return-object v1

    .line 15
    .end local v3    # "partyCount":I
    .end local v4    # "byteCount":I
    :cond_18
    return-object v1
.end method
