.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;
.super Ljava/lang/Object;
.source "BreathOfFireIVMapItemCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBreathOfFireIVMapItemCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BreathOfFireIVMapItemCatalog.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog\n+ 2 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,57:1\n763#2,2:58\n779#2,4:60\n*S KotlinDebug\n*F\n+ 1 BreathOfFireIVMapItemCatalog.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog\n*L\n24#1:58,2\n24#1:60,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0018\u0000 \u000f2\u00020\u0001:\u0001\u000fB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u001c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010\u000c\u001a\u00020\u00082\u0006\u0010\r\u001a\u00020\u000eR \u0010\u0006\u001a\u0014\u0012\u0004\u0012\u00020\u0008\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\n0\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "itemsByMap",
        "",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;",
        "items",
        "areaKey",
        "descriptor",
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
.field public static final CATALOG_PATH:Ljava/lang/String; = "games/breath_of_fire_iv/items/map_items.json"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final CONTAINERS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog$Companion;


# instance fields
.field private final itemsByMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog$Companion;

    .line 54
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "chest"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "bag"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "hidden"

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;->CONTAINERS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 43
    .param p1, "context"    # Landroid/content/Context;

    move-object/from16 v1, p0

    const-string v0, "getString(...)"

    const-string v2, "context"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 47
    nop

    .line 20
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, v1

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;

    .local v2, "$this$itemsByMap_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;
    const/4 v4, 0x0

    .line 21
    .local v4, "$i$a$-runCatching-BreathOfFireIVMapItemCatalog$itemsByMap$1":I
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    const-string v6, "games/breath_of_fire_iv/items/map_items.json"

    invoke-virtual {v5, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    const-string v6, "open(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v6, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v7, Ljava/io/InputStreamReader;

    invoke-direct {v7, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v7, Ljava/io/Reader;

    instance-of v5, v7, Ljava/io/BufferedReader;

    if-eqz v5, :cond_0

    check-cast v7, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v5, Ljava/io/BufferedReader;

    const/16 v6, 0x2000

    invoke-direct {v5, v7, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v7, v5

    :goto_0
    check-cast v7, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v5, v7

    check-cast v5, Ljava/io/BufferedReader;

    .local v5, "reader":Ljava/io/BufferedReader;
    const/4 v6, 0x0

    .line 22
    .local v6, "$i$a$-use-BreathOfFireIVMapItemCatalog$itemsByMap$1$root$1":I
    new-instance v8, Lorg/json/JSONObject;

    move-object v9, v5

    check-cast v9, Ljava/io/Reader;

    invoke-static {v9}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 21
    .end local v5    # "reader":Ljava/io/BufferedReader;
    .end local v6    # "$i$a$-use-BreathOfFireIVMapItemCatalog$itemsByMap$1$root$1":I
    const/4 v5, 0x0

    :try_start_2
    invoke-static {v7, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v5, v8

    .line 24
    .local v5, "root":Lorg/json/JSONObject;
    invoke-virtual {v5}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v6

    const-string v7, "keys(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v6

    .local v6, "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    const/4 v7, 0x0

    .line 58
    .local v7, "$i$f$associateWith":I
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    .line 59
    .local v8, "result$iv":Ljava/util/LinkedHashMap;
    move-object v9, v6

    .local v9, "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    const/4 v10, 0x0

    .line 60
    .local v10, "$i$f$associateWithTo":I
    invoke-interface {v9}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 61
    .local v12, "element$iv$iv":Ljava/lang/Object;
    move-object v13, v8

    check-cast v13, Ljava/util/Map;

    move-object v14, v12

    check-cast v14, Ljava/lang/String;

    .local v14, "key":Ljava/lang/String;
    const/4 v15, 0x0

    .line 25
    .local v15, "$i$a$-associateWith-BreathOfFireIVMapItemCatalog$itemsByMap$1$1":I
    invoke-virtual {v5, v14}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v16

    move-object/from16 v17, v16

    .line 26
    .local v17, "entries":Lorg/json/JSONArray;
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v16

    move-object/from16 v18, v16

    .local v18, "$this$itemsByMap_u24lambda_u244_u24lambda_u243_u24lambda_u242":Ljava/util/List;
    const/16 v19, 0x0

    .line 27
    .local v19, "$i$a$-buildList-BreathOfFireIVMapItemCatalog$itemsByMap$1$1$1":I
    move-object/from16 v20, v2

    .end local v2    # "$this$itemsByMap_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;
    .local v20, "$this$itemsByMap_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;
    invoke-virtual/range {v17 .. v17}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/16 v21, 0x0

    move/from16 v3, v21

    :goto_2
    if-ge v3, v2, :cond_2

    move/from16 v21, v3

    .local v21, "index":I
    const/16 v22, 0x0

    .line 28
    .local v22, "$i$a$-repeat-BreathOfFireIVMapItemCatalog$itemsByMap$1$1$1$1":I
    move/from16 v23, v2

    move-object/from16 v2, v17

    move/from16 v17, v4

    move/from16 v4, v21

    .end local v21    # "index":I
    .local v2, "entries":Lorg/json/JSONArray;
    .local v4, "index":I
    .local v17, "$i$a$-runCatching-BreathOfFireIVMapItemCatalog$itemsByMap$1":I
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v21

    move-object/from16 v24, v21

    .line 29
    .local v24, "entry":Lorg/json/JSONObject;
    move-object/from16 v21, v2

    .end local v2    # "entries":Lorg/json/JSONArray;
    .local v21, "entries":Lorg/json/JSONArray;
    const-string v2, "container"

    move/from16 v25, v4

    move-object/from16 v4, v24

    .end local v24    # "entry":Lorg/json/JSONObject;
    .local v4, "entry":Lorg/json/JSONObject;
    .local v25, "index":I
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 30
    .local v2, "container":Ljava/lang/String;
    move-object/from16 v24, v5

    .end local v5    # "root":Lorg/json/JSONObject;
    .local v24, "root":Lorg/json/JSONObject;
    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;->CONTAINERS:Ljava/util/Set;

    invoke-interface {v5, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 31
    nop

    .line 32
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;

    .line 33
    move-object/from16 v36, v6

    .end local v6    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .local v36, "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    const-string v6, "areaKey"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    move/from16 v37, v7

    .end local v7    # "$i$f$associateWith":I
    .local v37, "$i$f$associateWith":I
    const-string v7, "descriptor"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v28

    .line 35
    const-string v7, "x"

    move-object/from16 v38, v9

    move/from16 v39, v10

    .end local v9    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v10    # "$i$f$associateWithTo":I
    .local v38, "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .local v39, "$i$f$associateWithTo":I
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v9

    double-to-float v7, v9

    .line 36
    const-string v9, "y"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v9

    double-to-float v9, v9

    .line 37
    const-string v10, "z"

    move-object/from16 v40, v11

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v10

    double-to-float v10, v10

    .line 38
    const-string v11, "name"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    move-object/from16 v41, v0

    const-string v0, "quantity"

    move-object/from16 v42, v14

    .end local v14    # "key":Ljava/lang/String;
    .local v42, "key":Ljava/lang/String;
    const/4 v14, 0x1

    invoke-virtual {v4, v0, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v33

    .line 40
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 41
    const-string v0, "stateFlag"

    const/4 v14, -0x1

    invoke-virtual {v4, v0, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v35

    .line 32
    move-object/from16 v26, v5

    move-object/from16 v27, v6

    move/from16 v29, v7

    move/from16 v30, v9

    move/from16 v31, v10

    move-object/from16 v32, v11

    move-object/from16 v34, v2

    invoke-direct/range {v26 .. v35}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;-><init>(Ljava/lang/String;IFFFLjava/lang/String;ILjava/lang/String;I)V

    .line 31
    move-object/from16 v0, v18

    .end local v18    # "$this$itemsByMap_u24lambda_u244_u24lambda_u243_u24lambda_u242":Ljava/util/List;
    .local v0, "$this$itemsByMap_u24lambda_u244_u24lambda_u243_u24lambda_u242":Ljava/util/List;
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 44
    nop

    .line 27
    .end local v2    # "container":Ljava/lang/String;
    .end local v4    # "entry":Lorg/json/JSONObject;
    .end local v22    # "$i$a$-repeat-BreathOfFireIVMapItemCatalog$itemsByMap$1$1$1$1":I
    .end local v25    # "index":I
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v18, v0

    move/from16 v4, v17

    move-object/from16 v17, v21

    move/from16 v2, v23

    move-object/from16 v5, v24

    move-object/from16 v6, v36

    move/from16 v7, v37

    move-object/from16 v9, v38

    move/from16 v10, v39

    move-object/from16 v11, v40

    move-object/from16 v0, v41

    move-object/from16 v14, v42

    goto/16 :goto_2

    .line 30
    .end local v0    # "$this$itemsByMap_u24lambda_u244_u24lambda_u243_u24lambda_u242":Ljava/util/List;
    .end local v36    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .end local v37    # "$i$f$associateWith":I
    .end local v38    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v39    # "$i$f$associateWithTo":I
    .end local v42    # "key":Ljava/lang/String;
    .restart local v2    # "container":Ljava/lang/String;
    .restart local v4    # "entry":Lorg/json/JSONObject;
    .restart local v6    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .restart local v7    # "$i$f$associateWith":I
    .restart local v9    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .restart local v10    # "$i$f$associateWithTo":I
    .restart local v14    # "key":Ljava/lang/String;
    .restart local v18    # "$this$itemsByMap_u24lambda_u244_u24lambda_u243_u24lambda_u242":Ljava/util/List;
    .restart local v22    # "$i$a$-repeat-BreathOfFireIVMapItemCatalog$itemsByMap$1$1$1$1":I
    .restart local v25    # "index":I
    :cond_1
    move-object/from16 v36, v6

    move/from16 v37, v7

    move-object/from16 v38, v9

    move/from16 v39, v10

    move-object/from16 v42, v14

    move-object/from16 v0, v18

    .end local v6    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .end local v7    # "$i$f$associateWith":I
    .end local v9    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v10    # "$i$f$associateWithTo":I
    .end local v14    # "key":Ljava/lang/String;
    .end local v18    # "$this$itemsByMap_u24lambda_u244_u24lambda_u243_u24lambda_u242":Ljava/util/List;
    .restart local v0    # "$this$itemsByMap_u24lambda_u244_u24lambda_u243_u24lambda_u242":Ljava/util/List;
    .restart local v36    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .restart local v37    # "$i$f$associateWith":I
    .restart local v38    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .restart local v39    # "$i$f$associateWithTo":I
    .restart local v42    # "key":Ljava/lang/String;
    const-string v3, "Failed requirement."

    new-instance v5, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v5

    .line 45
    .end local v0    # "$this$itemsByMap_u24lambda_u244_u24lambda_u243_u24lambda_u242":Ljava/util/List;
    .end local v2    # "container":Ljava/lang/String;
    .end local v21    # "entries":Lorg/json/JSONArray;
    .end local v22    # "$i$a$-repeat-BreathOfFireIVMapItemCatalog$itemsByMap$1$1$1$1":I
    .end local v24    # "root":Lorg/json/JSONObject;
    .end local v25    # "index":I
    .end local v36    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .end local v37    # "$i$f$associateWith":I
    .end local v38    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v39    # "$i$f$associateWithTo":I
    .end local v42    # "key":Ljava/lang/String;
    .local v4, "$i$a$-runCatching-BreathOfFireIVMapItemCatalog$itemsByMap$1":I
    .restart local v5    # "root":Lorg/json/JSONObject;
    .restart local v6    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .restart local v7    # "$i$f$associateWith":I
    .restart local v9    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .restart local v10    # "$i$f$associateWithTo":I
    .restart local v14    # "key":Ljava/lang/String;
    .local v17, "entries":Lorg/json/JSONArray;
    .restart local v18    # "$this$itemsByMap_u24lambda_u244_u24lambda_u243_u24lambda_u242":Ljava/util/List;
    .restart local p1    # "context":Landroid/content/Context;
    :cond_2
    move-object/from16 v41, v0

    move-object/from16 v24, v5

    move-object/from16 v36, v6

    move/from16 v37, v7

    move-object/from16 v38, v9

    move/from16 v39, v10

    move-object/from16 v40, v11

    move-object/from16 v42, v14

    move-object/from16 v21, v17

    move-object/from16 v0, v18

    move/from16 v17, v4

    .line 26
    .end local v4    # "$i$a$-runCatching-BreathOfFireIVMapItemCatalog$itemsByMap$1":I
    .end local v5    # "root":Lorg/json/JSONObject;
    .end local v6    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .end local v7    # "$i$f$associateWith":I
    .end local v9    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v10    # "$i$f$associateWithTo":I
    .end local v14    # "key":Ljava/lang/String;
    .end local v18    # "$this$itemsByMap_u24lambda_u244_u24lambda_u243_u24lambda_u242":Ljava/util/List;
    .end local v19    # "$i$a$-buildList-BreathOfFireIVMapItemCatalog$itemsByMap$1$1$1":I
    .local v17, "$i$a$-runCatching-BreathOfFireIVMapItemCatalog$itemsByMap$1":I
    .restart local v21    # "entries":Lorg/json/JSONArray;
    .restart local v24    # "root":Lorg/json/JSONObject;
    .restart local v36    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .restart local v37    # "$i$f$associateWith":I
    .restart local v38    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .restart local v39    # "$i$f$associateWithTo":I
    .restart local v42    # "key":Ljava/lang/String;
    invoke-static/range {v16 .. v16}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 45
    nop

    .line 61
    .end local v15    # "$i$a$-associateWith-BreathOfFireIVMapItemCatalog$itemsByMap$1$1":I
    .end local v21    # "entries":Lorg/json/JSONArray;
    .end local v42    # "key":Ljava/lang/String;
    invoke-interface {v13, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v3, p1

    move/from16 v4, v17

    move-object/from16 v2, v20

    move-object/from16 v5, v24

    move-object/from16 v6, v36

    move/from16 v7, v37

    move-object/from16 v9, v38

    move/from16 v10, v39

    move-object/from16 v11, v40

    move-object/from16 v0, v41

    goto/16 :goto_1

    .line 63
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    .end local v17    # "$i$a$-runCatching-BreathOfFireIVMapItemCatalog$itemsByMap$1":I
    .end local v20    # "$this$itemsByMap_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;
    .end local v24    # "root":Lorg/json/JSONObject;
    .end local v36    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .end local v37    # "$i$f$associateWith":I
    .end local v38    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v39    # "$i$f$associateWithTo":I
    .local v2, "$this$itemsByMap_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;
    .restart local v4    # "$i$a$-runCatching-BreathOfFireIVMapItemCatalog$itemsByMap$1":I
    .restart local v5    # "root":Lorg/json/JSONObject;
    .restart local v6    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .restart local v7    # "$i$f$associateWith":I
    .restart local v9    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .restart local v10    # "$i$f$associateWithTo":I
    :cond_3
    move-object/from16 v20, v2

    move/from16 v17, v4

    move-object/from16 v24, v5

    move-object/from16 v36, v6

    move/from16 v37, v7

    move-object/from16 v38, v9

    move/from16 v39, v10

    .end local v2    # "$this$itemsByMap_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;
    .end local v4    # "$i$a$-runCatching-BreathOfFireIVMapItemCatalog$itemsByMap$1":I
    .end local v5    # "root":Lorg/json/JSONObject;
    .end local v6    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .end local v7    # "$i$f$associateWith":I
    .end local v9    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v10    # "$i$f$associateWithTo":I
    .restart local v17    # "$i$a$-runCatching-BreathOfFireIVMapItemCatalog$itemsByMap$1":I
    .restart local v20    # "$this$itemsByMap_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;
    .restart local v24    # "root":Lorg/json/JSONObject;
    .restart local v36    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .restart local v37    # "$i$f$associateWith":I
    .restart local v38    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .restart local v39    # "$i$f$associateWithTo":I
    move-object v0, v8

    check-cast v0, Ljava/util/Map;

    .line 59
    .end local v38    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v39    # "$i$f$associateWithTo":I
    nop

    .line 46
    .end local v8    # "result$iv":Ljava/util/LinkedHashMap;
    .end local v36    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .end local v37    # "$i$f$associateWith":I
    nop

    .line 20
    .end local v17    # "$i$a$-runCatching-BreathOfFireIVMapItemCatalog$itemsByMap$1":I
    .end local v20    # "$this$itemsByMap_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;
    .end local v24    # "root":Lorg/json/JSONObject;
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    .line 21
    .restart local v2    # "$this$itemsByMap_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;
    .restart local v4    # "$i$a$-runCatching-BreathOfFireIVMapItemCatalog$itemsByMap$1":I
    :catchall_0
    move-exception v0

    move-object/from16 v20, v2

    move/from16 v17, v4

    move-object v2, v0

    .end local v2    # "$this$itemsByMap_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;
    .end local v4    # "$i$a$-runCatching-BreathOfFireIVMapItemCatalog$itemsByMap$1":I
    .end local p1    # "context":Landroid/content/Context;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v17    # "$i$a$-runCatching-BreathOfFireIVMapItemCatalog$itemsByMap$1":I
    .restart local v20    # "$this$itemsByMap_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_4
    invoke-static {v7, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 20
    .end local v17    # "$i$a$-runCatching-BreathOfFireIVMapItemCatalog$itemsByMap$1":I
    .end local v20    # "$this$itemsByMap_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_2
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 47
    :goto_3
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object v0, v2

    :cond_4
    check-cast v0, Ljava/util/Map;

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;->itemsByMap:Ljava/util/Map;

    .line 19
    return-void
.end method

.method public static final synthetic access$getCONTAINERS$cp()Ljava/util/Set;
    .locals 1

    .line 19
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;->CONTAINERS:Ljava/util/Set;

    return-object v0
.end method


# virtual methods
.method public final items(Ljava/lang/String;I)Ljava/util/List;
    .locals 3
    .param p1, "areaKey"    # Ljava/lang/String;
    .param p2, "descriptor"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;",
            ">;"
        }
    .end annotation

    const-string v0, "areaKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;->itemsByMap:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    :cond_0
    return-object v0
.end method
