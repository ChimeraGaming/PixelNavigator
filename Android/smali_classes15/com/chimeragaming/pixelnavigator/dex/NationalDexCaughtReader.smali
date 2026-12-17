.class public final Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;
.super Ljava/lang/Object;
.source "NationalDexCaughtReader.kt"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNationalDexCaughtReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NationalDexCaughtReader.kt\ncom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,202:1\n1#2:203\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0006\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0003\u0018\u0000 \u001e2\u00060\u0001j\u0002`\u0002:\u0002\u001e\u001fB\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0008\u0010\t\u001a\u0004\u0018\u00010\nJ\n\u0010\u000b\u001a\u0004\u0018\u00010\nH\u0002J\n\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0002J\u001c\u0010\u000e\u001a\u0004\u0018\u00010\n2\u0006\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\rH\u0002J\u0014\u0010\u0012\u001a\u0004\u0018\u00010\n2\u0008\u0010\u0011\u001a\u0004\u0018\u00010\rH\u0002J*\u0010\u0013\u001a\u0004\u0018\u00010\n2\u0006\u0010\u0014\u001a\u00020\u00102\u0006\u0010\u0015\u001a\u00020\u00102\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019H\u0002J\u0008\u0010\u001a\u001a\u00020\u001bH\u0016J\u0014\u0010\u001c\u001a\u00020\u0017*\u00020\u001d2\u0006\u0010\u0015\u001a\u00020\u0017H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006 "
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;",
        "Ljava/lang/AutoCloseable;",
        "Lkotlin/AutoCloseable;",
        "game",
        "Lcom/chimeragaming/pixelnavigator/GameProfile;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/GameProfile;)V",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "read",
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;",
        "readEmeraldRogueCaught",
        "readDexHeader",
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;",
        "readExpansionHeader",
        "saveBlock1Pointer",
        "",
        "header",
        "readLegacyHeader",
        "readFlags",
        "pointerAddress",
        "offset",
        "count",
        "",
        "usesNationalNumbers",
        "",
        "close",
        "",
        "u32",
        "",
        "Companion",
        "DexHeader",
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
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$Companion;

.field public static final EMERALD_ROGUE_CAUGHT_PLANE:J = 0x3179L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EMERALD_ROGUE_DEX_BYTES:I = 0xc5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EMERALD_ROGUE_SAVE_BLOCK_1_POINTER:J = 0x3003614L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EMERALD_ROGUE_SPECIES_LIMIT:I = 0x626
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EMERALD_SAVE_BLOCK_2_POINTER:J = 0x3005d90L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EMERALD_VERSION:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EXPANDED_FIRE_RED_CAUGHT_OFFSET:J = 0xb20L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EXPANSION_DEX_REGION_BYTES:J = 0xbfL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FIRE_RED_SAVE_BLOCK_1_POINTER:J = 0x3005008L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FIRE_RED_SAVE_BLOCK_2_POINTER:J = 0x300500cL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GF_ROM_HEADER:J = 0x8000100L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GF_ROM_HEADER_BYTES:I = 0x74
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final LEGACY_POKEDEX_OWNED_OFFSET:J = 0x28L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final LEGACY_POKEDEX_OWNED_WITHIN_STRUCT:J = 0x10L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final game:Lcom/chimeragaming/pixelnavigator/GameProfile;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->Companion:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/GameProfile;)V
    .locals 4
    .param p1, "game"    # Lcom/chimeragaming/pixelnavigator/GameProfile;

    const-string v0, "game"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    .line 20
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 19
    return-void
.end method

.method private final readDexHeader()Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;
    .locals 22

    .line 94
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v2, 0x8000100

    const/16 v4, 0x74

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    move-object v3, v1

    .line 203
    .local v3, "it":[B
    const/4 v5, 0x0

    .line 94
    .local v5, "$i$a$-takeIf-NationalDexCaughtReader$readDexHeader$header$1":I
    array-length v6, v3

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-lt v6, v4, :cond_0

    move v3, v7

    goto :goto_0

    :cond_0
    move v3, v8

    .end local v3    # "it":[B
    .end local v5    # "$i$a$-takeIf-NationalDexCaughtReader$readDexHeader$header$1":I
    :goto_0
    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    if-nez v1, :cond_2

    goto/16 :goto_7

    .local v1, "header":[B
    :cond_2
    new-instance v3, Ljava/lang/String;

    .line 96
    const/16 v4, 0x8

    sget-object v5, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v6, 0x20

    invoke-direct {v3, v1, v4, v6, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const/4 v4, 0x2

    new-array v4, v4, [C

    fill-array-data v4, :array_0

    invoke-static {v3, v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v3

    .line 97
    .local v3, "gameName":Ljava/lang/String;
    invoke-direct {v0, v1, v8}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->u32([BI)I

    move-result v4

    .line 98
    .local v4, "version":I
    const/16 v5, 0x58

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->u32([BI)I

    move-result v5

    int-to-long v5, v5

    const-wide v9, 0xffffffffL

    and-long/2addr v5, v9

    .line 99
    .local v5, "pokedexOffset":J
    const/16 v11, 0x5c

    invoke-direct {v0, v1, v11}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->u32([BI)I

    move-result v11

    int-to-long v11, v11

    and-long v18, v11, v9

    .line 100
    .local v18, "seenOffset":J
    const/16 v11, 0x60

    invoke-direct {v0, v1, v11}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->u32([BI)I

    move-result v11

    int-to-long v11, v11

    and-long v20, v11, v9

    .line 101
    .local v20, "secondSeenOffset":J
    const/16 v9, 0x70

    invoke-direct {v0, v1, v9}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->u32([BI)I

    move-result v15

    .line 102
    .local v15, "dexCount":I
    move-object v9, v3

    check-cast v9, Ljava/lang/CharSequence;

    const-string v10, "pokemon"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v9, v10, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9

    if-eqz v9, :cond_b

    .line 103
    const-wide/16 v9, 0x10

    cmp-long v9, v9, v5

    if-gtz v9, :cond_3

    const-wide/16 v9, 0x1001

    cmp-long v9, v5, v9

    if-gez v9, :cond_3

    move v9, v7

    goto :goto_2

    :cond_3
    move v9, v8

    :goto_2
    if-eqz v9, :cond_a

    .line 104
    const-wide/16 v9, 0x100

    cmp-long v11, v9, v18

    const-wide/32 v12, 0x10001

    if-gtz v11, :cond_4

    cmp-long v11, v18, v12

    if-gez v11, :cond_4

    move v11, v7

    goto :goto_3

    :cond_4
    move v11, v8

    :goto_3
    if-eqz v11, :cond_9

    .line 105
    cmp-long v9, v9, v20

    if-gtz v9, :cond_5

    cmp-long v9, v20, v12

    if-gez v9, :cond_5

    move v9, v7

    goto :goto_4

    :cond_5
    move v9, v8

    :goto_4
    if-eqz v9, :cond_8

    .line 106
    if-gt v7, v15, :cond_6

    const/16 v9, 0x1001

    if-ge v15, v9, :cond_6

    goto :goto_5

    :cond_6
    move v7, v8

    :goto_5
    if-nez v7, :cond_7

    move v7, v15

    goto :goto_6

    .line 110
    :cond_7
    new-instance v2, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;

    move-object v9, v2

    move v10, v4

    move-wide v11, v5

    move-wide/from16 v13, v18

    move v7, v15

    .end local v15    # "dexCount":I
    .local v7, "dexCount":I
    move-wide/from16 v15, v20

    move/from16 v17, v7

    invoke-direct/range {v9 .. v17}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;-><init>(IJJJI)V

    return-object v2

    .line 105
    .end local v7    # "dexCount":I
    .restart local v15    # "dexCount":I
    :cond_8
    move v7, v15

    .end local v15    # "dexCount":I
    .restart local v7    # "dexCount":I
    goto :goto_6

    .line 104
    .end local v7    # "dexCount":I
    .restart local v15    # "dexCount":I
    :cond_9
    move v7, v15

    .end local v15    # "dexCount":I
    .restart local v7    # "dexCount":I
    goto :goto_6

    .line 103
    .end local v7    # "dexCount":I
    .restart local v15    # "dexCount":I
    :cond_a
    move v7, v15

    .end local v15    # "dexCount":I
    .restart local v7    # "dexCount":I
    goto :goto_6

    .line 102
    .end local v7    # "dexCount":I
    .restart local v15    # "dexCount":I
    :cond_b
    move v7, v15

    .line 108
    .end local v15    # "dexCount":I
    .restart local v7    # "dexCount":I
    :goto_6
    return-object v2

    .line 95
    .end local v1    # "header":[B
    .end local v3    # "gameName":Ljava/lang/String;
    .end local v4    # "version":I
    .end local v5    # "pokedexOffset":J
    .end local v7    # "dexCount":I
    .end local v18    # "seenOffset":J
    .end local v20    # "secondSeenOffset":J
    :cond_c
    :goto_7
    return-object v2

    :array_0
    .array-data 2
        0x0s
        0x20s
    .end array-data
.end method

.method private final readEmeraldRogueCaught()Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    .locals 12

    .line 79
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x3003614

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    .line 80
    const/4 v1, 0x0

    if-eqz v0, :cond_9

    .line 79
    nop

    .line 80
    move-object v2, v0

    .line 203
    .local v2, "it":[B
    const/4 v4, 0x0

    .line 80
    .local v4, "$i$a$-takeIf-NationalDexCaughtReader$readEmeraldRogueCaught$pointerBytes$1":I
    array-length v5, v2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-lt v5, v3, :cond_0

    move v2, v6

    goto :goto_0

    :cond_0
    move v2, v7

    .end local v2    # "it":[B
    .end local v4    # "$i$a$-takeIf-NationalDexCaughtReader$readEmeraldRogueCaught$pointerBytes$1":I
    :goto_0
    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    .line 79
    :goto_1
    if-eqz v0, :cond_9

    .line 81
    .local v0, "pointerBytes":[B
    invoke-direct {p0, v0, v7}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->u32([BI)I

    move-result v2

    int-to-long v2, v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    .line 82
    .local v2, "pointer":J
    const-wide/32 v4, 0x2000000

    cmp-long v4, v4, v2

    if-gtz v4, :cond_2

    const-wide/32 v4, 0x2040000

    cmp-long v4, v2, v4

    if-gez v4, :cond_2

    move v4, v6

    goto :goto_2

    :cond_2
    move v4, v7

    :goto_2
    if-nez v4, :cond_3

    return-object v1

    .line 83
    :cond_3
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v8, 0x3179

    add-long/2addr v8, v2

    const/16 v5, 0xc5

    invoke-virtual {v4, v8, v9, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v4

    .line 84
    if-eqz v4, :cond_8

    .line 83
    nop

    .line 84
    move-object v8, v4

    .line 203
    .local v8, "it":[B
    const/4 v9, 0x0

    .line 84
    .local v9, "$i$a$-takeIf-NationalDexCaughtReader$readEmeraldRogueCaught$flags$1":I
    array-length v10, v8

    if-lt v10, v5, :cond_4

    move v5, v6

    goto :goto_3

    :cond_4
    move v5, v7

    .end local v8    # "it":[B
    .end local v9    # "$i$a$-takeIf-NationalDexCaughtReader$readEmeraldRogueCaught$flags$1":I
    :goto_3
    if-eqz v5, :cond_5

    goto :goto_4

    :cond_5
    move-object v4, v1

    .line 83
    :goto_4
    if-eqz v4, :cond_8

    move-object v1, v4

    .line 85
    .local v1, "flags":[B
    invoke-static {}, Lkotlin/collections/SetsKt;->createSetBuilder()Ljava/util/Set;

    move-result-object v4

    move-object v5, v4

    .local v5, "$this$readEmeraldRogueCaught_u24lambda_u244":Ljava/util/Set;
    const/4 v8, 0x0

    .line 86
    .local v8, "$i$a$-buildSet-NationalDexCaughtReader$readEmeraldRogueCaught$caught$1":I
    const/4 v9, 0x1

    .local v9, "species":I
    :goto_5
    const/16 v10, 0x626

    if-ge v9, v10, :cond_7

    .line 87
    div-int/lit8 v10, v9, 0x8

    aget-byte v10, v1, v10

    rem-int/lit8 v11, v9, 0x8

    shl-int v11, v6, v11

    and-int/2addr v10, v11

    if-eqz v10, :cond_6

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v5, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 86
    :cond_6
    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    .line 89
    .end local v9    # "species":I
    :cond_7
    nop

    .line 85
    .end local v5    # "$this$readEmeraldRogueCaught_u24lambda_u244":Ljava/util/Set;
    .end local v8    # "$i$a$-buildSet-NationalDexCaughtReader$readEmeraldRogueCaught$caught$1":I
    invoke-static {v4}, Lkotlin/collections/SetsKt;->build(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v4

    .line 90
    .local v4, "caught":Ljava/util/Set;
    new-instance v5, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    invoke-direct {v5, v4, v7}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;-><init>(Ljava/util/Set;Z)V

    return-object v5

    .line 84
    .end local v1    # "flags":[B
    .end local v4    # "caught":Ljava/util/Set;
    :cond_8
    return-object v1

    .line 80
    .end local v0    # "pointerBytes":[B
    .end local v2    # "pointer":J
    :cond_9
    return-object v1
.end method

.method private final readExpansionHeader(JLcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    .locals 11
    .param p1, "saveBlock1Pointer"    # J
    .param p3, "header"    # Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;

    .line 117
    const/4 v0, 0x0

    if-nez p3, :cond_0

    return-object v0

    .line 118
    :cond_0
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->getSeenOffset()J

    move-result-wide v1

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->getSecondSeenOffset()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    return-object v0

    .line 119
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v0

    .line 122
    const-string v1, "pokemon_heart_and_soul"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-wide/16 v0, 0xbf

    goto :goto_0

    .line 123
    :cond_2
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->getDexCount()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v0, v0, 0x7

    div-int/lit8 v0, v0, 0x8

    int-to-long v0, v0

    .line 119
    :goto_0
    nop

    .line 125
    .local v0, "seenRegionBytes":J
    nop

    .line 126
    nop

    .line 127
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->getSeenOffset()J

    move-result-wide v2

    add-long v7, v2, v0

    .line 128
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->getDexCount()I

    move-result v9

    .line 129
    nop

    .line 125
    const/4 v10, 0x1

    move-object v4, p0

    move-wide v5, p1

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->readFlags(JJIZ)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    move-result-object v2

    return-object v2
.end method

.method private final readFlags(JJIZ)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    .locals 16
    .param p1, "pointerAddress"    # J
    .param p3, "offset"    # J
    .param p5, "count"    # I
    .param p6, "usesNationalNumbers"    # Z

    .line 156
    move-object/from16 v0, p0

    move/from16 v1, p5

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v3, 0x4

    move-wide/from16 v4, p1

    invoke-virtual {v2, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    const/4 v6, 0x0

    if-eqz v2, :cond_b

    move-object v7, v2

    .line 203
    .local v7, "it":[B
    const/4 v8, 0x0

    .line 156
    .local v8, "$i$a$-takeIf-NationalDexCaughtReader$readFlags$pointerBytes$1":I
    array-length v9, v7

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-lt v9, v3, :cond_0

    move v3, v11

    goto :goto_0

    :cond_0
    move v3, v10

    .end local v7    # "it":[B
    .end local v8    # "$i$a$-takeIf-NationalDexCaughtReader$readFlags$pointerBytes$1":I
    :goto_0
    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move-object v2, v6

    :goto_1
    if-nez v2, :cond_2

    move/from16 v11, p6

    goto/16 :goto_6

    .line 157
    .local v2, "pointerBytes":[B
    :cond_2
    invoke-direct {v0, v2, v10}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->u32([BI)I

    move-result v3

    int-to-long v7, v3

    const-wide v12, 0xffffffffL

    and-long/2addr v7, v12

    .line 158
    .local v7, "pointer":J
    const-wide/32 v12, 0x2000000

    cmp-long v3, v12, v7

    if-gtz v3, :cond_3

    const-wide/32 v12, 0x2040000

    cmp-long v3, v7, v12

    if-gez v3, :cond_3

    move v3, v11

    goto :goto_2

    :cond_3
    move v3, v10

    :goto_2
    if-nez v3, :cond_4

    return-object v6

    .line 159
    :cond_4
    add-int/lit8 v3, v1, 0x7

    div-int/lit8 v3, v3, 0x8

    .line 160
    .local v3, "byteCount":I
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    add-long v12, v7, p3

    invoke-virtual {v9, v12, v13, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v9

    if-eqz v9, :cond_a

    move-object v12, v9

    .line 203
    .local v12, "it":[B
    const/4 v13, 0x0

    .line 160
    .local v13, "$i$a$-takeIf-NationalDexCaughtReader$readFlags$flags$1":I
    array-length v14, v12

    if-lt v14, v3, :cond_5

    move v10, v11

    .end local v12    # "it":[B
    .end local v13    # "$i$a$-takeIf-NationalDexCaughtReader$readFlags$flags$1":I
    :cond_5
    if-eqz v10, :cond_6

    goto :goto_3

    :cond_6
    move-object v9, v6

    :goto_3
    if-nez v9, :cond_7

    move/from16 v11, p6

    goto :goto_5

    :cond_7
    move-object v6, v9

    .line 161
    .local v6, "flags":[B
    invoke-static {}, Lkotlin/collections/SetsKt;->createSetBuilder()Ljava/util/Set;

    move-result-object v9

    move-object v10, v9

    .local v10, "$this$readFlags_u24lambda_u248":Ljava/util/Set;
    const/4 v12, 0x0

    .line 162
    .local v12, "$i$a$-buildSet-NationalDexCaughtReader$readFlags$caught$1":I
    const/4 v13, 0x0

    .local v13, "index":I
    :goto_4
    if-ge v13, v1, :cond_9

    .line 163
    div-int/lit8 v14, v13, 0x8

    aget-byte v14, v6, v14

    rem-int/lit8 v15, v13, 0x8

    shl-int v15, v11, v15

    and-int/2addr v14, v15

    if-eqz v14, :cond_8

    add-int/lit8 v14, v13, 0x1

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v10, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 162
    :cond_8
    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    .line 165
    .end local v13    # "index":I
    :cond_9
    nop

    .line 161
    .end local v10    # "$this$readFlags_u24lambda_u248":Ljava/util/Set;
    .end local v12    # "$i$a$-buildSet-NationalDexCaughtReader$readFlags$caught$1":I
    invoke-static {v9}, Lkotlin/collections/SetsKt;->build(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v9

    .line 166
    .local v9, "caught":Ljava/util/Set;
    new-instance v10, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    move/from16 v11, p6

    invoke-direct {v10, v9, v11}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;-><init>(Ljava/util/Set;Z)V

    return-object v10

    .line 160
    .end local v6    # "flags":[B
    .end local v9    # "caught":Ljava/util/Set;
    :cond_a
    move/from16 v11, p6

    :goto_5
    return-object v6

    .line 156
    .end local v2    # "pointerBytes":[B
    .end local v3    # "byteCount":I
    .end local v7    # "pointer":J
    :cond_b
    move/from16 v11, p6

    :goto_6
    return-object v6
.end method

.method private final readLegacyHeader(Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    .locals 9
    .param p1, "header"    # Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;

    .line 134
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 135
    :cond_0
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->getSeenOffset()J

    move-result-wide v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->getSecondSeenOffset()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    return-object v0

    .line 136
    :cond_1
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs;->find(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlock2Pointer()J

    move-result-wide v0

    move-wide v3, v0

    goto :goto_0

    .line 137
    :cond_2
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->getVersion()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    .line 138
    const-wide/32 v0, 0x3005d90

    move-wide v3, v0

    goto :goto_0

    .line 140
    :cond_3
    const-wide/32 v0, 0x300500c

    move-wide v3, v0

    .line 136
    :goto_0
    nop

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;
    move-result-object v0
    const-string v1, "pokemon_eclat_pourpre"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :eclat_legacy_dex_pointer_ready
    const-wide/32 v3, 0x3004f5c
    :eclat_legacy_dex_pointer_ready

    .line 142
    .local v3, "saveBlock2Pointer":J
    nop

    .line 143
    nop

    .line 144
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->getPokedexOffset()J

    move-result-wide v0

    const-wide/16 v5, 0x10

    add-long/2addr v5, v0

    .line 145
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->getDexCount()I

    move-result v7

    .line 146
    nop

    .line 142
    const/4 v8, 0x1

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->readFlags(JJIZ)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    move-result-object v0

    return-object v0
.end method

.method private final u32([BI)I
    .locals 2
    .param p1, "$this$u32"    # [B
    .param p2, "offset"    # I

    .line 172
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    .line 173
    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    .line 172
    or-int/2addr v0, v1

    .line 174
    add-int/lit8 v1, p2, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    .line 172
    or-int/2addr v0, v1

    .line 175
    add-int/lit8 v1, p2, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    .line 172
    or-int/2addr v0, v1

    .line 175
    return v0
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V

    return-void
.end method

.method public final read()Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    .locals 10

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;
    move-result-object v0
    const-string v1, "pokemon_monomyth"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :native_dex_not_monomyth
    const-wide/32 v2, 0x3001240
    const-wide/16 v4, 0x3827
    const/16 v6, 0x169
    const/4 v7, 0x1
    move-object v1, p0
    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->readFlags(JJIZ)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    move-result-object v0
    return-object v0
    :native_dex_not_monomyth
    const-string v1, "pokemon_team_rocket_edition_dragonsden"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :native_dex_not_tre
    const-wide/32 v2, 0x300524c
    const-wide/16 v4, 0x2f5c
    const/16 v6, 0x3bb
    const/4 v7, 0x1
    move-object v1, p0
    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->readFlags(JJIZ)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    move-result-object v0
    return-object v0

    :native_dex_not_tre
    const-string v1, "pokemon_elite_redux"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :native_dex_not_elite_redux
    const-wide/32 v2, 0x300340c
    const-wide/16 v4, 0x2f10
    const/16 v6, 0x5dc
    const/4 v7, 0x1
    move-object v1, p0
    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->readFlags(JJIZ)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    move-result-object v0
    return-object v0

    :native_dex_not_elite_redux
    const-string v1, "pokemon_crystal_awakening"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :native_dex_other_game
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeDex;->read(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    return-object v0
    :native_dex_other_game

    .line 23
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pokemon_emerald_rogue"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->readEmeraldRogueCaught()Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    move-result-object v0

    return-object v0

    .line 25
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pokemon_soulgold"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 26
    nop

    .line 27
    nop

    .line 28
    nop

    .line 29
    nop

    .line 30
    nop

    .line 26
    const-wide/32 v2, 0x30040c4

    const-wide/16 v4, 0x3279

    const/16 v6, 0x800

    const/4 v7, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->readFlags(JJIZ)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    move-result-object v0

    return-object v0

    .line 34
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-wide/32 v2, 0x3005008

    sparse-switch v1, :sswitch_data_0

    :goto_0
    goto :goto_1

    :sswitch_0
    const-string v1, "pokemon_unbound"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :sswitch_1
    const-string v1, "pokemon_clover"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 35
    :cond_2
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_2

    .line 34
    :sswitch_2
    const-string v1, "pokemon_odyssey"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :sswitch_3
    const-string v1, "pokemon_crown"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 36
    :cond_3
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_2

    .line 34
    :sswitch_4
    const-string v1, "pokemon_heart_and_soul"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    .line 37
    :cond_4
    const-wide/32 v0, 0x30041d8

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_2

    .line 38
    :goto_1
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfigs;->find(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedGameConfig;->getSaveBlockPointer()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    .line 34
    :goto_2
    nop

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;
    move-result-object v4
    const-string v5, "pokemon_eclat_pourpre"
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :eclat_dex_pointer_ready
    const-wide/32 v4, 0x3004f58
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    :eclat_dex_pointer_ready

    .line 41
    .local v0, "saveBlock1Pointer":Ljava/lang/Long;
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->readDexHeader()Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;

    move-result-object v1

    .line 47
    .local v1, "header":Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;
    if-eqz v0, :cond_6

    .line 48
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-direct {p0, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->readExpansionHeader(JLcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 203
    .local v2, "it":Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    const/4 v3, 0x0

    .line 48
    .local v3, "$i$a$-let-NationalDexCaughtReader$read$1":I
    return-object v2

    .line 55
    .end local v2    # "it":Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    .end local v3    # "$i$a$-let-NationalDexCaughtReader$read$1":I
    :cond_6
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->readLegacyHeader(Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 203
    .restart local v2    # "it":Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    const/4 v3, 0x0

    .line 55
    .local v3, "$i$a$-let-NationalDexCaughtReader$read$2":I
    return-object v2

    .line 57
    .end local v2    # "it":Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;
    .end local v3    # "$i$a$-let-NationalDexCaughtReader$read$2":I
    :cond_7
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->game:Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v2

    .line 58
    const-string v3, "pokemon_hlw"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    const-string v3, "pokemon_glazed"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_3

    .line 64
    :cond_8
    nop

    .line 65
    nop

    .line 66
    nop

    .line 67
    nop

    .line 68
    nop

    .line 64
    const-wide/32 v4, 0x300500c

    const-wide/16 v6, 0xb20

    const/16 v8, 0x800

    const/4 v9, 0x0

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->readFlags(JJIZ)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    move-result-object v2

    goto :goto_4

    .line 59
    :cond_9
    :goto_3
    nop

    .line 60
    nop

    .line 61
    nop

    .line 62
    nop

    .line 58
    const-wide/32 v4, 0x3005d90

    const-wide/16 v6, 0x28

    const/16 v8, 0x1a0

    const/4 v9, 0x1

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;->readFlags(JJIZ)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    move-result-object v2

    .line 57
    :goto_4
    return-object v2

    nop

    :sswitch_data_0
    .sparse-switch
        -0x377c7be0 -> :sswitch_4
        -0x259df1b5 -> :sswitch_3
        0x2d89ceec -> :sswitch_2
        0x718b29a9 -> :sswitch_1
        0x7ab9c319 -> :sswitch_0
    .end sparse-switch
.end method
