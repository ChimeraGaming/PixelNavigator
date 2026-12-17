.class public final Lcom/chimeragaming/pixelnavigator/ui/WaterBlueTrackerConfig;
.super Ljava/lang/Object;
.source "WaterBlueTrackerConfig.java"


# static fields
.field private static cachedEclat:Ljava/lang/Object;

.field private static cachedSunset:Ljava/lang/Object;

.field private static cachedWaterBlue:Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized find(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 38

    move-object/from16 v0, p1

    const-class v1, Lcom/chimeragaming/pixelnavigator/ui/WaterBlueTrackerConfig;

    monitor-enter v1

    .line 15
    :try_start_0
    const-string v2, "pokemon_water_blue"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 16
    const-string v3, "pokemon_sunset_edition"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 17
    const-string v4, "pokemon_eclat_pourpre"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 18
    const/4 v5, 0x0

    if-nez v2, :cond_0

    if-nez v3, :cond_0

    if-nez v4, :cond_0

    monitor-exit v1

    return-object v5

    .line 19
    :cond_0
    if-eqz v2, :cond_1

    :try_start_1
    sget-object v6, Lcom/chimeragaming/pixelnavigator/ui/WaterBlueTrackerConfig;->cachedWaterBlue:Ljava/lang/Object;

    goto :goto_0

    :cond_1
    if-eqz v3, :cond_2

    sget-object v6, Lcom/chimeragaming/pixelnavigator/ui/WaterBlueTrackerConfig;->cachedSunset:Ljava/lang/Object;

    goto :goto_0

    :cond_2
    sget-object v6, Lcom/chimeragaming/pixelnavigator/ui/WaterBlueTrackerConfig;->cachedEclat:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 20
    :goto_0
    if-eqz v6, :cond_3

    monitor-exit v1

    return-object v6

    .line 22
    :cond_3
    :try_start_2
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "find"

    const-class v8, Ljava/lang/String;

    filled-new-array {v8}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    const-string v7, "pokemon_radical_red"

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    .line 23
    move-object/from16 v8, p0

    invoke-virtual {v6, v8, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 24
    if-nez v6, :cond_4

    monitor-exit v1

    return-object v5

    .line 25
    :cond_4
    const/16 v7, 0x2e

    :try_start_3
    new-array v8, v7, [Ljava/lang/Object;

    .line 26
    const/4 v9, 0x0

    move v10, v9

    :goto_1
    if-ge v10, v7, :cond_5

    .line 27
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "component"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    add-int/lit8 v13, v10, 0x1

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    new-array v14, v9, [Ljava/lang/Class;

    invoke-virtual {v11, v12, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v11

    new-array v12, v9, [Ljava/lang/Object;

    invoke-virtual {v11, v6, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    aput-object v11, v8, v10

    .line 26
    move v10, v13

    goto :goto_1

    .line 29
    :cond_5
    aput-object v0, v8, v9

    .line 30
    if-eqz v2, :cond_6

    const-string v0, "Pok\u00e9mon Water Blue"

    goto :goto_2

    :cond_6
    if-eqz v3, :cond_7

    const-string v0, "Pok\u00e9mon Sunset Edition"

    goto :goto_2

    :cond_7
    const-string v0, "Pok\u00e9mon \u00c9clat Pourpre"

    :goto_2
    const/4 v10, 0x1

    aput-object v0, v8, v10

    .line 31
    const/4 v0, 0x5

    const/16 v11, 0x21

    const/16 v12, 0x2d

    const/4 v13, 0x3

    const/4 v14, 0x2

    if-eqz v4, :cond_a

    .line 32
    const-wide/32 v15, 0x3004f58

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v8, v14

    .line 33
    const-wide/32 v15, 0x3004f5c

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v8, v13

    .line 34
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v8, v11

    .line 35
    aget-object v4, v8, v12

    .line 36
    if-eqz v4, :cond_a

    .line 37
    new-array v15, v7, [Ljava/lang/Object;

    .line 38
    move v11, v9

    :goto_3
    if-ge v11, v7, :cond_8

    .line 39
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "component"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    add-int/lit8 v14, v11, 0x1

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    new-array v12, v9, [Ljava/lang/Class;

    invoke-virtual {v5, v13, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v12, v9, [Ljava/lang/Object;

    invoke-virtual {v5, v4, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v15, v11

    .line 38
    move v11, v14

    const/4 v5, 0x0

    const/16 v12, 0x2d

    const/4 v13, 0x3

    const/4 v14, 0x2

    goto :goto_3

    .line 41
    :cond_8
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v11, 0x1b

    aput-object v5, v15, v11

    .line 42
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const/16 v11, 0x1c

    aput-object v5, v15, v11

    .line 43
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v5

    array-length v11, v5

    move v12, v9

    :goto_4
    if-ge v12, v11, :cond_a

    aget-object v13, v5, v12

    .line 44
    invoke-virtual {v13}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v14

    const-string v9, "copy"

    invoke-virtual {v14, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-virtual {v13}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    array-length v9, v9

    if-ne v9, v7, :cond_9

    .line 45
    invoke-virtual {v13, v4, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const/16 v5, 0x2d

    aput-object v4, v8, v5

    .line 46
    goto :goto_5

    .line 43
    :cond_9
    add-int/lit8 v12, v12, 0x1

    const/4 v9, 0x0

    goto :goto_4

    .line 51
    :cond_a
    :goto_5
    if-eqz v2, :cond_e

    .line 52
    const-wide/32 v4, 0x3005e40

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v8, v5

    .line 53
    const-wide/32 v4, 0x3005e44

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x3

    aput-object v4, v8, v5

    .line 54
    const-wide/32 v4, 0x20213f4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x4

    aput-object v4, v8, v5

    .line 55
    const-wide/32 v11, 0x20386dc

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v8, v0

    .line 56
    const/4 v0, 0x7

    const/4 v4, 0x0

    aput-object v4, v8, v0

    .line 57
    const/16 v0, 0x8

    aput-object v4, v8, v0

    .line 58
    const-wide/16 v11, 0xf20

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v4, 0x9

    aput-object v0, v8, v4

    .line 59
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/16 v4, 0xe

    aput-object v0, v8, v4

    .line 60
    const-wide/32 v11, 0x202755c

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v4, 0xf

    aput-object v0, v8, v4

    .line 61
    const/16 v0, 0x280

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v4, 0x10

    aput-object v0, v8, v4

    .line 62
    const/16 v0, 0x3ff

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v4, 0x11

    aput-object v0, v8, v4

    .line 63
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.GbaTilesetFormat"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v4, "EMERALD"

    .line 64
    invoke-virtual {v0, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/16 v4, 0x12

    aput-object v0, v8, v4

    .line 65
    new-instance v0, Ljava/util/HashSet;

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/4 v4, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    .line 66
    const v4, 0x1000d

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const v4, 0x1000f

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const v4, 0x10147

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    .line 67
    const v4, 0x20220

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const v4, 0x20221

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    const v4, 0x20228

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    const v4, 0x20229

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    const v4, 0x2022a

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    .line 68
    const v4, 0x20230

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    const v4, 0x20232

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    const v4, 0x20249

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    const v4, 0x20263

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v31

    const v4, 0x20264

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v32

    const v4, 0x20265

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v33

    .line 69
    const v4, 0x30249

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v34

    const v4, 0x30263

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v35

    const v4, 0x30264

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v36

    const v4, 0x30265

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v37

    filled-new-array/range {v17 .. v37}, [Ljava/lang/Integer;

    move-result-object v4

    .line 65
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    const/16 v4, 0x13

    aput-object v0, v8, v4

    .line 70
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const/16 v9, 0x14

    aput-object v4, v8, v9

    .line 71
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const/16 v0, 0x15

    aput-object v4, v8, v0

    .line 72
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/16 v4, 0x21

    aput-object v0, v8, v4

    .line 73
    const/16 v0, 0x2d

    aget-object v4, v8, v0

    .line 74
    if-eqz v4, :cond_d

    .line 75
    new-array v0, v7, [Ljava/lang/Object;

    .line 76
    const/4 v9, 0x0

    :goto_6
    if-ge v9, v7, :cond_b

    .line 77
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "component"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    add-int/lit8 v13, v9, 0x1

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x0

    new-array v15, v14, [Ljava/lang/Class;

    invoke-virtual {v11, v12, v15}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v11

    new-array v12, v14, [Ljava/lang/Object;

    invoke-virtual {v11, v4, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    aput-object v11, v0, v9

    .line 76
    move v9, v13

    goto :goto_6

    .line 79
    :cond_b
    const-wide/32 v11, 0x2021b14

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/4 v11, 0x0

    aput-object v9, v0, v11

    .line 80
    const/16 v9, 0x28

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v12, 0x2

    aput-object v9, v0, v12

    .line 81
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v12, 0x3

    aput-object v9, v0, v12

    .line 82
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    aput-object v9, v0, v5

    .line 83
    const/16 v5, 0xfe

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v9, 0xa

    aput-object v5, v0, v9

    .line 84
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v5

    array-length v9, v5

    move v10, v11

    :goto_7
    if-ge v10, v9, :cond_f

    aget-object v12, v5, v10

    .line 85
    invoke-virtual {v12}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v13

    const-string v14, "copy"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_c

    invoke-virtual {v12}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v13

    array-length v13, v13

    if-ne v13, v7, :cond_c

    .line 86
    invoke-virtual {v12, v4, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/16 v12, 0x2d

    aput-object v0, v8, v12

    .line 87
    goto :goto_8

    .line 85
    :cond_c
    const/16 v12, 0x2d

    .line 84
    add-int/lit8 v10, v10, 0x1

    goto :goto_7

    .line 74
    :cond_d
    const/4 v11, 0x0

    goto :goto_8

    .line 51
    :cond_e
    const/4 v11, 0x0

    .line 92
    :cond_f
    :goto_8
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v4, v0

    move v9, v11

    :goto_9
    if-ge v9, v4, :cond_13

    aget-object v5, v0, v9

    .line 93
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "copy"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_12

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v10

    array-length v10, v10

    if-ne v10, v7, :cond_12

    .line 94
    invoke-virtual {v5, v6, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 95
    if-eqz v2, :cond_10

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/WaterBlueTrackerConfig;->cachedWaterBlue:Ljava/lang/Object;

    goto :goto_a

    .line 96
    :cond_10
    if-eqz v3, :cond_11

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/WaterBlueTrackerConfig;->cachedSunset:Ljava/lang/Object;

    goto :goto_a

    .line 97
    :cond_11
    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/WaterBlueTrackerConfig;->cachedEclat:Ljava/lang/Object;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 98
    :goto_a
    monitor-exit v1

    return-object v0

    .line 92
    :cond_12
    add-int/lit8 v9, v9, 0x1

    goto :goto_9

    .line 103
    :cond_13
    goto :goto_b

    .line 101
    :catch_0
    move-exception v0

    .line 102
    :try_start_4
    const-string v2, "WaterBlueTrackerConfig"

    const-string v3, "Could not create tracker config"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 104
    :goto_b
    monitor-exit v1

    const/4 v1, 0x0

    return-object v1

    .line 14
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method
