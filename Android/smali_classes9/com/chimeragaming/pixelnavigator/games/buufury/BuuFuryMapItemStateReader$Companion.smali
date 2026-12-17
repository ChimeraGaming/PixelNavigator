.class public final Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader$Companion;
.super Ljava/lang/Object;
.source "BuuFuryMapItemStateReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBuuFuryMapItemStateReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BuuFuryMapItemStateReader.kt\ncom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader$Companion\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,30:1\n774#2:31\n865#2,2:32\n*S KotlinDebug\n*F\n+ 1 BuuFuryMapItemStateReader.kt\ncom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader$Companion\n*L\n23#1:31\n23#1:32,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J)\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u0006\u0010\n\u001a\u00020\u000bH\u0000\u00a2\u0006\u0002\u0008\u000cR\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader$Companion;",
        "",
        "<init>",
        "()V",
        "FIELD_FLAGS",
        "",
        "unclaimed",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
        "items",
        "flags",
        "",
        "unclaimed$app_debug",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final unclaimed$app_debug(Ljava/util/List;[B)Ljava/util/List;
    .locals 16
    .param p1, "items"    # Ljava/util/List;
    .param p2, "flags"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;[B)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "items"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "flags"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 31
    .local v3, "$i$f$filter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 32
    .local v6, "$i$f$filterTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;

    .local v9, "item":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;
    const/4 v10, 0x0

    .line 24
    .local v10, "$i$a$-filter-BuuFuryMapItemStateReader$Companion$unclaimed$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;->getFlag()I

    move-result v11

    div-int/lit8 v11, v11, 0x8

    .line 25
    .local v11, "byteIndex":I
    const/4 v12, 0x1

    const/4 v13, 0x0

    if-ltz v11, :cond_1

    array-length v14, v1

    if-ge v11, v14, :cond_1

    move v14, v12

    goto :goto_1

    :cond_1
    move v14, v13

    :goto_1
    if-eqz v14, :cond_3

    .line 26
    aget-byte v14, v1, v11

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;->getFlag()I

    move-result v15

    rem-int/lit8 v15, v15, 0x8

    shl-int v15, v12, v15

    and-int/2addr v14, v15

    if-nez v14, :cond_2

    goto :goto_2

    :cond_2
    move v12, v13

    goto :goto_3

    :cond_3
    :goto_2
    nop

    .line 32
    .end local v9    # "item":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;
    .end local v10    # "$i$a$-filter-BuuFuryMapItemStateReader$Companion$unclaimed$1":I
    .end local v11    # "byteIndex":I
    :goto_3
    if-eqz v12, :cond_0

    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 33
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterTo":I
    check-cast v4, Ljava/util/List;

    .line 31
    nop

    .line 27
    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    return-object v4
.end method
