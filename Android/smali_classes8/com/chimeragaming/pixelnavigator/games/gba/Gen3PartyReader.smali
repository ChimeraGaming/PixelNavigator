.class public final Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;
.super Ljava/lang/Object;
.source "Gen3PartyReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;,
        Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;,
        Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGen3PartyReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Gen3PartyReader.kt\ncom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,168:1\n1#2:169\n1#2:180\n1611#3,9:170\n1863#3:179\n1864#3:181\n1620#3:182\n1557#3:183\n1628#3,3:184\n*S KotlinDebug\n*F\n+ 1 Gen3PartyReader.kt\ncom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader\n*L\n34#1:180\n34#1:170,9\n34#1:179\n34#1:181\n34#1:182\n46#1:183\n46#1:184,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0012\n\u0002\u0008\u000c\u0018\u0000 !2\u00020\u0001:\u0003\u001f !B;\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\n\u0012\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0004\u0008\r\u0010\u000eJ\u000e\u0010\u000f\u001a\n\u0012\u0004\u0012\u00020\u0011\u0018\u00010\u0010J\u000e\u0010\u0012\u001a\n\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u0010J\u000c\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0010J\u0012\u0010\u0014\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u0015\u001a\u00020\u0016H\u0002J\u0018\u0010\u0017\u001a\u00020\u00082\u0006\u0010\u0018\u001a\u00020\u00052\u0006\u0010\u0019\u001a\u00020\u0005H\u0002J\'\u0010\u001a\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0018\u001a\u00020\u00052\u0006\u0010\u0019\u001a\u00020\u0005H\u0002\u00a2\u0006\u0002\u0010\u001bJ\u0017\u0010\u001c\u001a\u0004\u0018\u00010\u00082\u0006\u0010\u0015\u001a\u00020\u0016H\u0002\u00a2\u0006\u0002\u0010\u001dJ\u0017\u0010\u001e\u001a\u0004\u0018\u00010\u00082\u0006\u0010\u0015\u001a\u00020\u0016H\u0002\u00a2\u0006\u0002\u0010\u001dR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "countAddress",
        "",
        "partyAddress",
        "slotSize",
        "",
        "format",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;",
        "requireValidChecksum",
        "",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;Z)V",
        "readPartyOrNull",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
        "readSpeciesOrNull",
        "readSpecies",
        "inspect",
        "bytes",
        "",
        "shinyValue",
        "personality",
        "trainerId",
        "cloverExplicitShiny",
        "([BJJ)Ljava/lang/Boolean;",
        "standardSpecies",
        "([B)Ljava/lang/Integer;",
        "compressedSpecies",
        "Format",
        "PartyPokemon",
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
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Companion;

.field private static final SUBSTRUCTURE_ORDERS:[[I


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final countAddress:J

.field private final format:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

.field private final partyAddress:J

.field private final requireValidChecksum:Z

.field private final slotSize:I

.field public gameId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 28

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Companion;

    .line 121
    nop

    .line 122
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

    .line 123
    filled-new-array {v0, v3, v1, v2}, [I

    move-result-object v8

    .line 122
    nop

    .line 123
    filled-new-array {v0, v3, v2, v1}, [I

    move-result-object v9

    .line 122
    nop

    .line 123
    filled-new-array {v1, v0, v2, v3}, [I

    move-result-object v10

    .line 122
    nop

    .line 123
    filled-new-array {v1, v0, v3, v2}, [I

    move-result-object v11

    .line 122
    nop

    .line 124
    filled-new-array {v1, v2, v0, v3}, [I

    move-result-object v12

    .line 122
    nop

    .line 124
    filled-new-array {v1, v2, v3, v0}, [I

    move-result-object v13

    .line 122
    nop

    .line 124
    filled-new-array {v1, v3, v0, v2}, [I

    move-result-object v14

    .line 122
    nop

    .line 124
    filled-new-array {v1, v3, v2, v0}, [I

    move-result-object v15

    .line 122
    nop

    .line 125
    filled-new-array {v2, v0, v1, v3}, [I

    move-result-object v16

    .line 122
    nop

    .line 125
    filled-new-array {v2, v0, v3, v1}, [I

    move-result-object v17

    .line 122
    nop

    .line 125
    filled-new-array {v2, v1, v0, v3}, [I

    move-result-object v18

    .line 122
    nop

    .line 125
    filled-new-array {v2, v1, v3, v0}, [I

    move-result-object v19

    .line 122
    nop

    .line 126
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v20

    .line 122
    nop

    .line 126
    filled-new-array {v2, v3, v1, v0}, [I

    move-result-object v21

    .line 122
    nop

    .line 126
    filled-new-array {v3, v0, v1, v2}, [I

    move-result-object v22

    .line 122
    nop

    .line 126
    filled-new-array {v3, v0, v2, v1}, [I

    move-result-object v23

    .line 122
    nop

    .line 127
    filled-new-array {v3, v1, v0, v2}, [I

    move-result-object v24

    .line 122
    nop

    .line 127
    filled-new-array {v3, v1, v2, v0}, [I

    move-result-object v25

    .line 122
    nop

    .line 127
    filled-new-array {v3, v2, v0, v1}, [I

    move-result-object v26

    .line 122
    nop

    .line 127
    filled-new-array {v3, v2, v1, v0}, [I

    move-result-object v27

    filled-new-array/range {v4 .. v27}, [[I

    move-result-object v0

    .line 122
    nop

    .line 121
    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->SUBSTRUCTURE_ORDERS:[[I

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;Z)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    .param p2, "countAddress"    # J
    .param p4, "partyAddress"    # J
    .param p6, "slotSize"    # I
    .param p7, "format"    # Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;
    .param p8, "requireValidChecksum"    # Z

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "format"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 9
    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->countAddress:J

    .line 10
    iput-wide p4, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->partyAddress:J

    .line 11
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->slotSize:I

    .line 12
    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->format:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    .line 13
    iput-boolean p8, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->requireValidChecksum:Z

    .line 7
    return-void
.end method

.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 10

    .line 7
    and-int/lit8 v0, p9, 0x10

    if-eqz v0, :cond_0

    .line 12
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->STANDARD_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    move-object v8, v0

    goto :goto_0

    .line 7
    :cond_0
    move-object/from16 v8, p7

    :goto_0
    and-int/lit8 v0, p9, 0x20

    if-eqz v0, :cond_1

    .line 13
    const/4 v0, 0x0

    move v9, v0

    goto :goto_1

    .line 7
    :cond_1
    move/from16 v9, p8

    :goto_1
    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move/from16 v7, p6

    invoke-direct/range {v1 .. v9}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;Z)V

    .line 14
    return-void
.end method

.method private final cloverExplicitShiny([BJJ)Ljava/lang/Boolean;
    .locals 15
    .param p1, "bytes"    # [B
    .param p2, "personality"    # J
    .param p4, "trainerId"    # J

    .line 81
    move-object/from16 v0, p1

    array-length v1, v0

    const/16 v2, 0x50

    const/4 v3, 0x0

    if-ge v1, v2, :cond_0

    return-object v3

    .line 82
    :cond_0
    xor-long v1, p2, p4

    .line 83
    .local v1, "key":J
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->SUBSTRUCTURE_ORDERS:[[I

    const/16 v5, 0x18

    int-to-long v6, v5

    rem-long v6, p2, v6

    long-to-int v6, v6

    aget-object v4, v4, v6

    .line 84
    .local v4, "order":[I
    const/4 v6, 0x0

    invoke-static {v4, v6}, Lkotlin/collections/ArraysKt;->indexOf([II)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    .line 169
    .local v8, "it":I
    const/4 v9, 0x0

    .line 84
    .local v9, "$i$a$-takeIf-Gen3PartyReader$cloverExplicitShiny$growthPhysicalIndex$1":I
    const/4 v10, 0x1

    if-ltz v8, :cond_1

    move v8, v10

    goto :goto_0

    :cond_1
    move v8, v6

    .end local v8    # "it":I
    .end local v9    # "$i$a$-takeIf-Gen3PartyReader$cloverExplicitShiny$growthPhysicalIndex$1":I
    :goto_0
    if-eqz v8, :cond_2

    goto :goto_1

    :cond_2
    move-object v7, v3

    :goto_1
    if-eqz v7, :cond_4

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 85
    .local v3, "growthPhysicalIndex":I
    mul-int/lit8 v7, v3, 0xc

    add-int/lit8 v7, v7, 0x20

    add-int/lit8 v7, v7, 0x8

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReaderKt;->access$u32([BI)J

    move-result-wide v7

    .line 86
    .local v7, "encryptedWord":J
    xor-long v11, v7, v1

    .line 87
    .local v11, "logicalWord":J
    ushr-long v13, v11, v5

    long-to-int v5, v13

    and-int/2addr v5, v10

    if-eqz v5, :cond_3

    move v6, v10

    :cond_3
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    return-object v5

    .line 84
    .end local v3    # "growthPhysicalIndex":I
    .end local v7    # "encryptedWord":J
    .end local v11    # "logicalWord":J
    :cond_4
    return-object v3
.end method

.method private final compressedSpecies([B)Ljava/lang/Integer;
    .locals 2
    .param p1, "bytes"    # [B

    .line 112
    array-length v0, p1

    const/16 v1, 0x22

    if-ge v0, v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 116
    :cond_0
    const/16 v0, 0x20

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReaderKt;->access$u16([BI)I

    move-result v0

    and-int/lit16 v0, v0, 0x7ff

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method private final inspect([B)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    .locals 13

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->gameId:Ljava/lang/String;
    const-string v1, "pokemon_monomyth"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :monomyth_party_codec_done
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->inspect([B)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    return-object v0
    :monomyth_party_codec_done
    .param p1, "bytes"    # [B

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->gameId:Ljava/lang/String;

    const-string v1, "pokemon_elite_redux"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :elite_redux_done

    array-length v0, p1

    const/16 v1, 0x4c

    if-lt v0, v1, :elite_redux_invalid

    const/16 v0, 0x10

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReaderKt;->access$u16([BI)I

    move-result v0

    if-lez v0, :elite_redux_invalid

    const/16 v1, 0x14

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReaderKt;->access$u32([BI)J

    move-result-wide v1

    const/16 v3, 0x1a

    ushr-long/2addr v1, v3

    const-wide/16 v3, 0x3

    and-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :elite_redux_normal

    const/4 v1, 0x1

    goto :elite_redux_shiny_done

    :elite_redux_normal
    const/4 v1, 0x0

    :elite_redux_shiny_done
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    invoke-direct {v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;-><init>(IZ)V

    const/16 v0, 0x26

    const/16 v1, 0xa

    invoke-static {p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->nickname:Ljava/lang/String;

    const/16 v0, 0x14

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReaderKt;->access$u32([BI)J

    move-result-wide v0

    const-wide/32 v3, 0x8000

    and-long/2addr v0, v3

    const-wide/16 v3, 0x0

    cmp-long v0, v0, v3

    if-eqz v0, :elite_redux_return

    const/4 v0, 0x1

    iput-boolean v0, v2, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->egg:Z

    :elite_redux_return
    return-object v2

    :elite_redux_invalid
    const/4 v0, 0x0

    return-object v0

    :elite_redux_done

    .line 52
    array-length v0, p1

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-ge v0, v2, :cond_0

    return-object v1

    .line 53
    :cond_0
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReaderKt;->access$u32([BI)J

    move-result-wide v9

    .line 54
    .local v9, "personality":J
    const/4 v3, 0x4

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReaderKt;->access$u32([BI)J

    move-result-wide v11

    .line 55
    .local v11, "trainerId":J
    invoke-direct {p0, v9, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->shinyValue(JJ)I

    move-result v3

    const/4 v4, 0x1

    if-ge v3, v2, :cond_1

    move v2, v4

    goto :goto_0

    :cond_1
    move v2, v0

    .line 56
    .local v2, "naturalShiny":Z
    :goto_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->format:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->ordinal()I

    move-result v3

    aget v3, v5, v3

    const/16 v5, 0x1e

    const/16 v6, 0x1f

    packed-switch v3, :pswitch_data_0

    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 70
    :pswitch_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec;->inspect([B)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;

    move-result-object v0

    if-eqz v0, :cond_2

    .local v0, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;
    const/4 v1, 0x0

    .line 71
    .local v1, "$i$a$-let-Gen3PartyReader$inspect$1":I
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->getSpeciesId()I

    move-result v4

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->isShiny()Z

    move-result v5

    invoke-direct {v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;-><init>(IZ)V

    .line 70
    .end local v0    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;
    .end local v1    # "$i$a$-let-Gen3PartyReader$inspect$1":I
    goto/16 :goto_2

    .line 72
    :cond_2
    return-object v1

    .line 67
    :pswitch_1
    array-length v3, p1

    if-le v3, v6, :cond_3

    invoke-static {p1, v5}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReaderKt;->access$u16([BI)I

    move-result v3

    and-int/lit16 v3, v3, 0x4000

    if-eqz v3, :cond_3

    move v0, v4

    .line 68
    .local v0, "modifier":Z
    :cond_3
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->standardSpecies([B)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v1

    and-int/lit16 v1, v1, 0x7ff

    xor-int v4, v2, v0

    invoke-direct {v3, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;-><init>(IZ)V

    .end local v0    # "modifier":Z
    goto :goto_2

    .restart local v0    # "modifier":Z
    :cond_4
    return-object v1

    .line 63
    .end local v0    # "modifier":Z
    :pswitch_2
    array-length v3, p1

    if-le v3, v6, :cond_5

    invoke-static {p1, v5}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReaderKt;->access$u16([BI)I

    move-result v3

    and-int/lit16 v3, v3, 0x4000

    if-eqz v3, :cond_5

    move v0, v4

    .line 64
    .restart local v0    # "modifier":Z
    :cond_5
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->compressedSpecies([B)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v1

    xor-int v4, v2, v0

    invoke-direct {v3, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;-><init>(IZ)V

    .end local v0    # "modifier":Z
    goto :goto_2

    .restart local v0    # "modifier":Z
    :cond_6
    return-object v1

    .line 58
    .end local v0    # "modifier":Z
    :pswitch_3
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    .line 59
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->standardSpecies([B)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_8

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 60
    move-object v3, p0

    move-object v4, p1

    move-wide v5, v9

    move-wide v7, v11

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->cloverExplicitShiny([BJJ)Ljava/lang/Boolean;

    move-result-object v3

    if-eqz v3, :cond_7

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_1

    :cond_7
    move v3, v2

    .line 58
    :goto_1
    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;-><init>(IZ)V

    move-object v3, v0

    goto :goto_2

    .line 59
    :cond_8
    return-object v1

    .line 57
    :pswitch_4
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->standardSpecies([B)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {v3, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;-><init>(IZ)V

    .line 56
    :goto_2
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->nickname([B)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v3, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->nickname:Ljava/lang/String;
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->format:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;
    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->getSpeciesId()I
    move-result v1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->gameId:Ljava/lang/String;
    invoke-static {p1, v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/GbaPartyFooter;->egg([BLjava/lang/String;Ljava/lang/String;I)Z
    move-result v0
    iput-boolean v0, v3, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->egg:Z
    return-object v3

    .line 57
    :cond_9
    return-object v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final shinyValue(JJ)I
    .locals 3
    .param p1, "personality"    # J
    .param p3, "trainerId"    # J

    .line 77
    long-to-int v0, p3

    const v1, 0xffff

    and-int/2addr v0, v1

    long-to-int v2, p3

    ushr-int/lit8 v2, v2, 0x10

    xor-int/2addr v0, v2

    .line 78
    long-to-int v2, p1

    and-int/2addr v1, v2

    .line 77
    xor-int/2addr v0, v1

    .line 78
    long-to-int v1, p1

    ushr-int/lit8 v1, v1, 0x10

    .line 77
    xor-int/2addr v0, v1

    .line 78
    return v0
.end method

.method private final standardSpecies([B)Ljava/lang/Integer;
    .locals 18
    .param p1, "bytes"    # [B

    .line 91
    move-object/from16 v0, p1

    array-length v1, v0

    const/4 v2, 0x0

    const/16 v3, 0x50

    if-ge v1, v3, :cond_0

    return-object v2

    .line 92
    :cond_0
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReaderKt;->access$u32([BI)J

    move-result-wide v4

    .line 93
    .local v4, "personality":J
    const/4 v6, 0x4

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReaderKt;->access$u32([BI)J

    move-result-wide v7

    .line 94
    .local v7, "trainerId":J
    xor-long v9, v4, v7

    .line 95
    .local v9, "key":J
    move-object/from16 v11, p0

    iget-boolean v12, v11, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->requireValidChecksum:Z

    const/16 v13, 0x20

    const v14, 0xffff

    if-eqz v12, :cond_4

    .line 96
    const/4 v12, 0x0

    .line 97
    .local v12, "checksum":I
    invoke-static {v13, v3}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v3

    check-cast v3, Lkotlin/ranges/IntProgression;

    invoke-static {v3, v6}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v3

    invoke-virtual {v3}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result v6

    .local v6, "offset":I
    invoke-virtual {v3}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v15

    invoke-virtual {v3}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v3

    if-lez v3, :cond_1

    if-le v6, v15, :cond_2

    :cond_1
    if-gez v3, :cond_3

    if-gt v15, v6, :cond_3

    .line 98
    :cond_2
    :goto_0
    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReaderKt;->access$u32([BI)J

    move-result-wide v16

    xor-long v1, v16, v9

    .line 99
    .local v1, "decrypted":J
    long-to-int v13, v1

    and-int/2addr v13, v14

    add-int/2addr v13, v12

    .line 100
    long-to-int v14, v1

    ushr-int/lit8 v14, v14, 0x10

    const v17, 0xffff

    and-int v14, v14, v17

    .line 99
    add-int/2addr v13, v14

    .line 100
    nop

    .line 99
    and-int v12, v13, v17

    .line 97
    .end local v1    # "decrypted":J
    if-eq v6, v15, :cond_3

    add-int/2addr v6, v3

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/16 v13, 0x20

    const v14, 0xffff

    goto :goto_0

    .line 102
    .end local v6    # "offset":I
    :cond_3
    const/16 v1, 0x1c

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReaderKt;->access$u16([BI)I

    move-result v1

    if-eq v12, v1, :cond_4

    const/4 v1, 0x0

    return-object v1

    .line 104
    .end local v12    # "checksum":I
    :cond_4
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->SUBSTRUCTURE_ORDERS:[[I

    const/16 v2, 0x18

    int-to-long v2, v2

    rem-long v2, v4, v2

    long-to-int v2, v2

    aget-object v1, v1, v2

    .line 105
    .local v1, "order":[I
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lkotlin/collections/ArraysKt;->indexOf([II)I

    move-result v2

    .line 106
    .local v2, "growthPhysicalIndex":I
    if-gez v2, :cond_5

    const/4 v3, 0x0

    return-object v3

    .line 107
    :cond_5
    mul-int/lit8 v3, v2, 0xc

    const/16 v6, 0x20

    add-int/2addr v3, v6

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReaderKt;->access$u32([BI)J

    move-result-wide v12

    .line 108
    .local v12, "encrypted":J
    xor-long v14, v12, v9

    long-to-int v3, v14

    const v6, 0xffff

    and-int/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    return-object v3
.end method


# virtual methods
.method public final readPartyOrNull()Ljava/util/List;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
            ">;"
        }
    .end annotation

    .line 29
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v2, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->countAddress:J

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    invoke-static {v1}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->gameId:Ljava/lang/String;

    const-string v10, "pokemon_water_blue"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :water_blue_count_ready

    const/4 v1, 0x6

    :water_blue_count_ready
    .line 30
    .local v1, "count":I
    const/4 v3, 0x0

    if-ltz v1, :cond_0

    const/4 v5, 0x7

    if-ge v1, v5, :cond_0

    move v5, v4

    goto :goto_0

    :cond_0
    move v5, v3

    :goto_0
    if-nez v5, :cond_1

    return-object v2

    .line 31
    :cond_1
    if-nez v1, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 32
    :cond_2
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v6, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->partyAddress:J

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->slotSize:I

    mul-int/2addr v8, v1

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->gameId:Ljava/lang/String;

    const-string v10, "pokemon_water_blue"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :water_blue_regular_party_read

    const/16 v8, 0x12c

    invoke-virtual {v5, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v5

    if-eqz v5, :cond_9

    array-length v9, v5

    if-lt v9, v8, :cond_9

    const-wide/16 v9, 0x12c

    add-long/2addr v6, v9

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v9, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v6

    if-eqz v6, :cond_9

    array-length v9, v6

    if-lt v9, v8, :cond_9

    const/16 v9, 0x258

    new-array v7, v9, [B

    invoke-static {v5, v3, v7, v3, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v6, v3, v7, v8, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v5, v7

    goto :water_blue_party_bytes_ready

    :water_blue_regular_party_read
    invoke-virtual {v5, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v5

    :water_blue_party_bytes_ready
    .line 33
    if-eqz v5, :cond_9

    .line 32
    nop

    .line 33
    move-object v6, v5

    .line 169
    .local v6, "it":[B
    const/4 v7, 0x0

    .line 33
    .local v7, "$i$a$-takeIf-Gen3PartyReader$readPartyOrNull$bytes$1":I
    array-length v8, v6

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->slotSize:I

    mul-int/2addr v9, v1

    if-lt v8, v9, :cond_3

    move v6, v4

    goto :goto_1

    :cond_3
    move v6, v3

    .end local v6    # "it":[B
    .end local v7    # "$i$a$-takeIf-Gen3PartyReader$readPartyOrNull$bytes$1":I
    :goto_1
    if-eqz v6, :cond_4

    goto :goto_2

    :cond_4
    move-object v5, v2

    .line 32
    :goto_2
    if-eqz v5, :cond_9

    .line 34
    .local v5, "bytes":[B
    invoke-static {v3, v1}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 170
    .local v7, "$i$f$mapNotNull":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v6

    .local v9, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 178
    .local v10, "$i$f$mapNotNullTo":I
    move-object v11, v9

    .local v11, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 179
    .local v12, "$i$f$forEach":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_8

    move-object v14, v13

    check-cast v14, Lkotlin/collections/IntIterator;

    invoke-virtual {v14}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v14

    .local v14, "element$iv$iv$iv":I
    move v15, v14

    .local v15, "element$iv$iv":I
    const/16 v16, 0x0

    .line 178
    .local v16, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v17, v15

    .local v17, "slot":I
    const/16 v18, 0x0

    .line 35
    .local v18, "$i$a$-mapNotNull-Gen3PartyReader$readPartyOrNull$1":I
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->slotSize:I

    mul-int v3, v3, v17

    .line 36
    .local v3, "start":I
    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->slotSize:I

    add-int/2addr v4, v3

    array-length v2, v5

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v5, v3, v2}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v2

    .line 40
    .local v2, "pokemon":[B
    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->inspect([B)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    move-result-object v4

    if-eqz v4, :cond_6

    move-object/from16 v19, v4

    .line 169
    .local v19, "it":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    const/16 v20, 0x0

    .line 40
    .local v20, "$i$a$-takeIf-Gen3PartyReader$readPartyOrNull$1$1":I
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->getSpeciesId()I

    move-result v21

    if-eqz v21, :cond_5

    const/16 v19, 0x1

    goto :goto_4

    :cond_5
    const/16 v19, 0x0

    .end local v19    # "it":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    .end local v20    # "$i$a$-takeIf-Gen3PartyReader$readPartyOrNull$1$1":I
    :goto_4
    if-eqz v19, :cond_6

    goto :goto_5

    :cond_6
    const/4 v4, 0x0

    .line 178
    .end local v2    # "pokemon":[B
    .end local v3    # "start":I
    .end local v17    # "slot":I
    .end local v18    # "$i$a$-mapNotNull-Gen3PartyReader$readPartyOrNull$1":I
    :goto_5
    if-eqz v4, :cond_7

    move-object v2, v4

    .line 180
    .local v2, "it$iv$iv":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 178
    .local v3, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v8, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 179
    .end local v2    # "it$iv$iv":Ljava/lang/Object;
    .end local v3    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v15    # "element$iv$iv":I
    .end local v16    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_7
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    .end local v14    # "element$iv$iv$iv":I
    goto :goto_3

    .line 181
    :cond_8
    nop

    .line 182
    .end local v11    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$forEach":I
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapNotNullTo":I
    move-object v2, v8

    check-cast v2, Ljava/util/List;

    .line 170
    nop

    .line 34
    .end local v6    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapNotNull":I
    return-object v2

    .line 33
    .end local v5    # "bytes":[B
    :cond_9
    const/4 v2, 0x0

    return-object v2

    .line 29
    .end local v1    # "count":I
    :cond_a
    return-object v2
.end method

.method public final readSpecies()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 49
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->readSpeciesOrNull()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public final readSpeciesOrNull()Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 46
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->readPartyOrNull()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 183
    .local v1, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 184
    .local v4, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 185
    .local v6, "item$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    .local v7, "p0":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    const/4 v8, 0x0

    .local v8, "$i$f$readSpeciesOrNull$stub_for_inlining":I
    const/4 v9, 0x0

    .line 46
    .local v9, "$i$a$-map-Gen3PartyReader$readSpeciesOrNull$1":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->getSpeciesId()I

    move-result v7

    .end local v7    # "p0":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    .end local v8    # "$i$f$readSpeciesOrNull$stub_for_inlining":I
    .end local v9    # "$i$a$-map-Gen3PartyReader$readSpeciesOrNull$1":I
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 185
    invoke-interface {v2, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 186
    .end local v6    # "item$iv$iv":Ljava/lang/Object;
    :cond_0
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapTo":I
    check-cast v2, Ljava/util/List;

    .line 183
    nop

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$map":I
    goto :goto_1

    .line 46
    :cond_1
    const/4 v2, 0x0

    :goto_1
    return-object v2
.end method
