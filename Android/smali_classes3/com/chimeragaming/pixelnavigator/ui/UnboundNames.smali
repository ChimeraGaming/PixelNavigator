.class public final Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;
.super Ljava/lang/Object;
.source "UnboundNames.java"


# static fields
.field private static final ROMS:Ljava/lang/String; = "pixelnavigator_roms"

.field private static abilities:Lorg/json/JSONObject;

.field private static dex:Lorg/json/JSONObject;

.field private static volatile french:Z

.field private static frenchEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation
.end field

.field private static loaded:Z

.field private static selection:Ljava/lang/String;

.field private static sourceEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation
.end field

.field private static species:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->species:Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->dex:Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->abilities:Lorg/json/JSONObject;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dexText(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 39

    .line 166
    move-object/from16 v0, p2

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->unbound(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    sget-boolean v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->french:Z

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 167
    :cond_0
    const-string v37, "SHINY VARIANT"

    const-string v38, "NORMAL VARIANT"

    const-string v2, "National Dex"

    const-string v3, "Search by name or number"

    const-string v4, "GRASS"

    const-string v5, "FIRE"

    const-string v6, "WATER"

    const-string v7, "ELECTRIC"

    const-string v8, "ICE"

    const-string v9, "FIGHTING"

    const-string v10, "GROUND"

    const-string v11, "FLYING"

    const-string v12, "PSYCHIC"

    const-string v13, "BUG"

    const-string v14, "ROCK"

    const-string v15, "GHOST"

    const-string v16, "DARK"

    const-string v17, "STEEL"

    const-string v18, "FAIRY"

    const-string v19, "Height"

    const-string v20, "Weight"

    const-string v21, "Category"

    const-string v22, "Abilities"

    const-string v23, "Base Stats"

    const-string v24, "Evolution"

    const-string v25, "Evolutions"

    const-string v26, "Description"

    const-string v27, "BASE STATS"

    const-string v28, "EVOLUTION"

    const-string v29, "WHERE TO FIND"

    const-string v30, "HP"

    const-string v31, "Attack"

    const-string v32, "Defense"

    const-string v33, "Sp. Attack"

    const-string v34, "Sp. Defense"

    const-string v35, "Speed"

    const-string v36, "< NATIONAL DEX"

    filled-new-array/range {v2 .. v38}, [Ljava/lang/String;

    move-result-object v1

    .line 168
    const-string v37, "FORME CHROMATIQUE"

    const-string v38, "FORME NORMALE"

    const-string v2, "Pok\u00e9dex National"

    const-string v3, "Rechercher par nom ou num\u00e9ro"

    const-string v4, "PLANTE"

    const-string v5, "FEU"

    const-string v6, "EAU"

    const-string v7, "\u00c9LECTRIK"

    const-string v8, "GLACE"

    const-string v9, "COMBAT"

    const-string v10, "SOL"

    const-string v11, "VOL"

    const-string v12, "PSY"

    const-string v13, "INSECTE"

    const-string v14, "ROCHE"

    const-string v15, "SPECTRE"

    const-string v16, "T\u00c9N\u00c8BRES"

    const-string v17, "ACIER"

    const-string v18, "F\u00c9E"

    const-string v19, "Taille"

    const-string v20, "Poids"

    const-string v21, "Cat\u00e9gorie"

    const-string v22, "Talents"

    const-string v23, "Statistiques de base"

    const-string v24, "\u00c9volution"

    const-string v25, "\u00c9volutions"

    const-string v26, "Description"

    const-string v27, "STATISTIQUES DE BASE"

    const-string v28, "\u00c9VOLUTION"

    const-string v29, "O\u00d9 LE TROUVER"

    const-string v30, "PV"

    const-string v31, "Attaque"

    const-string v32, "D\u00e9fense"

    const-string v33, "Attaque Sp."

    const-string v34, "D\u00e9fense Sp."

    const-string v35, "Vitesse"

    const-string v36, "< POK\u00c9DEX NATIONAL"

    filled-new-array/range {v2 .. v38}, [Ljava/lang/String;

    move-result-object v2

    .line 169
    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x25

    if-ge v3, v4, :cond_2

    aget-object v4, v1, v3

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    aget-object v0, v2, v3

    return-object v0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 170
    :cond_2
    return-object v0

    .line 166
    :cond_3
    :goto_1
    return-object v0
.end method

.method public static declared-synchronized entries(Landroid/content/Context;Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "*>;)",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    move-object/from16 v1, p2

    const-class v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;

    monitor-enter v2

    .line 98
    :try_start_0
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->unbound(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    sget-boolean v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->french:Z

    if-nez v0, :cond_0

    goto/16 :goto_8

    .line 99
    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->sourceEntries:Ljava/util/List;

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->frenchEntries:Ljava/util/List;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->frenchEntries:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    return-object v0

    .line 101
    :cond_1
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 102
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_e

    .line 103
    const/4 v3, 0x0

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    .line 104
    const/16 v5, 0xe

    new-array v6, v5, [Ljava/lang/reflect/Method;

    .line 105
    move v7, v3

    :goto_0
    if-ge v7, v5, :cond_2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "component"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    add-int/lit8 v9, v7, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-array v10, v3, [Ljava/lang/Class;

    invoke-virtual {v4, v8, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    aput-object v8, v6, v7

    move v7, v9

    goto :goto_0

    .line 106
    :cond_2
    nop

    .line 107
    invoke-virtual {v4}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    array-length v7, v4

    const/4 v8, 0x0

    move v9, v3

    :goto_1
    if-ge v9, v7, :cond_4

    aget-object v10, v4, v9

    invoke-virtual {v10}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v11

    const-string v12, "copy"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-virtual {v10}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v11

    array-length v11, v11

    if-ne v11, v5, :cond_3

    move-object v8, v10

    :cond_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 108
    :cond_4
    if-eqz v8, :cond_d

    .line 109
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 110
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 111
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const/4 v11, 0x2

    if-eqz v10, :cond_5

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 112
    aget-object v11, v6, v11

    new-array v12, v3, [Ljava/lang/Object;

    invoke-virtual {v11, v10, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 113
    invoke-interface {v4, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v13, v6, v3

    new-array v14, v3, [Ljava/lang/Object;

    invoke-virtual {v13, v10, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "|"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v7, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    goto :goto_2

    .line 116
    :cond_5
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_c

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 117
    new-array v12, v5, [Ljava/lang/Object;

    .line 118
    move v13, v3

    :goto_4
    if-ge v13, v5, :cond_6

    aget-object v14, v6, v13

    new-array v15, v3, [Ljava/lang/Object;

    invoke-virtual {v14, v10, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    aput-object v14, v12, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    .line 119
    :cond_6
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->species:Lorg/json/JSONObject;

    const/4 v14, 0x1

    aget-object v15, v12, v14

    invoke-static {v15}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    aget-object v16, v12, v11

    move-object/from16 v5, v16

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v13, v15, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v12, v11

    .line 120
    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->dex:Lorg/json/JSONObject;

    aget-object v13, v12, v3

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v5, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 121
    if-eqz v5, :cond_7

    .line 122
    const-string v13, "category"

    const/4 v15, 0x5

    aget-object v16, v12, v15

    move-object/from16 v11, v16

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v5, v13, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v12, v15

    .line 123
    const-string v11, "description"

    const/16 v13, 0x8

    aget-object v15, v12, v13

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v5, v11, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v12, v13

    .line 125
    :cond_7
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 126
    const/16 v11, 0x9

    aget-object v13, v12, v11

    check-cast v13, Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_5
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 127
    check-cast v15, Ljava/lang/String;

    .line 128
    sget-object v14, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->abilities:Lorg/json/JSONObject;

    invoke-virtual {v14, v15, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 129
    const/4 v14, 0x1

    goto :goto_5

    .line 130
    :cond_8
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    aput-object v5, v12, v11

    .line 131
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 132
    const/16 v11, 0xb

    aget-object v13, v12, v11

    check-cast v13, Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_6
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_b

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 133
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v15

    .line 134
    const-string v11, "getName"

    move-object/from16 v17, v9

    new-array v9, v3, [Ljava/lang/Class;

    invoke-virtual {v15, v11, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    new-array v11, v3, [Ljava/lang/Object;

    invoke-virtual {v9, v14, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 135
    const-string v11, "getNumber"

    move-object/from16 v18, v13

    new-array v13, v3, [Ljava/lang/Class;

    invoke-virtual {v15, v11, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v11

    new-array v13, v3, [Ljava/lang/Object;

    invoke-virtual {v11, v14, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .line 136
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, "|"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v7, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .line 137
    if-nez v11, :cond_9

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v4, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .line 138
    :cond_9
    if-nez v11, :cond_a

    .line 139
    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 140
    move-object/from16 v9, v17

    move-object/from16 v13, v18

    const/16 v11, 0xb

    goto :goto_6

    .line 142
    :cond_a
    aget-object v13, v6, v3

    move-object/from16 v19, v4

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v13, v11, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .line 143
    sget-object v13, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->species:Lorg/json/JSONObject;

    const/16 v16, 0x1

    aget-object v3, v6, v16

    move-object/from16 v20, v7

    const/4 v7, 0x0

    new-array v1, v7, [Ljava/lang/Object;

    invoke-virtual {v3, v11, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 144
    const-string v3, "getMethod"

    const/4 v7, 0x0

    new-array v9, v7, [Ljava/lang/Class;

    invoke-virtual {v15, v3, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v9, v7, [Ljava/lang/Object;

    invoke-virtual {v3, v14, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 145
    const-string v9, "getParameter"

    new-array v13, v7, [Ljava/lang/Class;

    invoke-virtual {v15, v9, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    new-array v13, v7, [Ljava/lang/Object;

    invoke-virtual {v9, v14, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 146
    const-string v9, "copy"

    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    move-object/from16 v21, v0

    const-class v0, Ljava/lang/String;

    move-object/from16 v22, v8

    const-class v8, Ljava/lang/String;

    move-object/from16 v23, v10

    const-class v10, Ljava/lang/String;

    filled-new-array {v13, v0, v8, v10}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v15, v9, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 147
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4, v1, v3, v7}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v14, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 148
    const-string v1, "targetSpeciesId"

    invoke-virtual {v15, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v3, 0x1

    aget-object v4, v6, v3

    const/4 v7, 0x0

    new-array v8, v7, [Ljava/lang/Object;

    invoke-virtual {v4, v11, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-virtual {v1, v0, v4}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 149
    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    move-object/from16 v1, p2

    move v3, v7

    move-object/from16 v9, v17

    move-object/from16 v13, v18

    move-object/from16 v4, v19

    move-object/from16 v7, v20

    move-object/from16 v0, v21

    move-object/from16 v8, v22

    move-object/from16 v10, v23

    const/16 v11, 0xb

    goto/16 :goto_6

    .line 151
    :cond_b
    move-object/from16 v21, v0

    move-object/from16 v19, v4

    move-object/from16 v20, v7

    move-object/from16 v22, v8

    move-object/from16 v17, v9

    move-object/from16 v23, v10

    move v7, v3

    invoke-static {v5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    const/16 v1, 0xb

    aput-object v0, v12, v1

    .line 152
    move-object/from16 v8, v22

    move-object/from16 v0, v23

    invoke-virtual {v8, v0, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 153
    move-object/from16 v1, v21

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    move-object v0, v1

    move v3, v7

    move-object/from16 v9, v17

    move-object/from16 v4, v19

    move-object/from16 v7, v20

    const/16 v5, 0xe

    const/4 v11, 0x2

    move-object/from16 v1, p2

    goto/16 :goto_3

    .line 116
    :cond_c
    move-object v1, v0

    goto :goto_7

    .line 108
    :cond_d
    new-instance v0, Ljava/lang/NoSuchMethodException;

    const-string v1, "National Dex entry copy"

    invoke-direct {v0, v1}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 102
    :cond_e
    move-object v1, v0

    .line 156
    :goto_7
    sput-object p2, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->sourceEntries:Ljava/util/List;

    .line 157
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->frenchEntries:Ljava/util/List;

    .line 158
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->frenchEntries:Ljava/util/List;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v2

    return-object v0

    .line 159
    :catch_0
    move-exception v0

    .line 160
    :try_start_2
    const-string v1, "UnboundNames"

    const-string v3, "Unable to apply French Dex text"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 161
    monitor-exit v2

    return-object p2

    .line 98
    :cond_f
    :goto_8
    monitor-exit v2

    return-object p2

    .line 97
    :catchall_0
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method public static declared-synchronized initialize(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 7

    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;

    monitor-enter v0

    .line 33
    if-eqz p1, :cond_0

    :try_start_0
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->unbound(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez p1, :cond_0

    monitor-exit v0

    return-void

    .line 34
    :cond_0
    :try_start_1
    sget-boolean p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->loaded:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_3

    .line 35
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v3, "games/pokemon_unbound/localization/fr.json"

    invoke-virtual {p1, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 36
    :try_start_3
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 37
    const/16 v4, 0x2000

    new-array v4, v4, [B

    .line 39
    :goto_0
    invoke-virtual {p1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_1

    invoke-virtual {v3, v4, v2, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 40
    :cond_1
    new-instance v4, Lorg/json/JSONObject;

    const-string v5, "UTF-8"

    invoke-virtual {v3, v5}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 41
    const-string v3, "species"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    sput-object v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->species:Lorg/json/JSONObject;

    .line 42
    const-string v3, "dex"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    sput-object v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->dex:Lorg/json/JSONObject;

    .line 43
    const-string v3, "abilities"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    sput-object v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->abilities:Lorg/json/JSONObject;

    .line 44
    sput-boolean v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->loaded:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 45
    if-eqz p1, :cond_3

    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    .line 35
    :catchall_0
    move-exception v3

    if-eqz p1, :cond_2

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {v3, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v3
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 45
    :catch_0
    move-exception p1

    :try_start_7
    const-string v3, "UnboundNames"

    const-string v4, "Unable to load French game text"

    invoke-static {v3, v4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 47
    :cond_3
    :goto_2
    const-string p1, "pixelnavigator_roms"

    invoke-virtual {p0, p1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 48
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "pokemon_unbound.source_name"

    const-string v5, ""

    invoke-interface {p1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "|"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "pokemon_unbound.sha256"

    const-string v5, ""

    .line 49
    invoke-interface {p1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 50
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->selection:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 51
    sput-object v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->selection:Ljava/lang/String;

    .line 52
    const-string v3, "pokemon_unbound.source_name"

    const-string v4, ""

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 53
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "french"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 54
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "pixelnavigator_rom_versions"

    invoke-virtual {p0, p1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string p1, "pokemon_unbound.running_french"

    .line 55
    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_3

    :cond_4
    move v1, v2

    goto :goto_4

    :cond_5
    :goto_3
    nop

    :goto_4
    sput-boolean v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->french:Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 57
    :cond_6
    monitor-exit v0

    return-void

    .line 32
    :catchall_2
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static language(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 76
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->unbound(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    sget-boolean p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->french:Z

    if-eqz p0, :cond_0

    const-string p0, "fr"

    goto :goto_0

    :cond_0
    const-string p0, "en"

    goto :goto_0

    :cond_1
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method private static normalized(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 92
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-char v3, p0, v2

    .line 93
    invoke-static {v3}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 92
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 94
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static partyName(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 84
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getNickname"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 85
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_0

    return-object p0

    .line 86
    :cond_0
    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "UnboundNames"

    const-string v1, "Unable to read party name"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 87
    :goto_0
    return-object p1
.end method

.method public static refresh(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 5

    .line 61
    const-string v0, "pokemon_unbound.running_french"

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "read"

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 62
    const-wide/32 v2, 0x966a997

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/16 v3, 0xb

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 63
    if-eqz p1, :cond_3

    array-length v1, p1

    if-eq v1, v3, :cond_0

    goto :goto_0

    .line 64
    :cond_0
    const/16 v1, 0x12

    new-array v1, v1, [B

    .line 65
    const/16 v2, 0x8

    const/16 v3, 0xa

    const/4 v4, 0x0

    invoke-static {p1, v4, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 66
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->nickname([B)Ljava/lang/String;

    move-result-object p1

    .line 67
    const-string v1, "Bulbasaur"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "Bulbizarre"

    if-nez v1, :cond_1

    :try_start_1
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 68
    :cond_1
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 69
    sput-boolean p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->french:Z

    .line 70
    const-string v1, "pixelnavigator_rom_versions"

    invoke-virtual {p0, v1, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 71
    invoke-interface {p0, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eq v1, p1, :cond_2

    .line 72
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 73
    :cond_2
    goto :goto_1

    .line 63
    :cond_3
    :goto_0
    return-void

    .line 73
    :catch_0
    move-exception p0

    const-string p1, "UnboundNames"

    const-string v0, "Unable to identify running ROM text"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 74
    :goto_1
    return-void
.end method

.method public static speciesName(ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 79
    sget-boolean v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->french:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->species:Lorg/json/JSONObject;

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private static unbound(Ljava/lang/Object;)Z
    .locals 5

    .line 28
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "pokemon_unbound"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getId"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 29
    :catch_0
    move-exception p0

    return v0
.end method
