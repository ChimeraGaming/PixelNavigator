.class public final Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair;
.super Ljava/lang/Object;
.source "UnboundStarterRepair.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static half([BI)I
    .locals 1

    .line 8
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method public static poll(Ljava/lang/Object;Z)Z
    .locals 23

    .line 12
    move-object/from16 v0, p0

    const/4 v1, 0x1

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "read"

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "write"

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-class v6, [B

    filled-new-array {v5, v6}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 13
    const-wide/32 v4, 0x88770c8

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v4, v6}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 14
    const/4 v6, 0x0

    if-eqz v4, :cond_d

    array-length v7, v4

    if-ne v7, v5, :cond_d

    new-array v7, v5, [B

    fill-array-data v7, :array_0

    invoke-static {v4, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_5

    .line 15
    :cond_0
    if-nez p1, :cond_1

    return v1

    .line 16
    :cond_1
    const-wide/32 v7, 0x2024029

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v4, v7}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    if-eqz v4, :cond_c

    array-length v7, v4

    if-ne v7, v1, :cond_c

    aget-byte v7, v4, v6

    and-int/lit16 v7, v7, 0xff

    if-lt v7, v1, :cond_c

    aget-byte v7, v4, v6

    and-int/lit16 v7, v7, 0xff

    if-le v7, v5, :cond_2

    goto/16 :goto_4

    .line 17
    :cond_2
    const-wide/32 v7, 0x2024284

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aget-byte v7, v4, v6

    and-int/lit16 v7, v7, 0xff

    mul-int/lit8 v7, v7, 0x64

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v5, v7}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-eqz v5, :cond_b

    array-length v7, v5

    aget-byte v8, v4, v6

    and-int/lit16 v8, v8, 0xff

    mul-int/lit8 v8, v8, 0x64

    if-eq v7, v8, :cond_3

    goto/16 :goto_3

    .line 18
    :cond_3
    move v7, v6

    :goto_0
    aget-byte v8, v4, v6

    and-int/lit16 v8, v8, 0xff

    if-ge v7, v8, :cond_a

    .line 19
    mul-int/lit8 v8, v7, 0x64

    add-int/lit8 v9, v8, 0x20

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair;->half([BI)I

    move-result v9

    and-int/lit16 v9, v9, 0x7ff

    .line 20
    const/16 v10, 0xf6

    if-eq v9, v10, :cond_4

    const/16 v10, 0x18e

    if-eq v9, v10, :cond_4

    const/16 v10, 0x1f0

    if-ne v9, v10, :cond_9

    :cond_4
    add-int/lit8 v10, v8, 0x45

    aget-byte v10, v5, v10

    and-int/lit16 v10, v10, 0xff

    const/16 v11, 0x85

    if-ne v10, v11, :cond_9

    add-int/lit8 v10, v8, 0x46

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair;->half([BI)I

    move-result v10

    and-int/lit8 v10, v10, 0x7f

    const/16 v11, 0xa

    if-eq v10, v11, :cond_5

    goto/16 :goto_2

    .line 21
    :cond_5
    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair;->word([BI)J

    move-result-wide v10

    add-int/lit8 v12, v8, 0x4

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair;->word([BI)J

    move-result-wide v12

    const/16 v14, 0x10

    ushr-long v15, v10, v14

    const-wide/32 v17, 0xffff

    and-long v19, v10, v17

    xor-long v15, v15, v19

    ushr-long v19, v12, v14

    xor-long v14, v15, v19

    and-long v16, v12, v17

    xor-long v14, v14, v16

    long-to-int v14, v14

    .line 22
    const/16 v15, 0x8

    if-ge v14, v15, :cond_6

    add-int/lit8 v14, v8, 0x1e

    invoke-static {v5, v14}, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair;->half([BI)I

    move-result v14

    and-int/lit16 v14, v14, 0x4000

    if-nez v14, :cond_6

    add-int/lit8 v14, v8, 0x48

    invoke-static {v5, v14}, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair;->word([BI)J

    move-result-wide v16

    const-wide/32 v18, 0x3fffffff

    and-long v16, v16, v18

    cmp-long v14, v16, v18

    if-nez v14, :cond_6

    goto :goto_2

    .line 23
    :cond_6
    const-wide/32 v16, 0x30030f4

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    const/16 v1, 0xc

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v14, v15}, [Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v2, v0, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [B

    .line 24
    if-eqz v14, :cond_8

    array-length v15, v14

    if-ne v15, v1, :cond_8

    invoke-static {v14, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair;->word([BI)J

    move-result-wide v17

    const-wide/32 v19, 0x80565b5

    cmp-long v1, v17, v19

    if-nez v1, :cond_8

    const/16 v1, 0x8

    invoke-static {v14, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair;->word([BI)J

    move-result-wide v14

    const-wide/32 v17, 0x8056a15

    cmp-long v1, v14, v17

    if-eqz v1, :cond_7

    goto :goto_1

    .line 25
    :cond_7
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;-><init>()V

    iput v7, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    iput v9, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    iput-wide v10, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    iput-wide v12, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otId:J

    add-int/lit8 v8, v8, 0x54

    aget-byte v8, v5, v8

    and-int/lit16 v8, v8, 0xff

    iput v8, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    .line 26
    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair$1;

    invoke-direct {v8, v2, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair$1;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/reflect/Method;)V

    .line 31
    new-instance v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;

    invoke-direct {v9, v8}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;-><init>(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Memory;)V

    const-string v18, "shiny"

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v20, 0x0

    move-object/from16 v17, v9

    move-object/from16 v19, v1

    invoke-virtual/range {v17 .. v22}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->apply(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 24
    :cond_8
    :goto_1
    const/4 v1, 0x1

    return v1

    .line 18
    :cond_9
    :goto_2
    add-int/lit8 v7, v7, 0x1

    const/4 v1, 0x1

    goto/16 :goto_0

    .line 33
    :cond_a
    const/4 v1, 0x1

    return v1

    .line 17
    :cond_b
    :goto_3
    return v1

    .line 16
    :cond_c
    :goto_4
    const/4 v1, 0x1

    return v1

    .line 14
    :cond_d
    :goto_5
    return v6

    .line 34
    :catch_0
    move-exception v0

    const/4 v1, 0x1

    return v1

    :array_0
    .array-data 1
        -0x34t
        -0x27t
        -0x1ct
        -0x27t
        -0x20t
        -0x1t
    .end array-data
.end method

.method private static word([BI)J
    .locals 4

    .line 9
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair;->half([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair;->half([BI)I

    move-result p0

    int-to-long p0, p0

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method
