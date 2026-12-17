.class public final Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
.super Ljava/lang/Object;
.source "LegacyOfGokuObjectCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLegacyOfGokuObjectCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LegacyOfGokuObjectCatalog.kt\ncom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,220:1\n1#2:221\n662#3:222\n743#3,4:223\n*S KotlinDebug\n*F\n+ 1 LegacyOfGokuObjectCatalog.kt\ncom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog\n*L\n90#1:222\n90#1:223,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u0000 \u00152\u00020\u0001:\u0002\u0014\u0015B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0014\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u00112\u0006\u0010\u0013\u001a\u00020\u000cR\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001d\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;",
        "",
        "context",
        "Landroid/content/Context;",
        "pack",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;",
        "<init>",
        "(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)V",
        "parsed",
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;",
        "actorArtwork",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActorArtwork;",
        "getActorArtwork",
        "()Ljava/util/Map;",
        "objects",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
        "mapId",
        "ParsedCatalog",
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
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;


# instance fields
.field private final actorArtwork:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActorArtwork;",
            ">;"
        }
    .end annotation
.end field

.field private final parsed:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;


# direct methods
.method public static synthetic $r8$lambda$T9241tJ4NBqZm7ntbBrKRY6wzZk(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->parsed$lambda$4$lambda$3$lambda$1(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)V
    .locals 22
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "context"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 100
    nop

    .line 74
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;

    move-object v3, v0

    .local v3, "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    const/4 v4, 0x0

    .line 75
    .local v4, "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    .line 76
    nop

    .line 77
    nop

    .line 78
    const-string v5, "objects/catalog.json"

    .line 79
    const-string v6, "games/dragon_ball_z_legacy_of_goku/objects/catalog.json"

    .line 75
    move-object/from16 v7, p2

    invoke-virtual {v0, v2, v7, v5, v6}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_3

    move-object v5, v0

    .line 81
    .local v5, "stream":Ljava/io/InputStream;
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-direct {v6, v5, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v6, Ljava/io/Reader;

    instance-of v0, v6, Ljava/io/BufferedReader;

    if-eqz v0, :cond_0

    check-cast v6, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v8, 0x2000

    invoke-direct {v0, v6, v8}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v6, v0

    :goto_0
    check-cast v6, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v0, v6

    check-cast v0, Ljava/io/BufferedReader;

    .line 221
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v8, 0x0

    .line 81
    .local v8, "$i$a$-use-LegacyOfGokuObjectCatalog$parsed$1$root$1":I
    move-object v9, v0

    check-cast v9, Ljava/io/Reader;

    invoke-static {v9}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v8    # "$i$a$-use-LegacyOfGokuObjectCatalog$parsed$1$root$1":I
    const/4 v0, 0x0

    :try_start_2
    invoke-static {v6, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 82
    .local v0, "root":Lorg/json/JSONObject;
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    invoke-virtual {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->parse(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object v6

    .line 83
    .local v6, "objectsByMap":Ljava/util/Map;
    nop

    .line 84
    nop

    .line 85
    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->access$parseActorArtwork(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Map;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_2

    const/4 v8, 0x0

    .line 88
    .local v8, "$i$a$-ifEmpty-LegacyOfGokuObjectCatalog$parsed$1$1":I
    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v9

    invoke-static {v9}, Lkotlin/sequences/SequencesKt;->flattenSequenceOfIterable(Lkotlin/sequences/Sequence;)Lkotlin/sequences/Sequence;

    move-result-object v9

    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$$ExternalSyntheticLambda0;

    invoke-direct {v10}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$$ExternalSyntheticLambda0;-><init>()V

    .line 89
    invoke-static {v9, v10}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v9

    .line 90
    nop

    .local v9, "$this$associate$iv":Lkotlin/sequences/Sequence;
    const/4 v10, 0x0

    .line 222
    .local v10, "$i$f$associate":I
    new-instance v11, Ljava/util/LinkedHashMap;

    invoke-direct {v11}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v11, Ljava/util/Map;

    .local v11, "destination$iv$iv":Ljava/util/Map;
    move-object v12, v9

    .local v12, "$this$associateTo$iv$iv":Lkotlin/sequences/Sequence;
    const/4 v13, 0x0

    .line 223
    .local v13, "$i$f$associateTo":I
    invoke-interface {v12}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_1
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_1

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 224
    .local v15, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v16, v15

    check-cast v16, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;

    .local v16, "item":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;
    const/16 v17, 0x0

    .line 91
    .local v17, "$i$a$-associate-LegacyOfGokuObjectCatalog$parsed$1$1$2":I
    move-object/from16 v18, v0

    .end local v0    # "root":Lorg/json/JSONObject;
    .local v18, "root":Lorg/json/JSONObject;
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;->getGraphicsId()Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActorArtwork;

    .line 92
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;->getGraphicsId()Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v20, v3

    .end local v3    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .local v20, "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    invoke-virtual/range {v19 .. v19}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 93
    move/from16 v19, v4

    .end local v4    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .local v19, "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;->getSpritePath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 94
    move-object/from16 v21, v5

    .end local v5    # "stream":Ljava/io/InputStream;
    .local v21, "stream":Ljava/io/InputStream;
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;->getAnchorX()I

    move-result v5

    .line 95
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;->getAnchorY()I

    move-result v7

    .line 91
    invoke-direct {v2, v3, v4, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActorArtwork;-><init>(ILjava/lang/String;II)V

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 96
    nop

    .line 224
    .end local v16    # "item":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;
    .end local v17    # "$i$a$-associate-LegacyOfGokuObjectCatalog$parsed$1$1$2":I
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v11, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, p1

    move-object/from16 v7, p2

    move-object/from16 v0, v18

    move/from16 v4, v19

    move-object/from16 v3, v20

    move-object/from16 v5, v21

    goto :goto_1

    .line 226
    .end local v15    # "element$iv$iv":Ljava/lang/Object;
    .end local v18    # "root":Lorg/json/JSONObject;
    .end local v19    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .end local v20    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .end local v21    # "stream":Ljava/io/InputStream;
    .restart local v0    # "root":Lorg/json/JSONObject;
    .restart local v3    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .restart local v4    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .restart local v5    # "stream":Ljava/io/InputStream;
    :cond_1
    move-object/from16 v18, v0

    move-object/from16 v20, v3

    move/from16 v19, v4

    move-object/from16 v21, v5

    .line 222
    .end local v0    # "root":Lorg/json/JSONObject;
    .end local v3    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .end local v4    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .end local v5    # "stream":Ljava/io/InputStream;
    .end local v11    # "destination$iv$iv":Ljava/util/Map;
    .end local v12    # "$this$associateTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v13    # "$i$f$associateTo":I
    .restart local v18    # "root":Lorg/json/JSONObject;
    .restart local v19    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .restart local v20    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .restart local v21    # "stream":Ljava/io/InputStream;
    nop

    .line 97
    .end local v9    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    .end local v10    # "$i$f$associate":I
    nop

    .line 85
    .end local v8    # "$i$a$-ifEmpty-LegacyOfGokuObjectCatalog$parsed$1$1":I
    move-object v8, v11

    goto :goto_2

    .end local v18    # "root":Lorg/json/JSONObject;
    .end local v19    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .end local v20    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .end local v21    # "stream":Ljava/io/InputStream;
    .restart local v0    # "root":Lorg/json/JSONObject;
    .restart local v3    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .restart local v4    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .restart local v5    # "stream":Ljava/io/InputStream;
    :cond_2
    move-object/from16 v18, v0

    move-object/from16 v20, v3

    move/from16 v19, v4

    move-object/from16 v21, v5

    .line 83
    .end local v0    # "root":Lorg/json/JSONObject;
    .end local v3    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .end local v4    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .end local v5    # "stream":Ljava/io/InputStream;
    .restart local v18    # "root":Lorg/json/JSONObject;
    .restart local v19    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .restart local v20    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .restart local v21    # "stream":Ljava/io/InputStream;
    :goto_2
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;

    invoke-direct {v0, v6, v8}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;-><init>(Ljava/util/Map;Ljava/util/Map;)V

    .line 99
    nop

    .line 74
    .end local v6    # "objectsByMap":Ljava/util/Map;
    .end local v18    # "root":Lorg/json/JSONObject;
    .end local v19    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .end local v20    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .end local v21    # "stream":Ljava/io/InputStream;
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    .line 81
    .restart local v3    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .restart local v4    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .restart local v5    # "stream":Ljava/io/InputStream;
    :catchall_0
    move-exception v0

    move-object/from16 v20, v3

    move/from16 v19, v4

    move-object/from16 v21, v5

    move-object v2, v0

    .end local v3    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .end local v4    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .end local v5    # "stream":Ljava/io/InputStream;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v19    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .restart local v20    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .restart local v21    # "stream":Ljava/io/InputStream;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_4
    invoke-static {v6, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    throw v3

    .line 75
    .end local v19    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .end local v20    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .end local v21    # "stream":Ljava/io/InputStream;
    .restart local v3    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .restart local v4    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    :cond_3
    move-object/from16 v20, v3

    move/from16 v19, v4

    .end local v3    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .end local v4    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .restart local v19    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .restart local v20    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 80
    const-string v2, "Legacy of Goku object catalog is unavailable"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 74
    .end local v19    # "$i$a$-runCatching-LegacyOfGokuObjectCatalog$parsed$1":I
    .end local v20    # "$this$parsed_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    :catchall_2
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 100
    :goto_3
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v3

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;-><init>(Ljava/util/Map;Ljava/util/Map;)V

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object v0, v2

    :cond_4
    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->parsed:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;

    .line 102
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->parsed:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->getActorArtwork()Ljava/util/Map;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->actorArtwork:Ljava/util/Map;

    .line 65
    return-void
.end method

.method private static final parsed$lambda$4$lambda$3$lambda$1(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;)Z
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 89
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;->isActor()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;->getGraphicsId()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;->getSpritePath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public final getActorArtwork()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActorArtwork;",
            ">;"
        }
    .end annotation

    .line 102
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->actorArtwork:Ljava/util/Map;

    return-object v0
.end method

.method public final objects(I)Ljava/util/List;
    .locals 2
    .param p1, "mapId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
            ">;"
        }
    .end annotation

    .line 104
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->parsed:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$ParsedCatalog;->getObjectsByMap()Ljava/util/Map;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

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
