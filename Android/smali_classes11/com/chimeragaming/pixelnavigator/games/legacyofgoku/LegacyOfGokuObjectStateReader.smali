.class public final Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader;
.super Ljava/lang/Object;
.source "LegacyOfGokuObjectStateReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLegacyOfGokuObjectStateReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LegacyOfGokuObjectStateReader.kt\ncom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,43:1\n1611#2,9:44\n1863#2:53\n1864#2:55\n1620#2:56\n1611#2,9:58\n1863#2:67\n1864#2:69\n1620#2:70\n1#3:54\n1#3:57\n1#3:68\n1#3:71\n*S KotlinDebug\n*F\n+ 1 LegacyOfGokuObjectStateReader.kt\ncom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader\n*L\n8#1:44,9\n8#1:53\n8#1:55\n8#1:56\n11#1:58,9\n11#1:67\n11#1:69\n11#1:70\n8#1:54\n11#1:68\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 \n2\u00020\u0001:\u0001\nB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u001a\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "visible",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
        "objects",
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
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader$Companion;

.field private static final MAX_FLAG_BIT:I = 0xfff

.field public static final REMOVAL_FLAGS:J = 0x3000028L

.field public static final STORY_FLAGS:J = 0x3000038L


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method


# virtual methods
.method public final visible(Ljava/util/List;)Ljava/util/List;
    .locals 21
    .param p1, "objects"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "objects"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 9
    :cond_0
    nop

    .line 10
    nop

    .line 8
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 44
    .local v3, "$i$f$mapNotNull":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 52
    .local v6, "$i$f$mapNotNullTo":I
    move-object v7, v5

    .local v7, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 53
    .local v8, "$i$f$forEach":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    .local v11, "element$iv$iv":Ljava/lang/Object;
    const/4 v12, 0x0

    .line 52
    .local v12, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object v13, v11

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;

    .local v13, "p0":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;
    const/4 v14, 0x0

    .local v14, "$i$f$visible$stub_for_inlining":I
    const/4 v15, 0x0

    .line 8
    .local v15, "$i$a$-mapNotNull-LegacyOfGokuObjectStateReader$visible$storyBytes$1":I
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;->getConditionBit()Ljava/lang/Integer;

    move-result-object v13

    .line 52
    .end local v13    # "p0":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;
    .end local v14    # "$i$f$visible$stub_for_inlining":I
    .end local v15    # "$i$a$-mapNotNull-LegacyOfGokuObjectStateReader$visible$storyBytes$1":I
    if-eqz v13, :cond_1

    .line 54
    .local v13, "it$iv$iv":Ljava/lang/Object;
    const/4 v14, 0x0

    .line 52
    .local v14, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v4, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 53
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    .end local v12    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v13    # "it$iv$iv":Ljava/lang/Object;
    .end local v14    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_1
    nop

    .end local v10    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_0

    .line 55
    :cond_2
    nop

    .line 56
    .end local v7    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$forEach":I
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapNotNullTo":I
    check-cast v4, Ljava/util/List;

    .line 44
    nop

    .line 8
    .end local v2    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$mapNotNull":I
    check-cast v4, Ljava/lang/Iterable;

    .line 9
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->maxOrNull(Ljava/lang/Iterable;)Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    const/16 v3, 0x1000

    const/4 v4, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_5

    .line 8
    nop

    .line 9
    move-object v7, v2

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 57
    .local v7, "it":I
    const/4 v8, 0x0

    .line 9
    .local v8, "$i$a$-takeIf-LegacyOfGokuObjectStateReader$visible$storyBytes$2":I
    if-ltz v7, :cond_3

    if-ge v7, v3, :cond_3

    move v7, v4

    goto :goto_1

    :cond_3
    const/4 v7, 0x0

    .end local v7    # "it":I
    .end local v8    # "$i$a$-takeIf-LegacyOfGokuObjectStateReader$visible$storyBytes$2":I
    :goto_1
    if-eqz v7, :cond_4

    goto :goto_2

    :cond_4
    move-object v2, v6

    .line 10
    :goto_2
    if-eqz v2, :cond_5

    .line 8
    nop

    .line 10
    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 57
    .local v2, "highest":I
    const/4 v7, 0x0

    .line 10
    .local v7, "$i$a$-let-LegacyOfGokuObjectStateReader$visible$storyBytes$3":I
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    div-int/lit8 v9, v2, 0x8

    add-int/2addr v9, v4

    const-wide/32 v10, 0x3000038

    invoke-virtual {v8, v10, v11, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    .end local v2    # "highest":I
    .end local v7    # "$i$a$-let-LegacyOfGokuObjectStateReader$visible$storyBytes$3":I
    goto :goto_3

    .line 9
    :cond_5
    move-object v2, v6

    .line 8
    :goto_3
    nop

    .line 12
    .local v2, "storyBytes":[B
    nop

    .line 13
    nop

    .line 11
    move-object v7, v1

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 58
    .local v8, "$i$f$mapNotNull":I
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/Collection;

    .local v9, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v7

    .local v10, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 66
    .local v11, "$i$f$mapNotNullTo":I
    move-object v12, v10

    .local v12, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 67
    .local v13, "$i$f$forEach":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_4
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_7

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .local v15, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v16, v15

    .local v16, "element$iv$iv":Ljava/lang/Object;
    const/16 v17, 0x0

    .line 66
    .local v17, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v18, v16

    check-cast v18, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;

    .local v18, "p0":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;
    const/16 v19, 0x0

    .local v19, "$i$f$visible$stub_for_inlining$2":I
    const/16 v20, 0x0

    .line 11
    .local v20, "$i$a$-mapNotNull-LegacyOfGokuObjectStateReader$visible$removalBytes$1":I
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;->getRemovalBit()Ljava/lang/Integer;

    move-result-object v18

    .line 66
    .end local v18    # "p0":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;
    .end local v19    # "$i$f$visible$stub_for_inlining$2":I
    .end local v20    # "$i$a$-mapNotNull-LegacyOfGokuObjectStateReader$visible$removalBytes$1":I
    if-eqz v18, :cond_6

    move-object/from16 v19, v18

    .line 68
    .local v19, "it$iv$iv":Ljava/lang/Object;
    const/16 v18, 0x0

    .line 66
    .local v18, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    move-object/from16 v5, v19

    .end local v19    # "it$iv$iv":Ljava/lang/Object;
    .local v5, "it$iv$iv":Ljava/lang/Object;
    invoke-interface {v9, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 67
    .end local v5    # "it$iv$iv":Ljava/lang/Object;
    .end local v16    # "element$iv$iv":Ljava/lang/Object;
    .end local v17    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v18    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_6
    nop

    .end local v15    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_4

    .line 69
    :cond_7
    nop

    .line 70
    .end local v12    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$forEach":I
    nop

    .end local v9    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$mapNotNullTo":I
    move-object v5, v9

    check-cast v5, Ljava/util/List;

    .line 58
    nop

    .line 11
    .end local v7    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapNotNull":I
    check-cast v5, Ljava/lang/Iterable;

    .line 12
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->maxOrNull(Ljava/lang/Iterable;)Ljava/lang/Comparable;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_a

    .line 11
    nop

    .line 12
    move-object v7, v5

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 71
    .local v7, "it":I
    const/4 v8, 0x0

    .line 12
    .local v8, "$i$a$-takeIf-LegacyOfGokuObjectStateReader$visible$removalBytes$2":I
    if-ltz v7, :cond_8

    if-ge v7, v3, :cond_8

    move/from16 v20, v4

    goto :goto_5

    :cond_8
    const/16 v20, 0x0

    .end local v7    # "it":I
    .end local v8    # "$i$a$-takeIf-LegacyOfGokuObjectStateReader$visible$removalBytes$2":I
    :goto_5
    if-eqz v20, :cond_9

    goto :goto_6

    :cond_9
    move-object v5, v6

    .line 13
    :goto_6
    if-eqz v5, :cond_a

    .line 11
    nop

    .line 13
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 71
    .local v3, "highest":I
    const/4 v5, 0x0

    .line 13
    .local v5, "$i$a$-let-LegacyOfGokuObjectStateReader$visible$removalBytes$3":I
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    div-int/lit8 v7, v3, 0x8

    add-int/2addr v7, v4

    const-wide/32 v8, 0x3000028

    invoke-virtual {v6, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v6

    .end local v3    # "highest":I
    .end local v5    # "$i$a$-let-LegacyOfGokuObjectStateReader$visible$removalBytes$3":I
    goto :goto_7

    .line 12
    :cond_a
    nop

    .line 11
    :goto_7
    move-object v3, v6

    .line 14
    .local v3, "removalBytes":[B
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader$Companion;

    invoke-virtual {v4, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader$Companion;->visible$app_debug(Ljava/util/List;[B[B)Ljava/util/List;

    move-result-object v4

    return-object v4
.end method
