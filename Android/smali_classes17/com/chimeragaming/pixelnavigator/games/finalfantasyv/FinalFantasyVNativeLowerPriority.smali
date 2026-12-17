.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;
.super Ljava/lang/Object;
.source "FinalFantasyVActorGraphics.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 326
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(III[BLcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;II)I
    .locals 18

    .line 331
    move-object/from16 v0, p3

    move-object/from16 v1, p4

    move/from16 v2, p1

    and-int/lit16 v2, v2, 0xff

    mul-int/lit8 v3, v2, 0x14

    add-int/lit16 v3, v3, 0x1368

    .line 332
    add-int/lit8 v4, v3, 0x1

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->u8([BI)I

    move-result v4

    and-int/lit8 v4, v4, 0x3f

    add-int/lit8 v5, v3, 0x3

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->u8([BI)I

    move-result v5

    and-int/lit8 v5, v5, 0x3f

    const/16 v6, 0x11

    add-int/2addr v3, v6

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->u8([BI)I

    move-result v3

    .line 333
    const/4 v7, 0x4

    mul-int/lit8 v8, p5, 0x4

    const v9, 0x11dee6

    add-int/2addr v9, v8

    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v9

    const v10, 0x11dee8

    add-int/2addr v8, v10

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v1

    .line 334
    const/16 v8, 0x23

    const/16 v10, 0x20

    const/16 v12, 0x1a

    const/16 v11, 0x1c

    const/16 v15, 0x12

    const/16 v14, 0x22

    const/16 v16, 0x0

    const/16 v13, 0x1e

    const/16 v17, 0x1

    const/4 v7, 0x3

    sparse-switch p0, :sswitch_data_0

    .line 362
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unverified priority callback "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 335
    :sswitch_0
    return p2

    .line 336
    :sswitch_1
    return v1

    .line 337
    :sswitch_2
    return v9

    .line 359
    :sswitch_3
    return v16

    .line 341
    :sswitch_4
    const/16 v0, 0x2d

    invoke-static {v4, v12, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v5, v11, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_0
    invoke-static {v4, v13, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {v5, v13, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move/from16 v17, p2

    :cond_2
    :goto_0
    return v17

    .line 361
    :sswitch_5
    const/16 v0, 0x1f

    invoke-static {v4, v11, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v0, 0x21

    invoke-static {v5, v0, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    move/from16 v17, p2

    :goto_1
    return v17

    .line 349
    :sswitch_6
    if-eqz v3, :cond_4

    goto :goto_2

    :cond_4
    move/from16 v16, p2

    :goto_2
    return v16

    .line 345
    :sswitch_7
    invoke-static {v4, v6, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_5

    const/16 v0, 0x1b

    invoke-static {v5, v12, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_3

    :cond_5
    move/from16 v7, p2

    :goto_3
    return v7

    .line 360
    :sswitch_8
    const/4 v3, 0x6

    invoke-static {v2, v7, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v2

    if-eqz v2, :cond_6

    const/16 v2, 0x13a7

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->u8([BI)I

    move-result v0

    const/4 v2, 0x4

    if-le v0, v2, :cond_7

    move v9, v1

    goto :goto_4

    :cond_6
    move/from16 v9, p2

    :cond_7
    :goto_4
    return v9

    .line 347
    :sswitch_9
    const/4 v0, 0x2

    return v0

    .line 346
    :sswitch_a
    const/4 v0, 0x2

    const/16 v1, 0x17

    const/16 v2, 0x15

    invoke-static {v4, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v1

    if-eqz v1, :cond_8

    const/16 v1, 0x10

    invoke-static {v5, v1, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_5

    :cond_8
    move/from16 v0, p2

    :goto_5
    return v0

    .line 348
    :sswitch_b
    move/from16 v0, p6

    and-int/lit16 v0, v0, 0x400

    if-nez v0, :cond_9

    goto :goto_6

    :cond_9
    move/from16 v16, p2

    :goto_6
    return v16

    .line 356
    :sswitch_c
    const/16 v0, 0x13

    if-le v2, v0, :cond_a

    goto :goto_7

    :cond_a
    move/from16 v16, p2

    :goto_7
    return v16

    .line 355
    :sswitch_d
    if-nez p2, :cond_b

    goto :goto_8

    :cond_b
    move/from16 v17, p2

    :goto_8
    return v17

    .line 358
    :sswitch_e
    const/16 v0, 0x27

    const/16 v2, 0x2f

    invoke-static {v4, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-nez v0, :cond_e

    const/16 v0, 0x8

    const/16 v2, 0xc

    invoke-static {v4, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_c

    if-gt v5, v11, :cond_e

    :cond_c
    const/16 v0, 0xb

    invoke-static {v4, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_d

    const/16 v0, 0x14

    invoke-static {v5, v15, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_9

    :cond_d
    move v9, v1

    :cond_e
    :goto_9
    return v9

    .line 339
    :sswitch_f
    const/16 v0, 0xf

    invoke-static {v4, v0, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_f

    const/16 v0, 0x29

    const/16 v1, 0x2a

    invoke-static {v5, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-nez v0, :cond_12

    :cond_f
    const/16 v0, 0x16

    const/16 v1, 0x13

    invoke-static {v4, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {v5, v10, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-nez v0, :cond_12

    :cond_10
    const/16 v0, 0x1d

    invoke-static {v4, v0, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_11

    const/16 v0, 0x24

    invoke-static {v5, v14, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_a

    :cond_11
    move/from16 v17, p2

    :cond_12
    :goto_a
    return v17

    .line 343
    :sswitch_10
    invoke-static {v4, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_13

    if-eq v5, v13, :cond_14

    :cond_13
    const/16 v0, 0x15

    const/16 v2, 0x13

    invoke-static {v4, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_15

    const/16 v0, 0x18

    if-ne v5, v0, :cond_15

    :cond_14
    return v16

    .line 344
    :cond_15
    if-eqz v3, :cond_16

    goto :goto_b

    :cond_16
    move/from16 v1, p2

    :goto_b
    return v1

    .line 351
    :sswitch_11
    if-eqz v3, :cond_17

    return v9

    .line 352
    :cond_17
    const/16 v0, 0x16

    invoke-static {v4, v15, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-nez v0, :cond_18

    return v7

    .line 353
    :cond_18
    const/16 v0, 0x2b

    const/16 v2, 0x32

    invoke-static {v5, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_19

    return v9

    .line 354
    :cond_19
    const/16 v0, 0xf

    invoke-static {v5, v0, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_c

    :cond_1a
    move/from16 v1, p2

    :goto_c
    return v1

    :sswitch_data_0
    .sparse-switch
        0x803468d -> :sswitch_11
        0x8034755 -> :sswitch_10
        0x80347f1 -> :sswitch_f
        0x8034879 -> :sswitch_e
        0x8036701 -> :sswitch_d
        0x8036711 -> :sswitch_c
        0x8036725 -> :sswitch_b
        0x8036745 -> :sswitch_a
        0x80367a5 -> :sswitch_9
        0x80367ad -> :sswitch_8
        0x8036811 -> :sswitch_7
        0x8036871 -> :sswitch_6
        0x80368b1 -> :sswitch_5
        0x8036911 -> :sswitch_4
        0x8036985 -> :sswitch_3
        0x803698d -> :sswitch_2
        0x80369a5 -> :sswitch_1
        0x8036dbd -> :sswitch_0
    .end sparse-switch
.end method

.method private static between(III)Z
    .locals 0

    .line 329
    if-lt p0, p1, :cond_0

    if-gt p0, p2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I
    .locals 0

    .line 327
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->byteAt(I)I

    move-result p0

    return p0
.end method

.method private static u8([BI)I
    .locals 0

    .line 328
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method
