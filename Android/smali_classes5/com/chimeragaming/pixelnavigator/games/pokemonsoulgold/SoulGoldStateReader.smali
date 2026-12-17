.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;
.super Ljava/lang/Object;
.source "SoulGoldStateReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSoulGoldStateReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SoulGoldStateReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,51:1\n1#2:52\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0004\u0018\u0000 \u000e2\u00020\u0001:\u0001\u000eB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u0018\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\tH\u0002J\u0010\u0010\r\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "readLocation",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;",
        "littleEndianShort",
        "",
        "bytes",
        "",
        "offset",
        "littleEndianInt",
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
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader$Companion;

.field private static final ROM_END:J = 0x9ffffffL

.field private static final ROM_OFFSET_MASK:J = 0x1ffffffL

.field private static final ROM_START:J = 0x8000000L

.field public static final UNKNOWN_ROM_OFFSET:I = -0x1


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method private final littleEndianInt([B)I
    .locals 2
    .param p1, "bytes"    # [B

    .line 39
    const/4 v0, 0x0

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    .line 40
    const/4 v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    .line 39
    or-int/2addr v0, v1

    .line 41
    const/4 v1, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    .line 39
    or-int/2addr v0, v1

    .line 42
    const/4 v1, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    .line 39
    or-int/2addr v0, v1

    .line 42
    return v0
.end method

.method private final littleEndianShort([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 36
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
.method public final readLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .locals 18

    .line 7
    move-object/from16 v0, p0

    .line 8
    nop

    .line 7
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v2, 0x30040c4

    const/4 v4, 0x4

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_16

    move-object v3, v1

    .line 52
    .local v3, "it":[B
    const/4 v5, 0x0

    .line 7
    .local v5, "$i$a$-takeIf-SoulGoldStateReader$readLocation$pointer$1":I
    array-length v6, v3

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-lt v6, v4, :cond_0

    move v3, v7

    goto :goto_0

    :cond_0
    move v3, v8

    .end local v3    # "it":[B
    .end local v5    # "$i$a$-takeIf-SoulGoldStateReader$readLocation$pointer$1":I
    :goto_0
    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v2

    .line 8
    :goto_1
    if-eqz v1, :cond_15

    .line 7
    nop

    .line 8
    nop

    .line 52
    .local v1, "p0":[B
    const/4 v3, 0x0

    .local v3, "$i$f$readLocation$stub_for_inlining":I
    const/4 v5, 0x0

    .line 8
    .local v5, "$i$a$-let-SoulGoldStateReader$readLocation$pointer$2":I
    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;->littleEndianInt([B)I

    move-result v1

    .line 7
    .end local v1    # "p0":[B
    .end local v3    # "$i$f$readLocation$stub_for_inlining":I
    .end local v5    # "$i$a$-let-SoulGoldStateReader$readLocation$pointer$2":I
    nop

    .line 8
    int-to-long v5, v1

    .line 7
    nop

    .line 8
    const-wide v9, 0xffffffffL

    and-long/2addr v5, v9

    .line 7
    nop

    .line 9
    .local v5, "pointer":J
    const-wide/32 v11, 0x2000000

    cmp-long v1, v11, v5

    if-gtz v1, :cond_2

    const-wide/32 v11, 0x2040000

    cmp-long v1, v5, v11

    if-gez v1, :cond_2

    move v1, v7

    goto :goto_2

    :cond_2
    move v1, v8

    :goto_2
    if-nez v1, :cond_3

    return-object v2

    .line 10
    :cond_3
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v3, 0x8

    invoke-virtual {v1, v5, v6, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-eqz v1, :cond_14

    move-object v11, v1

    .line 52
    .local v11, "it":[B
    const/4 v12, 0x0

    .line 10
    .local v12, "$i$a$-takeIf-SoulGoldStateReader$readLocation$values$1":I
    array-length v13, v11

    if-lt v13, v3, :cond_4

    move v3, v7

    goto :goto_3

    :cond_4
    move v3, v8

    .end local v11    # "it":[B
    .end local v12    # "$i$a$-takeIf-SoulGoldStateReader$readLocation$values$1":I
    :goto_3
    if-eqz v3, :cond_5

    goto :goto_4

    :cond_5
    move-object v1, v2

    :goto_4
    if-nez v1, :cond_6

    move-object v4, v2

    goto/16 :goto_f

    .line 11
    .local v1, "values":[B
    :cond_6
    aget-byte v3, v1, v4

    and-int/lit16 v3, v3, 0xff

    .line 12
    .local v3, "mapGroup":I
    const/4 v11, 0x5

    aget-byte v11, v1, v11

    and-int/lit16 v15, v11, 0xff

    .line 13
    .local v15, "mapNumber":I
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v12, 0x32

    add-long/2addr v12, v5

    const/4 v14, 0x2

    invoke-virtual {v11, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v11

    .line 14
    if-eqz v11, :cond_13

    .line 13
    nop

    .line 14
    move-object v12, v11

    .line 52
    .local v12, "it":[B
    const/4 v13, 0x0

    .line 14
    .local v13, "$i$a$-takeIf-SoulGoldStateReader$readLocation$layoutIdBytes$1":I
    array-length v2, v12

    if-lt v2, v14, :cond_7

    move v2, v7

    goto :goto_5

    :cond_7
    move v2, v8

    .end local v12    # "it":[B
    .end local v13    # "$i$a$-takeIf-SoulGoldStateReader$readLocation$layoutIdBytes$1":I
    :goto_5
    if-eqz v2, :cond_8

    goto :goto_6

    :cond_8
    const/4 v11, 0x0

    .line 13
    :goto_6
    if-eqz v11, :cond_12

    move-object v2, v11

    .line 15
    .local v2, "layoutIdBytes":[B
    invoke-direct {v0, v2, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;->littleEndianShort([BI)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    .line 52
    .local v12, "it":I
    const/4 v13, 0x0

    .line 15
    .local v13, "$i$a$-takeIf-SoulGoldStateReader$readLocation$layoutId$1":I
    if-gt v7, v12, :cond_9

    const v7, 0xffff

    if-ge v12, v7, :cond_9

    const/4 v7, 0x1

    goto :goto_7

    :cond_9
    move v7, v8

    .end local v12    # "it":I
    .end local v13    # "$i$a$-takeIf-SoulGoldStateReader$readLocation$layoutId$1":I
    :goto_7
    if-eqz v7, :cond_a

    goto :goto_8

    :cond_a
    const/4 v11, 0x0

    :goto_8
    if-eqz v11, :cond_11

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v16

    .line 17
    .local v16, "layoutId":I
    nop

    .line 21
    nop

    .line 20
    nop

    .line 19
    nop

    .line 18
    nop

    .line 16
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v11, 0x2003828

    invoke-virtual {v7, v11, v12, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v7

    .line 17
    if-eqz v7, :cond_f

    .line 16
    nop

    .line 17
    move-object v11, v7

    .line 52
    .restart local v11    # "it":[B
    const/4 v12, 0x0

    .line 17
    .local v12, "$i$a$-takeIf-SoulGoldStateReader$readLocation$layoutPointer$1":I
    array-length v13, v11

    if-lt v13, v4, :cond_b

    const/4 v4, 0x1

    goto :goto_9

    :cond_b
    move v4, v8

    .end local v11    # "it":[B
    .end local v12    # "$i$a$-takeIf-SoulGoldStateReader$readLocation$layoutPointer$1":I
    :goto_9
    if-eqz v4, :cond_c

    goto :goto_a

    :cond_c
    const/4 v7, 0x0

    .line 18
    :goto_a
    if-eqz v7, :cond_f

    .line 16
    nop

    .line 18
    move-object v4, v7

    .line 52
    .local v4, "p0":[B
    const/4 v7, 0x0

    .local v7, "$i$f$readLocation$stub_for_inlining$5":I
    const/4 v11, 0x0

    .line 18
    .local v11, "$i$a$-let-SoulGoldStateReader$readLocation$layoutPointer$2":I
    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;->littleEndianInt([B)I

    move-result v4

    .line 19
    .end local v4    # "p0":[B
    .end local v7    # "$i$f$readLocation$stub_for_inlining$5":I
    .end local v11    # "$i$a$-let-SoulGoldStateReader$readLocation$layoutPointer$2":I
    nop

    .line 16
    nop

    .line 19
    int-to-long v11, v4

    .line 20
    nop

    .line 16
    nop

    .line 20
    and-long/2addr v9, v11

    .line 21
    nop

    .line 16
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 21
    move-object v7, v4

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    .line 52
    .local v9, "it":J
    const/4 v7, 0x0

    .line 21
    .local v7, "$i$a$-takeIf-SoulGoldStateReader$readLocation$layoutPointer$3":I
    const-wide/32 v11, 0x8000000

    cmp-long v11, v11, v9

    if-gtz v11, :cond_d

    const-wide/32 v11, 0xa000000

    cmp-long v11, v9, v11

    if-gez v11, :cond_d

    const/4 v7, 0x1

    goto :goto_b

    :cond_d
    move v7, v8

    .end local v7    # "$i$a$-takeIf-SoulGoldStateReader$readLocation$layoutPointer$3":I
    .end local v9    # "it":J
    :goto_b
    if-eqz v7, :cond_e

    move-object/from16 v17, v4

    goto :goto_c

    :cond_e
    const/16 v17, 0x0

    goto :goto_c

    .line 17
    :cond_f
    const/16 v17, 0x0

    .line 16
    :goto_c
    move-object/from16 v4, v17

    .line 22
    .local v4, "layoutPointer":Ljava/lang/Long;
    nop

    .line 23
    invoke-direct {v0, v1, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;->littleEndianShort([BI)I

    move-result v12

    .line 24
    invoke-direct {v0, v1, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;->littleEndianShort([BI)I

    move-result v13

    .line 25
    nop

    .line 26
    nop

    .line 27
    nop

    .line 31
    if-eqz v4, :cond_10

    move-object v7, v4

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    .line 52
    nop

    .local v7, "it":J
    const/4 v9, 0x0

    .line 31
    .local v9, "$i$a$-let-SoulGoldStateReader$readLocation$1":I
    const-wide/32 v10, 0x1ffffff

    and-long/2addr v10, v7

    long-to-int v7, v10

    move/from16 v17, v7

    .end local v7    # "it":J
    .end local v9    # "$i$a$-let-SoulGoldStateReader$readLocation$1":I
    goto :goto_d

    :cond_10
    const/4 v7, -0x1

    move/from16 v17, v7

    .line 22
    :goto_d
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    move-object v11, v7

    move v14, v3

    move v8, v15

    .end local v15    # "mapNumber":I
    .local v8, "mapNumber":I
    invoke-direct/range {v11 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;-><init>(IIIIII)V

    return-object v7

    .line 15
    .end local v4    # "layoutPointer":Ljava/lang/Long;
    .end local v8    # "mapNumber":I
    .end local v16    # "layoutId":I
    .restart local v15    # "mapNumber":I
    :cond_11
    const/4 v4, 0x0

    return-object v4

    .line 13
    .end local v2    # "layoutIdBytes":[B
    :cond_12
    move v8, v15

    const/4 v4, 0x0

    .end local v15    # "mapNumber":I
    .restart local v8    # "mapNumber":I
    goto :goto_e

    .line 14
    .end local v8    # "mapNumber":I
    .restart local v15    # "mapNumber":I
    :cond_13
    move-object v4, v2

    move v8, v15

    .end local v15    # "mapNumber":I
    .restart local v8    # "mapNumber":I
    :goto_e
    return-object v4

    .line 10
    .end local v1    # "values":[B
    .end local v3    # "mapGroup":I
    .end local v8    # "mapNumber":I
    :cond_14
    move-object v4, v2

    :goto_f
    return-object v4

    .line 8
    .end local v5    # "pointer":J
    :cond_15
    move-object v4, v2

    goto :goto_10

    .line 7
    :cond_16
    move-object v4, v2

    .line 8
    :goto_10
    return-object v4
.end method
