.class public final Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader$Companion;
.super Ljava/lang/Object;
.source "LegacyOfGokuObjectStateReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLegacyOfGokuObjectStateReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LegacyOfGokuObjectStateReader.kt\ncom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader$Companion\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,43:1\n774#2:44\n865#2:45\n866#2:47\n1#3:46\n*S KotlinDebug\n*F\n+ 1 LegacyOfGokuObjectStateReader.kt\ncom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader$Companion\n*L\n26#1:44\n26#1:45\n26#1:47\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J5\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\n2\u000c\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\n2\u0008\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u000eH\u0000\u00a2\u0006\u0002\u0008\u0010J\u0014\u0010\u0011\u001a\u00020\u0012*\u00020\u000e2\u0006\u0010\u0013\u001a\u00020\u0008H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader$Companion;",
        "",
        "<init>",
        "()V",
        "REMOVAL_FLAGS",
        "",
        "STORY_FLAGS",
        "MAX_FLAG_BIT",
        "",
        "visible",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
        "objects",
        "storyFlags",
        "",
        "removalFlags",
        "visible$app_debug",
        "isSet",
        "",
        "bit",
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

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader$Companion;-><init>()V

    return-void
.end method

.method private final isSet([BI)Z
    .locals 5
    .param p1, "$this$isSet"    # [B
    .param p2, "bit"    # I

    .line 38
    div-int/lit8 v0, p2, 0x8

    .line 39
    .local v0, "index":I
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_0

    array-length v3, p1

    if-ge v0, v3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    if-eqz v3, :cond_1

    aget-byte v3, p1, v0

    and-int/lit8 v4, p2, 0x7

    shl-int v4, v1, v4

    and-int/2addr v3, v4

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    return v1
.end method


# virtual methods
.method public final visible$app_debug(Ljava/util/List;[B[B)Ljava/util/List;
    .locals 18
    .param p1, "objects"    # Ljava/util/List;
    .param p2, "storyFlags"    # [B
    .param p3, "removalFlags"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
            ">;[B[B)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    const-string v3, "objects"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    move-object v3, v0

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 44
    .local v4, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v3

    .local v6, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 45
    .local v7, "$i$f$filterTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_0
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;

    .local v10, "item":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;
    const/4 v11, 0x0

    .line 27
    .local v11, "$i$a$-filter-LegacyOfGokuObjectStateReader$Companion$visible$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;->getConditionBit()Ljava/lang/Integer;

    move-result-object v12

    if-eqz v12, :cond_2

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    .line 46
    .local v12, "bit":I
    const/4 v14, 0x0

    .line 27
    .local v14, "$i$a$-let-LegacyOfGokuObjectStateReader$Companion$visible$1$storySet$1":I
    if-eqz v1, :cond_1

    sget-object v15, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader$Companion;

    invoke-direct {v15, v1, v12}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader$Companion;->isSet([BI)Z

    move-result v15

    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    goto :goto_1

    :cond_1
    const/4 v15, 0x0

    goto :goto_1

    .end local v12    # "bit":I
    .end local v14    # "$i$a$-let-LegacyOfGokuObjectStateReader$Companion$visible$1$storySet$1":I
    :cond_2
    const/4 v15, 0x0

    :goto_1
    move-object v12, v15

    .line 28
    .local v12, "storySet":Ljava/lang/Boolean;
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;->getCondition()I

    move-result v14

    const/4 v15, 0x0

    const/16 v16, 0x1

    packed-switch v14, :pswitch_data_0

    .line 31
    move/from16 v14, v16

    goto :goto_2

    .line 30
    :pswitch_0
    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    invoke-static {v12, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_3

    move/from16 v14, v16

    goto :goto_2

    :cond_3
    move v14, v15

    goto :goto_2

    .line 29
    :pswitch_1
    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    invoke-static {v12, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_4

    move/from16 v14, v16

    goto :goto_2

    :cond_4
    move v14, v15

    .line 28
    :goto_2
    nop

    .line 33
    .local v14, "conditionAllows":Z
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;->getRemovalBit()Ljava/lang/Integer;

    move-result-object v17

    if-eqz v17, :cond_6

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->intValue()I

    move-result v13

    .line 46
    .local v13, "bit":I
    const/16 v17, 0x0

    .line 33
    .local v17, "$i$a$-let-LegacyOfGokuObjectStateReader$Companion$visible$1$removed$1":I
    if-eqz v2, :cond_5

    sget-object v15, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader$Companion;

    invoke-direct {v15, v2, v13}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectStateReader$Companion;->isSet([BI)Z

    move-result v15

    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    move-object v13, v15

    goto :goto_3

    :cond_5
    const/4 v13, 0x0

    .end local v13    # "bit":I
    .end local v17    # "$i$a$-let-LegacyOfGokuObjectStateReader$Companion$visible$1$removed$1":I
    :goto_3
    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    invoke-static {v13, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    goto :goto_4

    :cond_6
    const/4 v13, 0x0

    .line 34
    .local v13, "removed":Z
    :goto_4
    if-eqz v14, :cond_7

    if-nez v13, :cond_7

    move/from16 v15, v16

    goto :goto_5

    :cond_7
    const/4 v15, 0x0

    .line 45
    .end local v10    # "item":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;
    .end local v11    # "$i$a$-filter-LegacyOfGokuObjectStateReader$Companion$visible$1":I
    .end local v12    # "storySet":Ljava/lang/Boolean;
    .end local v13    # "removed":Z
    .end local v14    # "conditionAllows":Z
    :goto_5
    if-eqz v15, :cond_0

    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 47
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_8
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 44
    nop

    .line 35
    .end local v3    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filter":I
    return-object v5

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
