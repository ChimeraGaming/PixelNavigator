.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;
.super Ljava/lang/Object;
.source "OdysseyFlagReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nOdysseyFlagReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 OdysseyFlagReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,62:1\n1#2:63\n774#3:64\n865#3,2:65\n*S KotlinDebug\n*F\n+ 1 OdysseyFlagReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader\n*L\n41#1:64\n41#1:65,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0002\u0018\u0000 \u00112\u00020\u0001:\u0001\u0011B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\"\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\t2\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010\u000c\u001a\u00020\u0007J\u0010\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "snapshot",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;",
        "unclaimed",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;",
        "items",
        "flags",
        "littleEndianInt",
        "",
        "bytes",
        "",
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
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader$Companion;

.field private static final EXPANDED_FLAG_BYTES:I = 0x200

.field private static final STANDARD_FLAG_BYTES:I = 0x120


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method private final littleEndianInt([B)I
    .locals 2
    .param p1, "bytes"    # [B

    .line 51
    const/4 v0, 0x0

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    .line 52
    const/4 v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    .line 51
    or-int/2addr v0, v1

    .line 53
    const/4 v1, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    .line 51
    or-int/2addr v0, v1

    .line 54
    const/4 v1, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    .line 51
    or-int/2addr v0, v1

    .line 54
    return v0
.end method


# virtual methods
.method public final snapshot()Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;
    .locals 8

    .line 24
    nop

    .line 28
    nop

    .line 27
    nop

    .line 26
    nop

    .line 24
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x3005008

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    .line 25
    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 24
    nop

    .line 25
    move-object v2, v0

    .line 63
    .local v2, "it":[B
    const/4 v4, 0x0

    .line 25
    .local v4, "$i$a$-takeIf-OdysseyFlagReader$snapshot$saveBlock$1":I
    array-length v5, v2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-lt v5, v3, :cond_0

    move v2, v6

    goto :goto_0

    :cond_0
    move v2, v7

    .end local v2    # "it":[B
    .end local v4    # "$i$a$-takeIf-OdysseyFlagReader$snapshot$saveBlock$1":I
    :goto_0
    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    .line 26
    :goto_1
    if-eqz v0, :cond_6

    .line 24
    nop

    .line 26
    nop

    .line 63
    .local v0, "p0":[B
    const/4 v2, 0x0

    .local v2, "$i$f$snapshot$stub_for_inlining":I
    const/4 v3, 0x0

    .line 26
    .local v3, "$i$a$-let-OdysseyFlagReader$snapshot$saveBlock$2":I
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;->littleEndianInt([B)I

    move-result v0

    .line 27
    .end local v0    # "p0":[B
    .end local v2    # "$i$f$snapshot$stub_for_inlining":I
    .end local v3    # "$i$a$-let-OdysseyFlagReader$snapshot$saveBlock$2":I
    nop

    .line 24
    nop

    .line 27
    int-to-long v2, v0

    .line 28
    nop

    .line 24
    nop

    .line 28
    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    .line 24
    nop

    .line 30
    .local v2, "saveBlock":J
    const-wide/32 v4, 0x2000000

    cmp-long v0, v4, v2

    if-gtz v0, :cond_2

    const-wide/32 v4, 0x2040000

    cmp-long v0, v2, v4

    if-gez v0, :cond_2

    goto :goto_2

    :cond_2
    move v6, v7

    :goto_2
    if-nez v6, :cond_3

    return-object v1

    .line 31
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v4, 0xee0

    add-long/2addr v4, v2

    const/16 v6, 0x120

    invoke-virtual {v0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_4

    .line 32
    return-object v1

    .line 33
    .local v0, "standard":[B
    :cond_4
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v5, 0x203b174

    const/16 v7, 0x200

    invoke-virtual {v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v4

    if-nez v4, :cond_5

    .line 34
    return-object v1

    .line 33
    :cond_5
    move-object v1, v4

    .line 35
    .local v1, "expanded":[B
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;

    invoke-direct {v4, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;-><init>([B[B)V

    return-object v4

    .line 29
    .end local v0    # "standard":[B
    .end local v1    # "expanded":[B
    .end local v2    # "saveBlock":J
    :cond_6
    return-object v1
.end method

.method public final unclaimed(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;)Ljava/util/List;
    .locals 17
    .param p1, "items"    # Ljava/util/List;
    .param p2, "flags"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "items"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "flags"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 64
    .local v3, "$i$f$filter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 65
    .local v6, "$i$f$filterTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;

    .local v9, "item":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    const/4 v10, 0x0

    .line 42
    .local v10, "$i$a$-filter-OdysseyFlagReader$unclaimed$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v11

    .line 43
    const-string v12, "pickup"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    const/4 v13, 0x1

    const/4 v14, 0x0

    if-eqz v12, :cond_1

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getFlag()I

    move-result v11

    goto :goto_3

    .line 44
    :cond_1
    const-string v12, "hidden"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    const/4 v12, -0x1

    if-eqz v11, :cond_5

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getHiddenId()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    move-object v15, v11

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v15

    .line 63
    .local v15, "it":I
    const/16 v16, 0x0

    .line 44
    .local v16, "$i$a$-takeIf-OdysseyFlagReader$unclaimed$1$flag$1":I
    if-ltz v15, :cond_2

    move v15, v13

    goto :goto_1

    :cond_2
    move v15, v14

    .end local v15    # "it":I
    .end local v16    # "$i$a$-takeIf-OdysseyFlagReader$unclaimed$1$flag$1":I
    :goto_1
    if-eqz v15, :cond_3

    goto :goto_2

    :cond_3
    const/4 v11, 0x0

    :goto_2
    if-eqz v11, :cond_4

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    add-int/lit16 v11, v11, 0x3e8

    goto :goto_3

    :cond_4
    move v11, v12

    goto :goto_3

    .line 45
    :cond_5
    move v11, v12

    .line 42
    :goto_3
    nop

    .line 47
    .local v11, "flag":I
    if-ltz v11, :cond_7

    invoke-virtual {v1, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->isSet(I)Z

    move-result v12

    if-nez v12, :cond_6

    goto :goto_4

    :cond_6
    move v13, v14

    .line 65
    .end local v9    # "item":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    .end local v10    # "$i$a$-filter-OdysseyFlagReader$unclaimed$1":I
    .end local v11    # "flag":I
    :cond_7
    :goto_4
    if-eqz v13, :cond_0

    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 66
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    :cond_8
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterTo":I
    check-cast v4, Ljava/util/List;

    .line 64
    nop

    .line 48
    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    return-object v4
.end method
