.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;
.super Ljava/lang/Object;
.source "FinalFantasyVActorGraphics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$PriorityOverride;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static standardParts(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;IZ)Ljava/util/List;
    .locals 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;",
            "IZ)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;",
            ">;"
        }
    .end annotation

    .line 170
    move-object/from16 v0, p0

    move/from16 v1, p1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 171
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->save:[B

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->rom:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;

    .line 172
    const/16 v3, 0x8f1

    invoke-static {v9, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u8([BI)I

    move-result v11

    const/16 v3, 0x1010

    invoke-static {v9, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u16([BI)I

    move-result v12

    const/16 v3, 0x7f2

    invoke-static {v9, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u16([BI)I

    move-result v13

    .line 173
    const/4 v14, 0x0

    invoke-static {v14, v1}, Ljava/lang/Math;->max(II)I

    move-result v3

    move v15, v3

    :goto_0
    if-ge v15, v11, :cond_1f

    if-ltz v1, :cond_1

    if-ne v15, v1, :cond_0

    goto :goto_1

    :cond_0
    move-object v4, v2

    goto/16 :goto_13

    .line 174
    :cond_1
    :goto_1
    mul-int/lit8 v3, v15, 0x14

    add-int/lit16 v3, v3, 0x1368

    add-int/lit8 v4, v3, 0xe

    invoke-static {v9, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u8([BI)I

    move-result v4

    .line 175
    and-int/lit8 v5, v4, 0x1

    if-eqz v5, :cond_1e

    const/16 v5, 0x15a5

    invoke-static {v9, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u8([BI)I

    move-result v5

    const/4 v8, 0x1

    if-eqz v5, :cond_2

    if-gt v15, v8, :cond_2

    move-object v4, v2

    move/from16 v25, v11

    move v7, v13

    move v3, v15

    goto/16 :goto_12

    .line 176
    :cond_2
    invoke-static {v9, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u16([BI)I

    move-result v5

    add-int/lit8 v6, v3, 0x2

    invoke-static {v9, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u16([BI)I

    move-result v6

    add-int/lit8 v7, v3, 0x5

    invoke-static {v9, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u8([BI)I

    move-result v7

    add-int/lit8 v14, v3, 0x6

    invoke-static {v9, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u8([BI)I

    move-result v14

    add-int/lit8 v8, v3, 0x7

    invoke-static {v9, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u8([BI)I

    move-result v8

    .line 177
    add-int/lit8 v1, v3, 0x11

    invoke-static {v9, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u8([BI)I

    move-result v17

    and-int/lit8 v18, v4, 0x4

    move/from16 v25, v11

    if-eqz v18, :cond_3

    const/16 v18, 0x2

    goto :goto_2

    :cond_3
    const/16 v18, 0x1

    :goto_2
    ushr-int v17, v17, v18

    .line 178
    const v18, 0x128fd8

    add-int v11, v17, v18

    invoke-static {v10, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v11

    .line 179
    ushr-int/lit8 v17, v5, 0x3

    move-object/from16 v26, v2

    const/16 v2, 0x884

    invoke-static {v9, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u16([BI)I

    move-result v2

    move/from16 v27, v13

    const/16 v13, 0x10

    sub-int/2addr v2, v13

    sub-int v2, v17, v2

    and-int/lit16 v2, v2, 0x7ff

    const/16 v16, 0x1

    ushr-int/lit8 v2, v2, 0x1

    const/16 v13, 0xfa2

    invoke-static {v9, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u16([BI)I

    move-result v13

    sub-int/2addr v2, v13

    add-int/lit8 v2, v2, -0x20

    int-to-short v2, v2

    .line 180
    ushr-int/lit8 v6, v6, 0x3

    const/16 v13, 0x886

    invoke-static {v9, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u16([BI)I

    move-result v13

    const/16 v17, 0x10

    add-int/lit8 v13, v13, -0x10

    sub-int/2addr v6, v13

    const/4 v13, 0x2

    mul-int/2addr v11, v13

    sub-int/2addr v6, v11

    and-int/lit16 v6, v6, 0x7ff

    const/16 v16, 0x1

    ushr-int/lit8 v6, v6, 0x1

    const/16 v11, 0xfa4

    invoke-static {v9, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u16([BI)I

    move-result v11

    sub-int/2addr v6, v11

    add-int/lit8 v6, v6, -0x12

    and-int/lit8 v5, v5, 0x40

    if-eqz v5, :cond_4

    move/from16 v5, v16

    goto :goto_3

    :cond_4
    const/4 v5, 0x0

    :goto_3
    add-int/2addr v6, v5

    int-to-short v11, v6

    .line 181
    if-nez p2, :cond_6

    const/16 v5, -0x10

    if-lt v2, v5, :cond_5

    const/16 v6, 0xf0

    if-gt v2, v6, :cond_5

    if-lt v11, v5, :cond_5

    const/16 v5, 0xa0

    if-le v11, v5, :cond_6

    :cond_5
    move v3, v15

    move-object/from16 v4, v26

    move/from16 v7, v27

    goto/16 :goto_12

    .line 183
    :cond_6
    and-int/lit8 v5, v8, 0x70

    const/16 v6, 0x50

    if-eqz v5, :cond_8

    if-ne v5, v6, :cond_7

    goto :goto_4

    .line 194
    :cond_7
    and-int/lit8 v1, v8, 0x3

    const v4, 0x12900f

    add-int/2addr v1, v4

    invoke-static {v10, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v1

    .line 195
    ushr-int/lit8 v4, v5, 0x2

    const/16 v7, 0x861

    invoke-static {v9, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u8([BI)I

    move-result v7

    ushr-int v1, v7, v1

    and-int/lit8 v1, v1, 0x3

    or-int/2addr v1, v4

    .line 196
    add-int/lit8 v4, v3, 0x10

    invoke-static {v9, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u8([BI)I

    move-result v4

    const v7, 0x129013

    add-int/2addr v1, v7

    invoke-static {v10, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v1

    add-int/2addr v4, v1

    and-int/lit16 v1, v4, 0xff

    goto :goto_6

    .line 184
    :cond_8
    :goto_4
    and-int/lit8 v6, v7, 0x7f

    .line 185
    const/16 v13, 0x10

    if-lt v6, v13, :cond_9

    const/16 v13, 0x3f

    if-le v6, v13, :cond_c

    .line 186
    :cond_9
    invoke-static {v9, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u8([BI)I

    move-result v1

    if-nez v1, :cond_b

    and-int/lit8 v1, v4, 0x8

    if-eqz v1, :cond_b

    .line 187
    and-int/lit8 v1, v8, 0x8

    if-nez v1, :cond_a

    and-int/lit16 v1, v14, 0x80

    if-eqz v1, :cond_a

    const/4 v1, 0x0

    goto :goto_5

    :cond_a
    and-int/lit8 v1, v14, 0x20

    const/4 v4, 0x5

    ushr-int/2addr v1, v4

    .line 188
    :goto_5
    or-int/2addr v1, v6

    .line 189
    goto :goto_6

    :cond_b
    and-int/lit16 v1, v7, 0x80

    if-eqz v1, :cond_c

    .line 190
    and-int/lit8 v1, v14, 0x20

    const/4 v4, 0x5

    ushr-int/2addr v1, v4

    add-int/2addr v7, v1

    and-int/lit8 v1, v7, 0x7f

    goto :goto_6

    .line 198
    :cond_c
    move v1, v6

    :goto_6
    const/4 v13, 0x7

    if-gt v1, v13, :cond_d

    const/16 v4, 0x50

    if-ne v5, v4, :cond_e

    add-int/lit8 v1, v1, 0x40

    goto :goto_7

    :cond_d
    const/16 v4, 0x50

    .line 199
    :cond_e
    :goto_7
    if-ge v1, v4, :cond_1d

    .line 200
    add-int/lit8 v4, v3, 0xa

    invoke-static {v9, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u16([BI)I

    move-result v14

    add-int/lit8 v3, v3, 0xc

    invoke-static {v9, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u16([BI)I

    move-result v28

    .line 201
    const/4 v8, 0x0

    :goto_8
    const/4 v3, 0x4

    if-ge v8, v3, :cond_1c

    .line 202
    const/4 v7, 0x2

    if-ge v8, v7, :cond_f

    move/from16 v17, v16

    goto :goto_9

    :cond_f
    const/16 v17, 0x0

    :goto_9
    if-eqz v17, :cond_10

    move v6, v14

    goto :goto_a

    :cond_10
    move/from16 v6, v28

    .line 203
    :goto_a
    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->style:I

    mul-int/2addr v4, v3

    const v3, 0x11dee6

    add-int/2addr v4, v3

    and-int/lit16 v3, v6, 0x3000

    const/16 v5, 0x3000

    if-ne v3, v5, :cond_11

    move v3, v7

    goto :goto_b

    :cond_11
    const/4 v3, 0x0

    :goto_b
    add-int/2addr v4, v3

    .line 204
    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v18

    .line 205
    if-eqz v17, :cond_12

    const v3, 0x129758

    goto :goto_c

    :cond_12
    const v3, 0x12a018

    :goto_c
    mul-int/lit8 v4, v12, 0x4

    add-int/2addr v3, v4

    invoke-static {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u32(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v3

    .line 206
    if-eqz v17, :cond_13

    const v4, 0x8036dc1

    goto :goto_d

    :cond_13
    const v4, 0x8036dbd

    .line 207
    :goto_d
    if-eq v3, v4, :cond_15

    .line 208
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->priorityOverride:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$PriorityOverride;

    if-eqz v4, :cond_14

    .line 209
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->priorityOverride:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$PriorityOverride;

    move/from16 v4, v17

    move v5, v12

    move v13, v6

    move v6, v15

    move/from16 v29, v7

    move/from16 v7, v18

    move/from16 v30, v8

    move/from16 v31, v16

    move-object v8, v9

    invoke-interface/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$PriorityOverride;->apply(ZIII[B)I

    move-result v18

    goto :goto_e

    .line 208
    :cond_14
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Native map priority override "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 207
    :cond_15
    move v13, v6

    move/from16 v29, v7

    move/from16 v30, v8

    move/from16 v31, v16

    .line 211
    :goto_e
    ushr-int/lit8 v3, v13, 0x9

    const/4 v4, 0x7

    and-int/2addr v3, v4

    .line 212
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->selectedPaletteSlot:I

    const/16 v6, 0xc

    if-eq v5, v15, :cond_18

    const/16 v5, 0x203

    move/from16 v7, v27

    if-ne v7, v5, :cond_16

    if-nez v15, :cond_16

    const/4 v5, 0x5

    goto :goto_f

    .line 213
    :cond_16
    const/16 v5, 0x21d

    if-ne v7, v5, :cond_17

    const/4 v5, 0x5

    if-lt v15, v5, :cond_19

    if-gt v15, v6, :cond_19

    const/16 v3, 0xb

    goto :goto_10

    :cond_17
    const/4 v5, 0x5

    goto :goto_10

    .line 212
    :cond_18
    move/from16 v7, v27

    const/4 v5, 0x5

    :goto_f
    move v3, v6

    .line 214
    :cond_19
    :goto_10
    mul-int/lit8 v8, v1, 0x10

    const v16, 0x125800

    add-int v8, v8, v16

    mul-int/lit8 v16, v30, 0x4

    add-int v8, v8, v16

    invoke-static {v10, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u32(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v8

    .line 215
    and-int/lit8 v16, v30, 0x1

    const/16 v19, 0x8

    mul-int/lit8 v16, v16, 0x8

    add-int v4, v2, v16

    if-eqz v17, :cond_1a

    const/16 v19, 0x0

    :cond_1a
    add-int v5, v11, v19

    .line 216
    and-int/lit16 v6, v5, 0xff

    .line 217
    and-int/lit16 v0, v4, 0x1ff

    ushr-int/lit8 v19, v8, 0x1e

    and-int/lit8 v19, v19, 0x1

    const/16 v16, 0xc

    shl-int/lit8 v19, v19, 0xc

    or-int v21, v0, v19

    .line 218
    and-int/lit16 v0, v13, 0x1ff

    const/16 v13, 0x10

    ushr-int/2addr v8, v13

    and-int/lit16 v8, v8, 0x1ff

    add-int/2addr v0, v8

    and-int/lit16 v0, v0, 0x3ff

    and-int/lit8 v8, v18, 0x3

    shl-int/lit8 v8, v8, 0xa

    or-int/2addr v0, v8

    const/16 v8, 0xc

    shl-int/2addr v3, v8

    or-int v22, v0, v3

    .line 219
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;

    if-eqz v17, :cond_1b

    const/16 v3, 0x1f0

    goto :goto_11

    :cond_1b
    const/16 v3, 0x1ba

    :goto_11
    sub-int v23, v3, v15

    move v3, v15

    move-object v15, v0

    move/from16 v16, v3

    move/from16 v17, v30

    move/from16 v18, v4

    move/from16 v19, v5

    move/from16 v20, v6

    move/from16 v24, v1

    invoke-direct/range {v15 .. v24}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;-><init>(IIIIIIIII)V

    move-object/from16 v4, v26

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 201
    add-int/lit8 v8, v30, 0x1

    move-object/from16 v0, p0

    move v15, v3

    move/from16 v27, v7

    move/from16 v16, v31

    const/4 v13, 0x7

    goto/16 :goto_8

    :cond_1c
    move v3, v15

    move-object/from16 v4, v26

    move/from16 v7, v27

    goto :goto_12

    .line 199
    :cond_1d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unverified native pose "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 175
    :cond_1e
    move-object v4, v2

    move/from16 v25, v11

    move v7, v13

    move v3, v15

    .line 173
    :goto_12
    add-int/lit8 v15, v3, 0x1

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object v2, v4

    move v13, v7

    move/from16 v11, v25

    const/4 v14, 0x0

    goto/16 :goto_0

    :cond_1f
    move-object v4, v2

    .line 222
    :goto_13
    return-object v4
.end method

.method private static u16(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I
    .locals 0

    .line 164
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->half(I)I

    move-result p0

    return p0
.end method

.method private static u16([BI)I
    .locals 1

    .line 167
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u8([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u8([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static u32(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I
    .locals 0

    .line 165
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->word(I)I

    move-result p0

    return p0
.end method

.method private static u32([BI)I
    .locals 1

    .line 168
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u16([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->u16([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method private static u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I
    .locals 0

    .line 163
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->byteAt(I)I

    move-result p0

    return p0
.end method

.method private static u8([BI)I
    .locals 0

    .line 166
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method
