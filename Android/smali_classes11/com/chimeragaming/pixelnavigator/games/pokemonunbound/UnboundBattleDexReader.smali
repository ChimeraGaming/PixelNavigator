.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader;
.super Ljava/lang/Object;
.source "UnboundBattleDexReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$CaughtLayout;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nUnboundBattleDexReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UnboundBattleDexReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,84:1\n1611#2,9:85\n1863#2:94\n1864#2:96\n1620#2:97\n1#3:95\n1#3:98\n*S KotlinDebug\n*F\n+ 1 UnboundBattleDexReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader\n*L\n21#1:85,9\n21#1:94\n21#1:96\n21#1:97\n21#1:95\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\u0018\u0000 \u00112\u00020\u0001:\u0002\u0010\u0011B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000c\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\tJ\u000e\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eJ\n\u0010\u000f\u001a\u0004\u0018\u00010\u0007H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "caughtLayout",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$CaughtLayout;",
        "read",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleOpponent;",
        "isCaught",
        "",
        "species",
        "",
        "readCaughtLayout",
        "CaughtLayout",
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
.field public static final BATTLERS_COUNT:J = 0x2023bccL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final BATTLE_MONS:J = 0x2023be4L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final BATTLE_MON_SIZE:I = 0x58
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$Companion;

.field public static final GF_ROM_HEADER:J = 0x8000100L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GF_ROM_HEADER_BYTES:I = 0x74
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_SPECIES:I = 0x800
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SAVE_BLOCK_1_POINTER:J = 0x3005008L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private caughtLayout:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$CaughtLayout;

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method private final readCaughtLayout()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$CaughtLayout;
    .locals 18

    .line 48
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v2, 0x3005008

    const/4 v4, 0x4

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_d

    move-object v3, v1

    .line 98
    .local v3, "it":[B
    const/4 v5, 0x0

    .line 48
    .local v5, "$i$a$-takeIf-UnboundBattleDexReader$readCaughtLayout$pointerBytes$1":I
    array-length v6, v3

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-lt v6, v4, :cond_0

    move v3, v7

    goto :goto_0

    :cond_0
    move v3, v8

    .end local v3    # "it":[B
    .end local v5    # "$i$a$-takeIf-UnboundBattleDexReader$readCaughtLayout$pointerBytes$1":I
    :goto_0
    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    if-nez v1, :cond_2

    move-object v3, v2

    goto/16 :goto_9

    .line 49
    .local v1, "pointerBytes":[B
    :cond_2
    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReaderKt;->access$u32([BI)J

    move-result-wide v3

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    .line 50
    .local v3, "saveBlock1":J
    const-wide/32 v9, 0x2000000

    cmp-long v9, v9, v3

    if-gtz v9, :cond_3

    const-wide/32 v9, 0x2040000

    cmp-long v9, v3, v9

    if-gez v9, :cond_3

    move v9, v7

    goto :goto_2

    :cond_3
    move v9, v8

    :goto_2
    if-nez v9, :cond_4

    return-object v2

    .line 51
    :cond_4
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v10, 0x8000100

    const/16 v12, 0x74

    invoke-virtual {v9, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v9

    if-eqz v9, :cond_c

    move-object v10, v9

    .line 98
    .local v10, "it":[B
    const/4 v11, 0x0

    .line 51
    .local v11, "$i$a$-takeIf-UnboundBattleDexReader$readCaughtLayout$header$1":I
    array-length v13, v10

    if-lt v13, v12, :cond_5

    move v10, v7

    goto :goto_3

    :cond_5
    move v10, v8

    .end local v10    # "it":[B
    .end local v11    # "$i$a$-takeIf-UnboundBattleDexReader$readCaughtLayout$header$1":I
    :goto_3
    if-eqz v10, :cond_6

    goto :goto_4

    :cond_6
    move-object v9, v2

    :goto_4
    if-nez v9, :cond_7

    move-wide/from16 v16, v3

    move-object v3, v2

    goto/16 :goto_8

    .local v9, "header":[B
    :cond_7
    new-instance v10, Ljava/lang/String;

    .line 53
    sget-object v11, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v12, 0x8

    const/16 v13, 0x20

    invoke-direct {v10, v9, v12, v13, v11}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const/4 v11, 0x2

    new-array v11, v11, [C

    fill-array-data v11, :array_0

    invoke-static {v10, v11}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v10

    .line 54
    .local v10, "gameName":Ljava/lang/String;
    const/16 v11, 0x5c

    invoke-static {v9, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReaderKt;->access$u32([BI)J

    move-result-wide v13

    and-long/2addr v13, v5

    .line 55
    .local v13, "seenOffset":J
    const/16 v11, 0x60

    invoke-static {v9, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReaderKt;->access$u32([BI)J

    move-result-wide v15

    and-long/2addr v5, v15

    .line 56
    .local v5, "secondSeenOffset":J
    const/16 v11, 0x70

    move-wide/from16 v16, v3

    .end local v3    # "saveBlock1":J
    .local v16, "saveBlock1":J
    invoke-static {v9, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReaderKt;->access$u32([BI)J

    move-result-wide v2

    long-to-int v2, v2

    .line 57
    .local v2, "speciesCount":I
    move-object v3, v10

    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, "pokemon"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 58
    cmp-long v3, v13, v5

    if-nez v3, :cond_b

    .line 59
    const-wide/16 v3, 0x100

    cmp-long v3, v3, v13

    if-gtz v3, :cond_8

    const-wide/32 v3, 0x10001

    cmp-long v3, v13, v3

    if-gez v3, :cond_8

    move v3, v7

    goto :goto_5

    :cond_8
    move v3, v8

    :goto_5
    if-eqz v3, :cond_b

    .line 60
    if-gt v7, v2, :cond_9

    const/16 v3, 0x801

    if-ge v2, v3, :cond_9

    goto :goto_6

    :cond_9
    move v7, v8

    :goto_6
    if-nez v7, :cond_a

    goto :goto_7

    .line 62
    :cond_a
    add-int/lit8 v3, v2, 0x1

    add-int/lit8 v3, v3, 0x7

    div-int/2addr v3, v12

    .line 63
    .local v3, "seenBytes":I
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$CaughtLayout;

    add-long v7, v16, v13

    int-to-long v11, v3

    add-long/2addr v7, v11

    invoke-direct {v4, v7, v8, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$CaughtLayout;-><init>(JI)V

    return-object v4

    .line 61
    .end local v3    # "seenBytes":I
    :cond_b
    :goto_7
    const/4 v3, 0x0

    return-object v3

    .line 51
    .end local v2    # "speciesCount":I
    .end local v5    # "secondSeenOffset":J
    .end local v9    # "header":[B
    .end local v10    # "gameName":Ljava/lang/String;
    .end local v13    # "seenOffset":J
    .end local v16    # "saveBlock1":J
    .local v3, "saveBlock1":J
    :cond_c
    move-wide/from16 v16, v3

    move-object v3, v2

    .line 52
    .end local v3    # "saveBlock1":J
    .restart local v16    # "saveBlock1":J
    :goto_8
    return-object v3

    .line 48
    .end local v1    # "pointerBytes":[B
    .end local v16    # "saveBlock1":J
    :cond_d
    move-object v3, v2

    :goto_9
    return-object v3

    nop

    :array_0
    .array-data 2
        0x0s
        0x20s
    .end array-data
.end method


# virtual methods
.method public final isCaught(I)Z
    .locals 9
    .param p1, "species"    # I

    .line 39
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-gt v1, p1, :cond_0

    const/16 v2, 0x801

    if-ge p1, v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-nez v2, :cond_1

    return v0

    .line 40
    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader;->caughtLayout:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$CaughtLayout;

    if-nez v2, :cond_3

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader;->readCaughtLayout()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$CaughtLayout;

    move-result-object v2

    if-eqz v2, :cond_2

    move-object v3, v2

    .line 98
    .local v3, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$CaughtLayout;
    const/4 v4, 0x0

    .line 40
    .local v4, "$i$a$-also-UnboundBattleDexReader$isCaught$layout$1":I
    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader;->caughtLayout:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$CaughtLayout;

    .end local v3    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$CaughtLayout;
    .end local v4    # "$i$a$-also-UnboundBattleDexReader$isCaught$layout$1":I
    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    if-nez v2, :cond_3

    return v0

    .line 41
    .local v2, "layout":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$CaughtLayout;
    :cond_3
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$CaughtLayout;->getSpeciesCount()I

    move-result v3

    if-le p1, v3, :cond_4

    return v0

    .line 42
    :cond_4
    add-int/lit8 v3, p1, -0x1

    .line 43
    .local v3, "bit":I
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader$CaughtLayout;->getAddress()J

    move-result-wide v5

    div-int/lit8 v7, v3, 0x8

    int-to-long v7, v7

    add-long/2addr v5, v7

    invoke-virtual {v4, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-static {v4}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    .line 44
    .local v4, "value":I
    rem-int/lit8 v5, v3, 0x8

    shl-int v5, v1, v5

    and-int/2addr v5, v4

    if-eqz v5, :cond_5

    move v0, v1

    :cond_5
    return v0

    .line 43
    .end local v4    # "value":I
    :cond_6
    return v0
.end method

.method public final read()Ljava/util/List;
    .locals 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleOpponent;",
            ">;"
        }
    .end annotation

    .line 18
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v2, 0x2023bcc

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-static {v1}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    .line 19
    .local v1, "battlerCount":I
    const/4 v2, 0x2

    const/4 v3, 0x0

    if-gt v2, v1, :cond_0

    const/4 v5, 0x5

    if-ge v1, v5, :cond_0

    move v5, v4

    goto :goto_0

    :cond_0
    move v5, v3

    :goto_0
    if-nez v5, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 20
    :cond_1
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v6, 0x2023be4

    const/16 v8, 0x160

    invoke-virtual {v5, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v5

    if-nez v5, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 21
    .local v5, "bytes":[B
    :cond_2
    new-array v2, v2, [Ljava/lang/Integer;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v2, v3

    const/4 v6, 0x3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v2, v4

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 85
    .local v6, "$i$f$mapNotNull":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v2

    .local v8, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 93
    .local v9, "$i$f$mapNotNullTo":I
    move-object v10, v8

    .local v10, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 94
    .local v11, "$i$f$forEach":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_9

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    .local v14, "element$iv$iv":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 93
    .local v15, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v16, v14

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->intValue()I

    move-result v3

    .local v3, "battler":I
    const/16 v16, 0x0

    .line 22
    .local v16, "$i$a$-mapNotNull-UnboundBattleDexReader$read$1":I
    const/16 v17, 0x0

    if-lt v3, v1, :cond_3

    move/from16 v24, v1

    move-object/from16 v25, v2

    move/from16 v27, v6

    goto :goto_4

    .line 23
    :cond_3
    mul-int/lit8 v4, v3, 0x58

    .line 24
    .local v4, "offset":I
    move/from16 v24, v1

    .end local v1    # "battlerCount":I
    .local v24, "battlerCount":I
    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReaderKt;->access$u16([BI)I

    move-result v1

    .line 25
    .local v1, "species":I
    move-object/from16 v25, v2

    .end local v2    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v25, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    add-int/lit8 v2, v4, 0x2c

    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReaderKt;->access$u16([BI)I

    move-result v2

    .line 26
    .local v2, "maxHp":I
    add-int/lit8 v18, v4, 0x2a

    move/from16 v26, v3

    .end local v3    # "battler":I
    .local v26, "battler":I
    aget-byte v3, v5, v18

    and-int/lit16 v3, v3, 0xff

    .line 27
    .local v3, "level":I
    move/from16 v27, v6

    const/4 v6, 0x1

    .end local v6    # "$i$f$mapNotNull":I
    .local v27, "$i$f$mapNotNull":I
    if-gt v6, v1, :cond_4

    const/16 v6, 0x801

    if-ge v1, v6, :cond_4

    const/4 v6, 0x1

    goto :goto_2

    :cond_4
    const/4 v6, 0x0

    :goto_2
    if-eqz v6, :cond_7

    if-eqz v2, :cond_7

    const/4 v6, 0x1

    if-gt v6, v3, :cond_5

    const/16 v6, 0x65

    if-ge v3, v6, :cond_5

    const/4 v6, 0x1

    goto :goto_3

    :cond_5
    const/4 v6, 0x0

    :goto_3
    if-nez v6, :cond_6

    move/from16 v28, v2

    goto :goto_4

    .line 28
    :cond_6
    new-instance v17, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleOpponent;

    .line 29
    nop

    .line 30
    add-int/lit8 v6, v4, 0x15

    aget-byte v6, v5, v6

    and-int/lit16 v6, v6, 0xff

    .line 31
    add-int/lit8 v18, v4, 0x16

    move/from16 v28, v2

    .end local v2    # "maxHp":I
    .local v28, "maxHp":I
    aget-byte v2, v5, v18

    and-int/lit16 v2, v2, 0xff

    .line 32
    nop

    .line 33
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexReader;->isCaught(I)Z

    move-result v23

    .line 28
    move-object/from16 v18, v17

    move/from16 v19, v1

    move/from16 v20, v6

    move/from16 v21, v2

    move/from16 v22, v3

    invoke-direct/range {v18 .. v23}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleOpponent;-><init>(IIIIZ)V

    .line 34
    goto :goto_4

    .line 27
    .end local v28    # "maxHp":I
    .restart local v2    # "maxHp":I
    :cond_7
    move/from16 v28, v2

    .line 93
    .end local v1    # "species":I
    .end local v2    # "maxHp":I
    .end local v3    # "level":I
    .end local v4    # "offset":I
    .end local v16    # "$i$a$-mapNotNull-UnboundBattleDexReader$read$1":I
    .end local v26    # "battler":I
    :goto_4
    if-eqz v17, :cond_8

    move-object/from16 v1, v17

    .line 95
    .local v1, "it$iv$iv":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 93
    .local v2, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v7, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 94
    .end local v1    # "it$iv$iv":Ljava/lang/Object;
    .end local v2    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v14    # "element$iv$iv":Ljava/lang/Object;
    .end local v15    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_8
    move/from16 v1, v24

    move-object/from16 v2, v25

    move/from16 v6, v27

    const/4 v3, 0x0

    const/4 v4, 0x1

    .end local v13    # "element$iv$iv$iv":Ljava/lang/Object;
    goto/16 :goto_1

    .line 96
    .end local v24    # "battlerCount":I
    .end local v25    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v27    # "$i$f$mapNotNull":I
    .local v1, "battlerCount":I
    .local v2, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$mapNotNull":I
    :cond_9
    move/from16 v24, v1

    .line 97
    .end local v1    # "battlerCount":I
    .end local v10    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$forEach":I
    .restart local v24    # "battlerCount":I
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapNotNullTo":I
    move-object v1, v7

    check-cast v1, Ljava/util/List;

    .line 85
    nop

    .line 21
    .end local v2    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapNotNull":I
    return-object v1

    .line 18
    .end local v5    # "bytes":[B
    .end local v24    # "battlerCount":I
    :cond_a
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1
.end method
