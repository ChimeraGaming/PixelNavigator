.class public final Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;
.super Ljava/lang/Object;
.source "LegacyOfGokuObjectCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLegacyOfGokuObjectCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LegacyOfGokuObjectCatalog.kt\ncom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion\n+ 2 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,220:1\n662#2:221\n743#2,2:222\n746#2:225\n1#3:224\n*S KotlinDebug\n*F\n+ 1 LegacyOfGokuObjectCatalog.kt\ncom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion\n*L\n109#1:221\n109#1:222,2\n109#1:225\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u0008\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0010!\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\t\n\u0000\u0008\u0080\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J \u0010\u0004\u001a\u0014\u0012\u0004\u0012\u00020\u0006\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00080\u00070\u00052\u0006\u0010\t\u001a\u00020\nJ\u001c\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u000c0\u00052\u0006\u0010\t\u001a\u00020\nH\u0002J*\u0010\r\u001a\u00020\u000e*\u0008\u0012\u0004\u0012\u00020\u00080\u000f2\u0006\u0010\u0010\u001a\u00020\u00062\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0002J\u001a\u0010\u0015\u001a\u00020\u00062\u0008\u0010\u0016\u001a\u0004\u0018\u00010\n2\u0006\u0010\u0017\u001a\u00020\nH\u0002J\u0010\u0010\u0018\u001a\u00020\u00122\u0006\u0010\u0019\u001a\u00020\u0012H\u0002J\u001b\u0010\u001a\u001a\u0004\u0018\u00010\u0006*\u00020\n2\u0006\u0010\u001b\u001a\u00020\u0012H\u0002\u00a2\u0006\u0002\u0010\u001cJ\u0014\u0010\u001d\u001a\u00020\u001e*\u00020\n2\u0006\u0010\u001b\u001a\u00020\u0012H\u0002\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;",
        "",
        "<init>",
        "()V",
        "parse",
        "",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
        "root",
        "Lorg/json/JSONObject;",
        "parseActorArtwork",
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActorArtwork;",
        "addArray",
        "",
        "",
        "mapId",
        "defaultCategory",
        "",
        "values",
        "Lorg/json/JSONArray;",
        "parseCondition",
        "condition",
        "item",
        "assetPath",
        "path",
        "optNullableInt",
        "name",
        "(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Integer;",
        "optHexLong",
        "",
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
.method public static synthetic $r8$lambda$jzDes6Z_c-E8HEaE3cN_TCVmMHA(Lorg/json/JSONObject;Ljava/lang/String;)Lkotlin/Pair;
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->parseActorArtwork$lambda$8(Lorg/json/JSONObject;Ljava/lang/String;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>()V
    .locals 0

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$parseActorArtwork(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;Lorg/json/JSONObject;)Ljava/util/Map;
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;
    .param p1, "root"    # Lorg/json/JSONObject;

    .line 106
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->parseActorArtwork(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method private final addArray(Ljava/util/List;ILjava/lang/String;Lorg/json/JSONArray;)V
    .locals 38
    .param p1, "$this$addArray"    # Ljava/util/List;
    .param p2, "mapId"    # I
    .param p3, "defaultCategory"    # Ljava/lang/String;
    .param p4, "values"    # Lorg/json/JSONArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
            ">;I",
            "Ljava/lang/String;",
            "Lorg/json/JSONArray;",
            ")V"
        }
    .end annotation

    .line 154
    invoke-virtual/range {p4 .. p4}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_6

    move v3, v2

    .local v3, "itemIndex":I
    const/4 v4, 0x0

    .line 155
    .local v4, "$i$a$-repeat-LegacyOfGokuObjectCatalog$Companion$addArray$1":I
    move-object/from16 v5, p4

    invoke-virtual {v5, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 156
    .local v6, "item":Lorg/json/JSONObject;
    const-string v7, "category"

    move-object/from16 v8, p3

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v9, "optString(...)"

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string v10, "toLowerCase(...)"

    invoke-static {v7, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 157
    .local v7, "category":Ljava/lang/String;
    const-string v11, "kind"

    invoke-virtual {v6, v11, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v32, v11

    .line 158
    .local v32, "kind":Ljava/lang/String;
    const-string v10, "condition"

    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 159
    .local v10, "conditionValue":Lorg/json/JSONObject;
    const-string v11, "sprite"

    const-string v12, ""

    invoke-virtual {v6, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    move-object v12, v11

    .line 224
    .local v12, "p0":Ljava/lang/String;
    const/4 v13, 0x0

    .local v13, "$i$a$-takeIf-LegacyOfGokuObjectCatalog$Companion$addArray$1$sprite$1":I
    const/4 v14, 0x0

    .line 159
    .local v14, "$i$f$addArray$lambda$11$stub_for_inlining$9":I
    move-object v15, v12

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v15}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v15

    .end local v12    # "p0":Ljava/lang/String;
    .end local v13    # "$i$a$-takeIf-LegacyOfGokuObjectCatalog$Companion$addArray$1$sprite$1":I
    .end local v14    # "$i$f$addArray$lambda$11$stub_for_inlining$9":I
    const/4 v12, 0x0

    if-nez v15, :cond_0

    goto :goto_1

    :cond_0
    move-object v11, v12

    :goto_1
    if-eqz v11, :cond_1

    sget-object v12, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    .line 224
    .local v11, "p0":Ljava/lang/String;
    const/4 v13, 0x0

    .local v13, "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$addArray$1$sprite$2":I
    const/4 v14, 0x0

    .line 159
    .local v14, "$i$f$addArray$lambda$11$stub_for_inlining$10":I
    invoke-direct {v12, v11}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->assetPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v25, v11

    .end local v11    # "p0":Ljava/lang/String;
    .end local v13    # "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$addArray$1$sprite$2":I
    .end local v14    # "$i$f$addArray$lambda$11$stub_for_inlining$10":I
    goto :goto_2

    :cond_1
    move-object/from16 v25, v12

    .line 160
    .local v25, "sprite":Ljava/lang/String;
    :goto_2
    nop

    .line 161
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;

    .line 162
    nop

    .line 163
    nop

    .line 164
    const-string v11, "index"

    invoke-virtual {v6, v11, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    .line 165
    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v12, "sourceAddress"

    invoke-direct {v11, v6, v12}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->optHexLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v16

    .line 166
    const-string v11, "x"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v18

    .line 167
    const-string v11, "y"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v19

    .line 168
    const-string v11, "width"

    invoke-virtual {v6, v11, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    invoke-static {v11, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v20

    .line 169
    const-string v11, "height"

    invoke-virtual {v6, v11, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    invoke-static {v11, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v21

    .line 170
    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    const-string v12, "graphicsId"

    invoke-direct {v11, v6, v12}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->optNullableInt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v22

    .line 171
    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    const-string v12, "type"

    invoke-direct {v11, v6, v12}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->optNullableInt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v23

    .line 172
    nop

    .line 173
    const/16 v36, 0x4

    const/16 v37, 0x0

    const/16 v33, 0x5f

    const/16 v34, 0x20

    const/16 v35, 0x0

    invoke-static/range {v32 .. v37}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "label"

    invoke-virtual {v6, v12, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 174
    nop

    .line 177
    const-string v9, "anchorX"

    invoke-virtual {v6, v9, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v26

    .line 178
    const-string v9, "actor"

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    const/16 v9, 0x18

    goto :goto_3

    :cond_2
    move v9, v1

    :goto_3
    const-string v11, "anchorY"

    invoke-virtual {v6, v11, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v27

    .line 179
    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    invoke-direct {v9, v10, v6}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->parseCondition(Lorg/json/JSONObject;Lorg/json/JSONObject;)I

    move-result v28

    .line 180
    if-eqz v10, :cond_4

    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    const-string v11, "mappedBitIndex"

    invoke-direct {v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->optNullableInt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    if-nez v9, :cond_3

    goto :goto_4

    :cond_3
    move-object/from16 v29, v9

    goto :goto_5

    .line 181
    :cond_4
    :goto_4
    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    const-string v11, "conditionBit"

    invoke-direct {v9, v6, v11}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->optNullableInt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v29, v9

    .line 182
    :goto_5
    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    const-string v11, "removalBitIndex"

    invoke-direct {v9, v6, v11}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->optNullableInt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    if-nez v9, :cond_5

    .line 183
    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    const-string v11, "removalBit"

    invoke-direct {v9, v6, v11}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->optNullableInt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v30, v9

    goto :goto_6

    .line 182
    :cond_5
    move-object/from16 v30, v9

    .line 184
    :goto_6
    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    const-string v11, "levelRequirement"

    invoke-direct {v9, v6, v11}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->optNullableInt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v31

    .line 161
    move-object v11, v15

    move/from16 v12, p2

    move-object v9, v13

    move-object v13, v7

    move-object v1, v15

    move-wide/from16 v15, v16

    move/from16 v17, v18

    move/from16 v18, v19

    move/from16 v19, v20

    move/from16 v20, v21

    move-object/from16 v21, v22

    move-object/from16 v22, v23

    move-object/from16 v23, v32

    move-object/from16 v24, v9

    invoke-direct/range {v11 .. v31}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;-><init>(ILjava/lang/String;IJIIIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    .line 160
    move-object/from16 v9, p1

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 187
    nop

    .line 154
    .end local v3    # "itemIndex":I
    .end local v4    # "$i$a$-repeat-LegacyOfGokuObjectCatalog$Companion$addArray$1":I
    .end local v6    # "item":Lorg/json/JSONObject;
    .end local v7    # "category":Ljava/lang/String;
    .end local v10    # "conditionValue":Lorg/json/JSONObject;
    .end local v25    # "sprite":Ljava/lang/String;
    .end local v32    # "kind":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    const/4 v1, 0x0

    goto/16 :goto_0

    .line 188
    :cond_6
    move-object/from16 v9, p1

    move-object/from16 v8, p3

    move-object/from16 v5, p4

    return-void
.end method

.method private final assetPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "path"    # Ljava/lang/String;

    .line 205
    const/4 v0, 0x2

    const/4 v1, 0x0

    const-string v2, "games/"

    const/4 v3, 0x0

    invoke-static {p1, v2, v3, v0, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p1

    goto :goto_0

    .line 206
    :cond_0
    const-string v0, "/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/dragon_ball_z_legacy_of_goku/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private final optHexLong(Lorg/json/JSONObject;Ljava/lang/String;)J
    .locals 5
    .param p1, "$this$optHexLong"    # Lorg/json/JSONObject;
    .param p2, "name"    # Ljava/lang/String;

    .line 212
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 213
    :cond_0
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 214
    .local v0, "value":Ljava/lang/Object;
    instance-of v3, v0, Ljava/lang/Number;

    if-eqz v3, :cond_1

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    goto :goto_0

    .line 215
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "0x"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;I)Ljava/lang/Long;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 213
    .end local v0    # "value":Ljava/lang/Object;
    :cond_2
    :goto_0
    return-wide v1

    .line 212
    :cond_3
    :goto_1
    return-wide v1
.end method

.method private final optNullableInt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 1
    .param p1, "$this$optNullableInt"    # Lorg/json/JSONObject;
    .param p2, "name"    # Ljava/lang/String;

    .line 209
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private final parseActorArtwork(Lorg/json/JSONObject;)Ljava/util/Map;
    .locals 3
    .param p1, "root"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActorArtwork;",
            ">;"
        }
    .end annotation

    .line 129
    const-string v0, "actorGraphics"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 130
    .local v0, "graphics":Lorg/json/JSONObject;
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    const-string v2, "keys(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion$$ExternalSyntheticLambda0;-><init>(Lorg/json/JSONObject;)V

    invoke-static {v1, v2}, Lkotlin/sequences/SequencesKt;->mapNotNull(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 146
    invoke-static {v1}, Lkotlin/collections/MapsKt;->toMap(Lkotlin/sequences/Sequence;)Ljava/util/Map;

    move-result-object v1

    .line 130
    return-object v1
.end method

.method private static final parseActorArtwork$lambda$8(Lorg/json/JSONObject;Ljava/lang/String;)Lkotlin/Pair;
    .locals 8
    .param p0, "$graphics"    # Lorg/json/JSONObject;
    .param p1, "key"    # Ljava/lang/String;

    .line 131
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 132
    .local v0, "item":Lorg/json/JSONObject;
    :cond_0
    nop

    .line 133
    nop

    .line 134
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p1}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 132
    const-string v3, "graphicsId"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    .line 136
    .local v2, "graphicsId":I
    const-string v3, "sprite"

    const-string v4, ""

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 137
    move-object v4, v3

    .line 224
    .local v4, "p0":Ljava/lang/String;
    const/4 v5, 0x0

    .local v5, "$i$a$-takeIf-LegacyOfGokuObjectCatalog$Companion$parseActorArtwork$1$path$1":I
    const/4 v6, 0x0

    .line 137
    .local v6, "$i$f$parseActorArtwork$lambda$8$stub_for_inlining":I
    move-object v7, v4

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    .end local v4    # "p0":Ljava/lang/String;
    .end local v5    # "$i$a$-takeIf-LegacyOfGokuObjectCatalog$Companion$parseActorArtwork$1$path$1":I
    .end local v6    # "$i$f$parseActorArtwork$lambda$8$stub_for_inlining":I
    if-nez v7, :cond_1

    goto :goto_0

    :cond_1
    move-object v3, v1

    .line 138
    :goto_0
    if-eqz v3, :cond_2

    .line 136
    nop

    .line 138
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    .line 224
    .local v3, "p0":Ljava/lang/String;
    const/4 v5, 0x0

    .local v5, "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parseActorArtwork$1$path$2":I
    const/4 v6, 0x0

    .line 138
    .local v6, "$i$f$parseActorArtwork$lambda$8$stub_for_inlining$7":I
    invoke-direct {v4, v3}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->assetPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 136
    .end local v3    # "p0":Ljava/lang/String;
    .end local v5    # "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parseActorArtwork$1$path$2":I
    .end local v6    # "$i$f$parseActorArtwork$lambda$8$stub_for_inlining$7":I
    if-eqz v3, :cond_2

    move-object v1, v3

    .line 140
    .local v1, "path":Ljava/lang/String;
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActorArtwork;

    .line 141
    nop

    .line 142
    nop

    .line 143
    const-string v5, "offsetX"

    const/4 v6, 0x0

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    neg-int v5, v5

    const-string v7, "anchorX"

    invoke-virtual {v0, v7, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 144
    const-string v7, "offsetY"

    invoke-virtual {v0, v7, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    neg-int v6, v6

    const-string v7, "anchorY"

    invoke-virtual {v0, v7, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 140
    invoke-direct {v4, v2, v1, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuActorArtwork;-><init>(ILjava/lang/String;II)V

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .line 145
    return-object v3

    .line 139
    .end local v1    # "path":Ljava/lang/String;
    :cond_2
    return-object v1

    .line 134
    .end local v2    # "graphicsId":I
    :cond_3
    return-object v1
.end method

.method private final parseCondition(Lorg/json/JSONObject;Lorg/json/JSONObject;)I
    .locals 6
    .param p1, "condition"    # Lorg/json/JSONObject;
    .param p2, "item"    # Lorg/json/JSONObject;

    .line 191
    if-eqz p1, :cond_0

    const-string v0, "type"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    const-string v0, "condition"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 192
    .local v0, "raw":Ljava/lang/Object;
    :cond_1
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_2

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    return v1

    .line 193
    :cond_2
    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "toLowerCase(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    move-object v2, v1

    :goto_0
    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string v5, "flag_set"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_1

    :sswitch_1
    const-string v5, "story_flag_clear"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_1

    :sswitch_2
    const-string v5, "flag_clear"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_1

    :sswitch_3
    const-string v5, "story_flag_set"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_1

    :sswitch_4
    const-string v5, "clear"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_1

    :sswitch_5
    const-string v5, "set"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_1

    :sswitch_6
    const-string v5, "2"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_1

    .line 195
    :cond_4
    goto :goto_2

    .line 193
    :sswitch_7
    const-string v5, "1"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_1

    .line 194
    :cond_5
    move v3, v4

    goto :goto_2

    .line 196
    :cond_6
    :goto_1
    if-eqz p1, :cond_7

    const-string v1, "expectedSet"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 197
    :cond_7
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    move v3, v4

    goto :goto_2

    .line 198
    :cond_8
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-string v1, "mappedBitIndex"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_2

    :cond_9
    move v3, v2

    goto :goto_2

    .line 199
    :cond_a
    move v3, v2

    .line 193
    :goto_2
    return v3

    nop

    :sswitch_data_0
    .sparse-switch
        0x31 -> :sswitch_7
        0x32 -> :sswitch_6
        0x1bc62 -> :sswitch_5
        0x5a5b64d -> :sswitch_4
        0xa31d119 -> :sswitch_3
        0x2ed7d7ba -> :sswitch_2
        0x44237944 -> :sswitch_1
        0x6037550f -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public final parse(Lorg/json/JSONObject;)Ljava/util/Map;
    .locals 19
    .param p1, "root"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;",
            ">;>;"
        }
    .end annotation

    move-object/from16 v0, p1

    const-string v1, "root"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 108
    const-string v1, "maps"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 109
    .local v1, "maps":Lorg/json/JSONObject;
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    const-string v3, "keys(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v2

    .local v2, "$this$associate$iv":Lkotlin/sequences/Sequence;
    const/4 v3, 0x0

    .line 221
    .local v3, "$i$f$associate":I
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v4, Ljava/util/Map;

    .local v4, "destination$iv$iv":Ljava/util/Map;
    move-object v5, v2

    .local v5, "$this$associateTo$iv$iv":Lkotlin/sequences/Sequence;
    const/4 v6, 0x0

    .line 222
    .local v6, "$i$f$associateTo":I
    invoke-interface {v5}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 223
    .local v8, "element$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Ljava/lang/String;

    .local v9, "mapKey":Ljava/lang/String;
    const/4 v10, 0x0

    .line 110
    .local v10, "$i$a$-associate-LegacyOfGokuObjectCatalog$Companion$parse$1":I
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    .line 111
    .local v11, "mapId":I
    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    .line 112
    .local v12, "value":Ljava/lang/Object;
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v13

    move-object v14, v13

    .local v14, "$this$parse_u24lambda_u246_u24lambda_u245":Ljava/util/List;
    const/4 v15, 0x0

    .line 113
    .local v15, "$i$a$-buildList-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1":I
    nop

    .line 114
    instance-of v0, v12, Lorg/json/JSONArray;

    move-object/from16 v16, v1

    .end local v1    # "maps":Lorg/json/JSONObject;
    .local v16, "maps":Lorg/json/JSONObject;
    const-string v1, "object"

    if-eqz v0, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    move-object/from16 v17, v2

    .end local v2    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    .local v17, "$this$associate$iv":Lkotlin/sequences/Sequence;
    move-object v2, v12

    check-cast v2, Lorg/json/JSONArray;

    invoke-direct {v0, v14, v11, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->addArray(Ljava/util/List;ILjava/lang/String;Lorg/json/JSONArray;)V

    goto :goto_1

    .line 115
    .end local v17    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    .restart local v2    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    :cond_0
    move-object/from16 v17, v2

    .end local v2    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    .restart local v17    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    instance-of v0, v12, Lorg/json/JSONObject;

    if-eqz v0, :cond_5

    .line 116
    move-object v0, v12

    check-cast v0, Lorg/json/JSONObject;

    const-string v2, "objects"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 224
    .local v0, "it":Lorg/json/JSONArray;
    const/4 v2, 0x0

    .line 116
    .local v2, "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$1":I
    move/from16 v18, v2

    .end local v2    # "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$1":I
    .local v18, "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$1":I
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    invoke-direct {v2, v14, v11, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->addArray(Ljava/util/List;ILjava/lang/String;Lorg/json/JSONArray;)V

    .line 117
    .end local v0    # "it":Lorg/json/JSONArray;
    .end local v18    # "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$1":I
    :cond_1
    move-object v0, v12

    check-cast v0, Lorg/json/JSONObject;

    const-string v1, "actors"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 224
    .restart local v0    # "it":Lorg/json/JSONArray;
    const/4 v1, 0x0

    .line 117
    .local v1, "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$2":I
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    move/from16 v18, v1

    .end local v1    # "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$2":I
    .local v18, "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$2":I
    const-string v1, "actor"

    invoke-direct {v2, v14, v11, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->addArray(Ljava/util/List;ILjava/lang/String;Lorg/json/JSONArray;)V

    .line 118
    .end local v0    # "it":Lorg/json/JSONArray;
    .end local v18    # "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$2":I
    :cond_2
    move-object v0, v12

    check-cast v0, Lorg/json/JSONObject;

    const-string v1, "props"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 224
    .restart local v0    # "it":Lorg/json/JSONArray;
    const/4 v1, 0x0

    .line 118
    .local v1, "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$3":I
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    move/from16 v18, v1

    .end local v1    # "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$3":I
    .local v18, "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$3":I
    const-string v1, "prop"

    invoke-direct {v2, v14, v11, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->addArray(Ljava/util/List;ILjava/lang/String;Lorg/json/JSONArray;)V

    .line 119
    .end local v0    # "it":Lorg/json/JSONArray;
    .end local v18    # "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$3":I
    :cond_3
    move-object v0, v12

    check-cast v0, Lorg/json/JSONObject;

    const-string v1, "effects"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 224
    .restart local v0    # "it":Lorg/json/JSONArray;
    const/4 v1, 0x0

    .line 119
    .local v1, "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$4":I
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    move/from16 v18, v1

    .end local v1    # "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$4":I
    .local v18, "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$4":I
    const-string v1, "effect"

    invoke-direct {v2, v14, v11, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->addArray(Ljava/util/List;ILjava/lang/String;Lorg/json/JSONArray;)V

    .line 120
    .end local v0    # "it":Lorg/json/JSONArray;
    .end local v18    # "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$4":I
    :cond_4
    move-object v0, v12

    check-cast v0, Lorg/json/JSONObject;

    const-string v1, "storyGates"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 224
    .restart local v0    # "it":Lorg/json/JSONArray;
    const/4 v1, 0x0

    .line 120
    .local v1, "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$5":I
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;

    move/from16 v18, v1

    .end local v1    # "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$5":I
    .local v18, "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$5":I
    const-string v1, "story_gate"

    invoke-direct {v2, v14, v11, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuObjectCatalog$Companion;->addArray(Ljava/util/List;ILjava/lang/String;Lorg/json/JSONArray;)V

    .line 123
    .end local v0    # "it":Lorg/json/JSONArray;
    .end local v18    # "$i$a$-let-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1$5":I
    :cond_5
    :goto_1
    nop

    .line 112
    .end local v14    # "$this$parse_u24lambda_u246_u24lambda_u245":Ljava/util/List;
    .end local v15    # "$i$a$-buildList-LegacyOfGokuObjectCatalog$Companion$parse$1$definitions$1":I
    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 124
    .local v0, "definitions":Ljava/util/List;
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 223
    .end local v0    # "definitions":Ljava/util/List;
    .end local v9    # "mapKey":Ljava/lang/String;
    .end local v10    # "$i$a$-associate-LegacyOfGokuObjectCatalog$Companion$parse$1":I
    .end local v11    # "mapId":I
    .end local v12    # "value":Ljava/lang/Object;
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v4, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, p1

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    goto/16 :goto_0

    .line 225
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "maps":Lorg/json/JSONObject;
    .end local v17    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    .local v1, "maps":Lorg/json/JSONObject;
    .local v2, "$this$associate$iv":Lkotlin/sequences/Sequence;
    :cond_6
    nop

    .line 221
    .end local v4    # "destination$iv$iv":Ljava/util/Map;
    .end local v5    # "$this$associateTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v6    # "$i$f$associateTo":I
    nop

    .line 109
    .end local v2    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    .end local v3    # "$i$f$associate":I
    return-object v4
.end method
