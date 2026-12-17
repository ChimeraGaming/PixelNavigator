.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;
.super Ljava/lang/Object;
.source "FinalFantasyVActorGraphics.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 288
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(III[BLcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;II)I
    .locals 20

    .line 293
    move-object/from16 v0, p3

    move-object/from16 v1, p4

    move/from16 v2, p1

    and-int/lit16 v2, v2, 0xff

    mul-int/lit8 v3, v2, 0x14

    add-int/lit16 v3, v3, 0x1368

    .line 294
    add-int/lit8 v4, v3, 0x1

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->u8([BI)I

    move-result v4

    and-int/lit8 v4, v4, 0x3f

    add-int/lit8 v5, v3, 0x3

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->u8([BI)I

    move-result v5

    and-int/lit8 v5, v5, 0x3f

    add-int/lit8 v6, v3, 0x11

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->u8([BI)I

    move-result v6

    .line 295
    const/4 v7, 0x4

    mul-int/lit8 v8, p5, 0x4

    const v9, 0x11dee6

    add-int/2addr v9, v8

    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v9

    const v10, 0x11dee8

    add-int/2addr v8, v10

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v1

    .line 296
    const/16 v8, 0x1d

    const/16 v12, 0x1f

    const/16 v14, 0x15

    const/16 v15, 0x18

    const/16 v16, 0x2

    const/16 v13, 0x13

    const/16 v10, 0x22

    const/16 v17, 0x0

    const/16 v7, 0x1e

    const/16 v18, 0x1

    const/16 v11, 0x11

    sparse-switch p0, :sswitch_data_0

    .line 321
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

    .line 297
    :sswitch_0
    return p2

    .line 320
    :sswitch_1
    if-gt v4, v12, :cond_0

    if-gt v5, v8, :cond_0

    goto :goto_0

    :cond_0
    move/from16 v1, p2

    :goto_0
    return v1

    .line 319
    :sswitch_2
    return v1

    .line 318
    :sswitch_3
    return v17

    .line 317
    :sswitch_4
    invoke-static {v4, v7, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eq v5, v7, :cond_3

    :cond_1
    invoke-static {v4, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_2

    if-ne v5, v15, :cond_2

    goto :goto_1

    :cond_2
    move/from16 v17, p2

    :cond_3
    :goto_1
    return v17

    .line 316
    :sswitch_5
    const/16 v0, 0x2e

    const/16 v1, 0x1a

    invoke-static {v4, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_4

    const/16 v0, 0x1c

    invoke-static {v5, v0, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-nez v0, :cond_6

    :cond_4
    const/16 v0, 0x20

    invoke-static {v4, v7, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_5

    const/16 v0, 0x23

    invoke-static {v5, v7, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    move/from16 v18, p2

    :cond_6
    :goto_2
    return v18

    .line 315
    :sswitch_6
    const/16 v0, 0x1c

    invoke-static {v4, v0, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x21

    invoke-static {v5, v0, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_3

    :cond_7
    move/from16 v18, p2

    :goto_3
    return v18

    .line 314
    :sswitch_7
    const/16 v0, 0x12

    invoke-static {v4, v11, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0x1b

    const/16 v1, 0x1a

    invoke-static {v5, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v19, 0x3

    goto :goto_4

    :cond_8
    move/from16 v19, p2

    :goto_4
    return v19

    .line 312
    :sswitch_8
    const/16 v3, 0xb

    if-ne v2, v3, :cond_9

    return v1

    .line 313
    :cond_9
    const/4 v3, 0x6

    const/4 v6, 0x3

    invoke-static {v2, v6, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v2

    if-eqz v2, :cond_a

    const/16 v2, 0x13a7

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->u8([BI)I

    move-result v0

    const/4 v2, 0x4

    if-le v0, v2, :cond_b

    move v9, v1

    goto :goto_5

    :cond_a
    move/from16 v9, p2

    :cond_b
    :goto_5
    return v9

    .line 310
    :sswitch_9
    return v16

    .line 309
    :sswitch_a
    const/16 v0, 0x17

    invoke-static {v4, v14, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x10

    invoke-static {v5, v0, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_6

    :cond_c
    move/from16 v16, p2

    :goto_6
    return v16

    .line 308
    :sswitch_b
    return v18

    .line 307
    :sswitch_c
    const/4 v6, 0x3

    if-ne v4, v15, :cond_d

    const/16 v1, 0x24

    if-ne v5, v1, :cond_d

    add-int/lit8 v3, v3, 0x2

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->u8([BI)I

    move-result v0

    const/16 v1, 0x20

    if-gt v0, v1, :cond_d

    goto :goto_7

    :cond_d
    move/from16 v6, p2

    :goto_7
    return v6

    .line 306
    :sswitch_d
    move/from16 v0, p6

    and-int/lit16 v0, v0, 0x400

    if-nez v0, :cond_e

    goto :goto_8

    :cond_e
    move/from16 v17, p2

    :goto_8
    return v17

    .line 305
    :sswitch_e
    if-le v2, v13, :cond_f

    goto :goto_9

    :cond_f
    move/from16 v17, p2

    :goto_9
    return v17

    .line 304
    :sswitch_f
    if-nez p2, :cond_10

    goto :goto_a

    :cond_10
    move/from16 v18, p2

    :goto_a
    return v18

    .line 303
    :sswitch_10
    if-eqz v6, :cond_11

    goto :goto_b

    :cond_11
    move/from16 v17, p2

    :goto_b
    return v17

    .line 301
    :sswitch_11
    const/16 v0, 0x25

    if-le v4, v0, :cond_12

    return v1

    .line 302
    :cond_12
    const/16 v0, 0xf

    const/16 v1, 0x12

    invoke-static {v4, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_13

    const/16 v0, 0x29

    const/16 v1, 0x2a

    invoke-static {v5, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-nez v0, :cond_16

    :cond_13
    const/16 v0, 0x16

    invoke-static {v4, v13, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_14

    const/16 v0, 0x20

    invoke-static {v5, v0, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-nez v0, :cond_16

    :cond_14
    const/16 v0, 0x23

    invoke-static {v4, v8, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_15

    const/16 v0, 0x24

    invoke-static {v5, v10, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_c

    :cond_15
    move/from16 v18, p2

    :cond_16
    :goto_c
    return v18

    .line 299
    :sswitch_12
    const/16 v0, 0x27

    const/16 v2, 0x2f

    invoke-static {v4, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-nez v0, :cond_19

    const/16 v0, 0x8

    const/16 v2, 0xc

    invoke-static {v4, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_17

    const/16 v0, 0x1c

    if-gt v5, v0, :cond_19

    :cond_17
    const/16 v0, 0xb

    invoke-static {v4, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_18

    const/16 v0, 0x14

    const/16 v2, 0x12

    invoke-static {v5, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->between(III)Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_d

    :cond_18
    move v9, v1

    :cond_19
    :goto_d
    return v9

    :sswitch_data_0
    .sparse-switch
        0x803453d -> :sswitch_12
        0x80345e5 -> :sswitch_11
        0x8036871 -> :sswitch_10
        0x80369c1 -> :sswitch_f
        0x80369d1 -> :sswitch_e
        0x80369e5 -> :sswitch_d
        0x8036a05 -> :sswitch_c
        0x8036a65 -> :sswitch_b
        0x8036a6d -> :sswitch_a
        0x8036acd -> :sswitch_9
        0x8036ad5 -> :sswitch_8
        0x8036b51 -> :sswitch_7
        0x8036bf1 -> :sswitch_6
        0x8036c51 -> :sswitch_5
        0x8036cc5 -> :sswitch_4
        0x8036d31 -> :sswitch_3
        0x8036d39 -> :sswitch_2
        0x8036d55 -> :sswitch_1
        0x8036dc1 -> :sswitch_0
    .end sparse-switch
.end method

.method private static between(III)Z
    .locals 0

    .line 291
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

    .line 289
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->byteAt(I)I

    move-result p0

    return p0
.end method

.method private static u8([BI)I
    .locals 0

    .line 290
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method
