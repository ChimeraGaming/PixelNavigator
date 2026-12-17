.class public final Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;
.super Ljava/lang/Object;
.source "CompressedExpansionShinyStarterEnforcer.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCompressedExpansionShinyStarterEnforcer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CompressedExpansionShinyStarterEnforcer.kt\ncom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,97:1\n1#2:98\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\"\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0008\u0008\u0000\u0018\u0000 \u00192\u00020\u0001:\u0001\u0019BE\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0010\u0008\u0002\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0008\u0018\u00010\n\u0012\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J\u001f\u0010\u0013\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0014\u001a\u00020\u00052\u0006\u0010\u0015\u001a\u00020\u0005H\u0002\u00a2\u0006\u0002\u0010\u0016J\u0018\u0010\u0017\u001a\u00020\u00082\u0006\u0010\u0018\u001a\u00020\u00052\u0006\u0010\u0015\u001a\u00020\u0005H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0008\u0018\u00010\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u000b\u001a\u0004\u0018\u00010\u0008X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000e\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "partyCountAddress",
        "",
        "partyAddress",
        "partySlotSize",
        "",
        "allowedSpeciesIds",
        "",
        "maximumLevel",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILjava/util/Set;Ljava/lang/Integer;)V",
        "Ljava/lang/Integer;",
        "poll",
        "",
        "enabled",
        "",
        "shinyPersonality",
        "original",
        "trainerId",
        "(JJ)Ljava/lang/Long;",
        "shinyValue",
        "personality",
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
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer$Companion;

.field public static final IV_MASK:J = 0x3fffffffL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final IV_WORD_OFFSET:I = 0x48
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final LEVEL_OFFSET:I = 0x54
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MINIMUM_RECORD_SIZE:I = 0x55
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

.field public static final SPECIES_OFFSET:I = 0x20
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final allowedSpeciesIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final maximumLevel:Ljava/lang/Integer;

.field private final partyAddress:J

.field private final partyCountAddress:J

.field private final partySlotSize:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->Companion:Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILjava/util/Set;Ljava/lang/Integer;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    .param p2, "partyCountAddress"    # J
    .param p4, "partyAddress"    # J
    .param p6, "partySlotSize"    # I
    .param p7, "allowedSpeciesIds"    # Ljava/util/Set;
    .param p8, "maximumLevel"    # Ljava/lang/Integer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
            "JJI",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/Integer;",
            ")V"
        }
    .end annotation

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 8
    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->partyCountAddress:J

    .line 9
    iput-wide p4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->partyAddress:J

    .line 10
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->partySlotSize:I

    .line 11
    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->allowedSpeciesIds:Ljava/util/Set;

    .line 12
    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->maximumLevel:Ljava/lang/Integer;

    .line 6
    return-void
.end method

.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILjava/util/Set;Ljava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 10

    .line 6
    and-int/lit8 v0, p9, 0x10

    if-eqz v0, :cond_0

    .line 11
    const/4 v0, 0x0

    move-object v8, v0

    goto :goto_0

    .line 6
    :cond_0
    move-object/from16 v8, p7

    :goto_0
    and-int/lit8 v0, p9, 0x20

    if-eqz v0, :cond_1

    .line 12
    const/16 v0, 0xf

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v9, v0

    goto :goto_1

    .line 6
    :cond_1
    move-object/from16 v9, p8

    :goto_1
    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move/from16 v7, p6

    invoke-direct/range {v1 .. v9}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILjava/util/Set;Ljava/lang/Integer;)V

    .line 13
    return-void
.end method

.method private final shinyPersonality(JJ)Ljava/lang/Long;
    .locals 20
    .param p1, "original"    # J
    .param p3, "trainerId"    # J

    .line 48
    move-wide/from16 v0, p1

    move-wide/from16 v2, p3

    long-to-int v4, v0

    and-int/lit16 v4, v4, 0xff

    .line 49
    .local v4, "lowByte":I
    const/16 v5, 0x19

    int-to-long v5, v5

    rem-long v7, v0, v5

    long-to-int v7, v7

    .line 50
    .local v7, "nature":I
    const/16 v8, 0xa

    int-to-long v8, v8

    rem-long v10, v0, v8

    long-to-int v10, v10

    .line 51
    .local v10, "evolutionRoll":I
    long-to-int v11, v2

    const v12, 0xffff

    and-int/2addr v11, v12

    long-to-int v12, v2

    const/16 v13, 0x10

    ushr-int/2addr v12, v13

    xor-int/2addr v11, v12

    .line 52
    .local v11, "trainerXor":I
    const/4 v12, 0x0

    .local v12, "upperLowByte":I
    :goto_0
    const/16 v14, 0x100

    if-ge v12, v14, :cond_2

    .line 53
    shl-int/lit8 v14, v12, 0x8

    or-int/2addr v14, v4

    .line 54
    .local v14, "low":I
    const/4 v15, 0x0

    .local v15, "shiny":I
    :goto_1
    const/16 v13, 0x8

    if-ge v15, v13, :cond_1

    .line 55
    xor-int v13, v11, v14

    xor-int/2addr v13, v15

    .line 56
    .local v13, "high":I
    int-to-long v0, v13

    const-wide/32 v17, 0xffff

    and-long v0, v0, v17

    const/16 v16, 0x10

    shl-long v0, v0, v16

    int-to-long v2, v14

    and-long v2, v2, v17

    or-long/2addr v0, v2

    .line 57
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

    .line 58
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    return-object v2

    .line 54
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

    .line 52
    .end local v4    # "lowByte":I
    .end local v14    # "low":I
    .end local v15    # "shiny":I
    .restart local v17    # "lowByte":I
    add-int/lit8 v12, v12, 0x1

    move-wide/from16 v0, p1

    move-wide/from16 v2, p3

    move/from16 v13, v16

    goto :goto_0

    .line 62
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

    .line 66
    long-to-int v0, p3

    const v1, 0xffff

    and-int/2addr v0, v1

    long-to-int v2, p3

    ushr-int/lit8 v2, v2, 0x10

    xor-int/2addr v0, v2

    .line 67
    long-to-int v2, p1

    and-int/2addr v1, v2

    .line 66
    xor-int/2addr v0, v1

    .line 67
    long-to-int v1, p1

    ushr-int/lit8 v1, v1, 0x10

    .line 66
    xor-int/2addr v0, v1

    .line 67
    return v0
.end method


# virtual methods
.method private final pollEliteRedux()V
    .locals 10

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->partyCountAddress:J

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-eqz v0, :elite_done

    array-length v1, v0

    if-eq v1, v3, :elite_count_ready

    return-void

    :elite_count_ready
    const/4 v1, 0x0

    aget-byte v2, v0, v1

    and-int/lit16 v2, v2, 0xff

    if-ne v2, v3, :elite_done

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->partyAddress:J

    const/16 v2, 0x4c

    invoke-virtual {v0, v4, v5, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-eqz v0, :elite_done

    array-length v2, v0

    const/16 v4, 0x4c

    if-lt v2, v4, :elite_done

    const/16 v2, 0x10

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v2

    if-lez v2, :elite_done

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->allowedSpeciesIds:Ljava/util/Set;

    if-eqz v4, :elite_species_ready

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :elite_done

    :elite_species_ready
    const/16 v2, 0x3c

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    if-lez v2, :elite_done

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->maximumLevel:Ljava/lang/Integer;

    if-eqz v4, :elite_level_ready

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-gt v2, v4, :elite_done

    :elite_level_ready
    const/16 v2, 0x17

    aget-byte v4, v0, v2

    and-int/lit16 v4, v4, 0xff

    and-int/lit16 v5, v4, 0x3c

    const/16 v6, 0x14

    if-eq v5, v6, :elite_done

    and-int/lit16 v4, v4, -0x3d

    or-int/2addr v4, v6

    int-to-byte v4, v4

    new-array v5, v3, [B

    aput-byte v4, v5, v1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v6, p0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->partyAddress:J

    const-wide/16 v8, 0x17

    add-long/2addr v6, v8

    invoke-virtual {v0, v6, v7, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->write(J[B)Z

    :elite_done
    return-void
.end method

.method public final poll(Z)V
    .locals 23
    .param p1, "enabled"    # Z

    .line 15
    move-object/from16 v0, p0

    if-nez p1, :cond_0

    return-void

    .line 16
    :cond_0
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->partySlotSize:I

    const/16 v2, 0x4c

    if-ne v1, v2, :poll_standard_expansion

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->pollEliteRedux()V

    return-void

    :poll_standard_expansion
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v2, v0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->partyCountAddress:J

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-eqz v1, :cond_d

    invoke-static {v1}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v1

    if-eqz v1, :cond_d

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    .line 17
    .local v1, "count":I
    if-eq v1, v4, :cond_1

    return-void

    .line 18
    :cond_1
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v5, v0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->partyAddress:J

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->partySlotSize:I

    invoke-virtual {v2, v5, v6, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    .line 19
    if-eqz v2, :cond_c

    .line 18
    nop

    .line 19
    move-object v3, v2

    .line 98
    .local v3, "it":[B
    const/4 v5, 0x0

    .line 19
    .local v5, "$i$a$-takeIf-CompressedExpansionShinyStarterEnforcer$poll$original$1":I
    array-length v6, v3

    const/16 v7, 0x55

    const/4 v8, 0x0

    if-lt v6, v7, :cond_2

    move v3, v4

    goto :goto_0

    :cond_2
    move v3, v8

    .end local v3    # "it":[B
    .end local v5    # "$i$a$-takeIf-CompressedExpansionShinyStarterEnforcer$poll$original$1":I
    :goto_0
    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    .line 18
    :goto_1
    if-eqz v2, :cond_c

    .line 20
    .local v2, "original":[B
    const/16 v3, 0x20

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v3

    .line 21
    .local v3, "species":I
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->allowedSpeciesIds:Ljava/util/Set;

    if-eqz v5, :cond_4

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->allowedSpeciesIds:Ljava/util/Set;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    return-void

    .line 22
    :cond_4
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->maximumLevel:Ljava/lang/Integer;

    if-eqz v5, :cond_5

    const/16 v5, 0x54

    aget-byte v5, v2, v5

    and-int/lit16 v5, v5, 0xff

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->maximumLevel:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-le v5, v6, :cond_5

    return-void

    .line 23
    :cond_5
    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v5

    .line 24
    .local v5, "personality":J
    const/4 v7, 0x4

    invoke-static {v2, v7}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v9

    .line 25
    .local v9, "trainerId":J
    invoke-direct {v0, v5, v6, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->shinyValue(JJ)I

    move-result v7

    const/16 v11, 0x8

    if-ge v7, v11, :cond_6

    move v7, v4

    goto :goto_2

    :cond_6
    move v7, v8

    .line 26
    .local v7, "naturallyShiny":Z
    :goto_2
    const/16 v11, 0x1e

    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v12

    .line 27
    .local v12, "modifiers":I
    and-int/lit16 v13, v12, 0x4000

    if-eqz v13, :cond_7

    move v13, v4

    goto :goto_3

    :cond_7
    move v13, v8

    .line 28
    .local v13, "modifierEnabled":Z
    :goto_3
    const/16 v14, 0x48

    invoke-static {v2, v14}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcerKt;->access$u32([BI)J

    move-result-wide v15

    .line 29
    .local v15, "ivWord":J
    const-wide/32 v17, 0x3fffffff

    and-long v19, v15, v17

    cmp-long v19, v19, v17

    if-nez v19, :cond_8

    goto :goto_4

    :cond_8
    move v4, v8

    .line 30
    .local v4, "ivsMaxed":Z
    :goto_4
    if-eqz v7, :cond_9

    if-nez v13, :cond_9

    if-eqz v4, :cond_9

    return-void

    .line 32
    :cond_9
    array-length v14, v2

    invoke-static {v2, v14}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v14

    const-string v11, "copyOf(...)"

    invoke-static {v14, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v11, v14

    .line 33
    .local v11, "updated":[B
    if-nez v7, :cond_b

    .line 34
    invoke-direct {v0, v5, v6, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->shinyPersonality(JJ)Ljava/lang/Long;

    move-result-object v14

    if-eqz v14, :cond_a

    move-wide/from16 v21, v9

    .end local v9    # "trainerId":J
    .local v21, "trainerId":J
    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    const/4 v10, 0x0

    invoke-static {v11, v10, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcerKt;->access$putU32([BIJ)V

    goto :goto_5

    .end local v21    # "trainerId":J
    .restart local v9    # "trainerId":J
    :cond_a
    return-void

    .line 33
    :cond_b
    move-wide/from16 v21, v9

    .line 39
    .end local v9    # "trainerId":J
    .restart local v21    # "trainerId":J
    :goto_5
    nop

    .line 40
    nop

    .line 41
    and-int/lit16 v8, v12, -0x4001

    .line 39
    const/16 v9, 0x1e

    invoke-static {v11, v9, v8}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcerKt;->access$putU16([BII)V

    .line 43
    or-long v8, v15, v17

    const/16 v10, 0x48

    invoke-static {v11, v10, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcerKt;->access$putU32([BIJ)V

    .line 44
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v9, v0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->partyAddress:J

    invoke-virtual {v8, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->write(J[B)Z

    .line 45
    return-void

    .line 19
    .end local v2    # "original":[B
    .end local v3    # "species":I
    .end local v4    # "ivsMaxed":Z
    .end local v5    # "personality":J
    .end local v7    # "naturallyShiny":Z
    .end local v11    # "updated":[B
    .end local v12    # "modifiers":I
    .end local v13    # "modifierEnabled":Z
    .end local v15    # "ivWord":J
    .end local v21    # "trainerId":J
    :cond_c
    return-void

    .line 16
    .end local v1    # "count":I
    :cond_d
    return-void
.end method
