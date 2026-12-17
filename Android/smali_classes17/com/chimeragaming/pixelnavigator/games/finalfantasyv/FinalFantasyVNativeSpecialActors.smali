.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;
.super Ljava/lang/Object;
.source "FinalFantasyVActorGraphics.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static emit(Ljava/util/List;IIIIIIIIZ)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;",
            ">;IIIIIIIIZ)V"
        }
    .end annotation

    .line 236
    move v3, p3

    move v4, p4

    move/from16 v0, p5

    if-nez p9, :cond_1

    const/16 v1, -0x10

    if-lt v3, v1, :cond_0

    const/16 v2, 0xf0

    if-gt v3, v2, :cond_0

    if-lt v4, v1, :cond_0

    const/16 v1, 0xa0

    if-le v4, v1, :cond_1

    :cond_0
    return-void

    .line 237
    :cond_1
    and-int/lit16 v5, v4, 0xff

    and-int/lit16 v1, v3, 0x1ff

    or-int/lit16 v1, v1, 0x4000

    ushr-int/lit8 v2, v0, 0xe

    and-int/lit8 v2, v2, 0x3

    shl-int/lit8 v2, v2, 0xc

    or-int v6, v1, v2

    .line 238
    and-int/lit16 v1, v0, 0x1ff

    and-int/lit8 v2, p6, 0x3

    shl-int/lit8 v2, v2, 0xa

    or-int/2addr v1, v2

    ushr-int/lit8 v0, v0, 0x9

    and-int/lit8 v0, v0, 0x7

    shl-int/lit8 v0, v0, 0xc

    or-int v7, v1, v0

    .line 239
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;

    move-object v0, v10

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;-><init>(IIIIIIIII)V

    move-object v0, p0

    invoke-interface {p0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 240
    return-void
.end method

.method public static parts(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;Z)Ljava/util/List;
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;",
            "Z)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;",
            ">;"
        }
    .end annotation

    .line 242
    move-object/from16 v0, p0

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->save:[B

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->rom:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;

    .line 243
    const/16 v1, 0x15a5

    invoke-static {v12, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8([BI)I

    move-result v1

    if-eqz v1, :cond_17

    const/16 v1, 0x1376

    invoke-static {v12, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8([BI)I

    move-result v2

    const/4 v14, 0x1

    and-int/2addr v2, v14

    if-nez v2, :cond_0

    goto/16 :goto_d

    .line 244
    :cond_0
    const/16 v2, 0x136d

    invoke-static {v12, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8([BI)I

    move-result v2

    invoke-static {v12, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8([BI)I

    move-result v1

    const/16 v3, 0x136f

    invoke-static {v12, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8([BI)I

    move-result v3

    ushr-int/lit8 v4, v2, 0x3

    .line 245
    and-int/lit8 v3, v3, 0x4

    const/16 v5, 0x136a

    const/4 v6, 0x7

    if-eqz v3, :cond_1

    move/from16 v17, v6

    move/from16 v16, v14

    goto :goto_1

    .line 246
    :cond_1
    and-int/lit8 v3, v1, 0x8

    if-eqz v3, :cond_3

    const/16 v2, 0x136c

    invoke-static {v12, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8([BI)I

    move-result v2

    if-nez v2, :cond_2

    const/4 v6, 0x0

    goto :goto_0

    :cond_2
    invoke-static {v12, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8([BI)I

    move-result v2

    ushr-int/2addr v2, v6

    and-int/2addr v2, v14

    add-int/lit8 v2, v2, 0x8

    move v6, v2

    :goto_0
    move/from16 v16, v4

    move/from16 v17, v6

    goto :goto_1

    .line 247
    :cond_3
    and-int/lit16 v3, v1, 0x80

    if-eqz v3, :cond_4

    const/16 v2, 0x861

    invoke-static {v12, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8([BI)I

    move-result v2

    ushr-int/lit8 v2, v2, 0x3

    and-int/lit8 v2, v2, 0x3

    const v3, 0x129336

    add-int/2addr v2, v3

    invoke-static {v13, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v6

    move/from16 v16, v4

    move/from16 v17, v6

    goto :goto_1

    .line 248
    :cond_4
    and-int/2addr v6, v2

    move/from16 v16, v4

    move/from16 v17, v6

    .line 249
    :goto_1
    const/16 v2, 0x1368

    invoke-static {v12, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u16([BI)I

    move-result v2

    invoke-static {v12, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u16([BI)I

    move-result v3

    .line 250
    ushr-int/lit8 v2, v2, 0x3

    add-int/lit8 v2, v2, 0x10

    const/16 v10, 0x884

    invoke-static {v12, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u16([BI)I

    move-result v4

    sub-int/2addr v2, v4

    const v18, 0xffff

    and-int v19, v2, v18

    .line 251
    ushr-int/lit8 v2, v3, 0x3

    add-int/lit8 v2, v2, 0x18

    const/16 v9, 0x886

    invoke-static {v12, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u16([BI)I

    move-result v3

    sub-int/2addr v2, v3

    and-int v2, v2, v18

    .line 252
    const/16 v3, 0x1379

    invoke-static {v12, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8([BI)I

    move-result v4

    const/4 v8, 0x2

    if-eqz v4, :cond_6

    invoke-static {v12, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8([BI)I

    move-result v3

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_5

    move v1, v8

    goto :goto_2

    :cond_5
    move v1, v14

    :goto_2
    ushr-int v1, v3, v1

    const v3, 0x128fd8

    add-int/2addr v1, v3

    invoke-static {v13, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v1

    mul-int/2addr v1, v8

    sub-int/2addr v2, v1

    and-int v2, v2, v18

    :cond_6
    move/from16 v20, v2

    .line 253
    const/4 v7, 0x0

    :goto_3
    const/16 v6, 0x1010

    const/16 v1, 0xc

    if-ge v7, v1, :cond_d

    .line 254
    mul-int/lit8 v1, v17, 0xc

    add-int/2addr v1, v7

    mul-int/lit8 v1, v1, 0x4

    const v2, 0x125d80

    add-int/2addr v1, v2

    .line 255
    if-eqz v7, :cond_7

    add-int/lit8 v2, v1, 0x2

    invoke-static {v13, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v2

    if-nez v2, :cond_7

    move/from16 v23, v7

    move v14, v9

    move v15, v10

    goto/16 :goto_6

    .line 256
    :cond_7
    invoke-static {v13, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->tileWord(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v2

    .line 257
    if-nez v7, :cond_9

    and-int/lit8 v3, v16, 0x7

    mul-int/lit8 v3, v3, 0x4

    const v4, 0x125f60

    add-int/2addr v3, v4

    add-int/lit8 v4, v3, 0x2

    invoke-static {v13, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v4

    if-nez v4, :cond_8

    move/from16 v23, v7

    move v14, v9

    move v15, v10

    goto/16 :goto_6

    :cond_8
    invoke-static {v13, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->tileWord(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v3

    or-int/2addr v2, v3

    :cond_9
    move v5, v2

    .line 258
    invoke-virtual {v13, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->byteAt(I)I

    move-result v2

    int-to-byte v2, v2

    add-int v2, v19, v2

    and-int/lit16 v2, v2, 0x7ff

    ushr-int/2addr v2, v14

    add-int/lit8 v2, v2, -0x20

    int-to-short v4, v2

    .line 259
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v13, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->byteAt(I)I

    move-result v1

    int-to-byte v1, v1

    add-int v1, v20, v1

    and-int/lit16 v1, v1, 0x7ff

    ushr-int/2addr v1, v14

    add-int/lit8 v1, v1, -0x18

    if-nez v7, :cond_a

    and-int/lit8 v2, v16, 0x8

    if-eqz v2, :cond_a

    move v2, v8

    goto :goto_4

    :cond_a
    const/4 v2, 0x0

    :goto_4
    add-int/2addr v1, v2

    add-int/2addr v1, v14

    int-to-short v3, v1

    .line 260
    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->priority(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;I)I

    move-result v21

    invoke-static {v12, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u16([BI)I

    move-result v6

    mul-int/lit8 v1, v6, 0x4

    const v2, 0x129758

    add-int/2addr v1, v2

    invoke-static {v13, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u32(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v1

    .line 261
    const v2, 0x8036dc1

    if-eq v1, v2, :cond_c

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->priorityOverride:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$PriorityOverride;

    if-eqz v1, :cond_b

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->priorityOverride:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$PriorityOverride;

    const/4 v2, 0x1

    move/from16 v22, v3

    move v3, v6

    move/from16 v23, v4

    move v4, v7

    move/from16 v24, v5

    move/from16 v5, v21

    move-object v6, v12

    invoke-interface/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$PriorityOverride;->apply(ZIII[B)I

    move-result v1

    move/from16 v21, v1

    goto :goto_5

    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Native special priority override"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    move/from16 v22, v3

    move/from16 v23, v4

    move/from16 v24, v5

    .line 262
    :goto_5
    rsub-int v6, v7, 0x200

    const/4 v2, 0x0

    move-object v1, v11

    move v3, v7

    move/from16 v4, v23

    move/from16 v5, v22

    move/from16 v22, v6

    move/from16 v6, v24

    move/from16 v23, v7

    move/from16 v7, v21

    move v15, v8

    move/from16 v8, v22

    move v14, v9

    move/from16 v9, v17

    move v15, v10

    move/from16 v10, p1

    invoke-static/range {v1 .. v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->emit(Ljava/util/List;IIIIIIIIZ)V

    .line 253
    :goto_6
    add-int/lit8 v7, v23, 0x1

    move v9, v14

    move v10, v15

    const/4 v8, 0x2

    const/4 v14, 0x1

    goto/16 :goto_3

    .line 264
    :cond_d
    move v14, v9

    move v15, v10

    const/16 v1, 0x137c

    invoke-static {v12, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u16([BI)I

    move-result v10

    const/16 v1, 0x137e

    invoke-static {v12, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u16([BI)I

    move-result v9

    const/16 v1, 0x8e6

    invoke-static {v12, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u16([BI)I

    move-result v8

    .line 265
    ushr-int/lit8 v1, v10, 0x3

    invoke-static {v12, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u16([BI)I

    move-result v2

    add-int/lit8 v2, v2, -0x10

    sub-int/2addr v1, v2

    and-int v15, v1, v18

    ushr-int/lit8 v1, v9, 0x3

    invoke-static {v12, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u16([BI)I

    move-result v2

    add-int/lit8 v2, v2, -0x18

    sub-int/2addr v1, v2

    and-int v14, v1, v18

    .line 266
    const/4 v7, 0x0

    :goto_7
    const/4 v5, 0x2

    if-ge v7, v5, :cond_16

    .line 267
    mul-int/lit8 v1, v7, 0x4

    const v2, 0x125f74

    add-int/2addr v1, v2

    .line 268
    invoke-virtual {v13, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->byteAt(I)I

    move-result v2

    int-to-byte v2, v2

    add-int/2addr v2, v15

    and-int/lit16 v2, v2, 0x7ff

    const/4 v3, 0x1

    ushr-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x20

    int-to-short v4, v2

    .line 269
    add-int/lit8 v2, v1, 0x1

    invoke-static {v13, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v2

    add-int/2addr v2, v14

    and-int/lit16 v2, v2, 0x7ff

    .line 270
    const/16 v3, 0x1df

    if-gt v2, v3, :cond_e

    ushr-int/lit8 v2, v2, 0x1

    add-int/lit8 v2, v2, -0x18

    goto :goto_8

    :cond_e
    const/16 v2, 0xe8

    :goto_8
    const/16 v16, 0x1

    add-int/lit8 v2, v2, 0x1

    int-to-short v3, v2

    .line 271
    invoke-static {v13, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->tileWord(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v1

    const/16 v2, 0x7f4

    invoke-static {v12, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u16([BI)I

    move-result v2

    .line 272
    const/16 v5, 0x87a

    invoke-static {v12, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8([BI)I

    move-result v5

    const/16 v6, 0x109

    if-eqz v5, :cond_14

    .line 273
    const/16 v5, 0xd4

    if-eq v2, v5, :cond_13

    const/16 v5, 0x129

    if-eq v2, v5, :cond_13

    const/16 v5, 0x146

    if-ne v2, v5, :cond_f

    const/16 v5, 0x27ff

    if-gt v9, v5, :cond_13

    :cond_f
    const/16 v5, 0x105

    if-ne v2, v5, :cond_10

    const/16 v5, 0x475

    if-ne v8, v5, :cond_10

    const/16 v5, 0x1500

    if-ne v10, v5, :cond_10

    const/16 v5, 0x18ff

    if-gt v9, v5, :cond_13

    :cond_10
    if-ne v2, v6, :cond_11

    const/16 v5, 0x43a

    if-ne v8, v5, :cond_11

    const/16 v5, 0x2300

    if-ne v10, v5, :cond_11

    const/16 v5, 0x17ff

    if-gt v9, v5, :cond_13

    :cond_11
    const/16 v5, 0x16c

    if-ne v2, v5, :cond_12

    const/16 v2, 0xbe

    if-ne v8, v2, :cond_12

    const/16 v2, 0x1300

    if-ne v10, v2, :cond_12

    const/16 v2, 0x2000

    if-le v9, v2, :cond_12

    goto :goto_9

    :cond_12
    const/4 v2, 0x0

    goto :goto_a

    :cond_13
    :goto_9
    move/from16 v2, v16

    .line 277
    :goto_a
    if-eqz v2, :cond_14

    or-int/lit16 v1, v1, 0x3000

    move v5, v1

    goto :goto_b

    .line 279
    :cond_14
    move v5, v1

    :goto_b
    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->priority(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;I)I

    move-result v1

    .line 280
    const/16 v2, 0x1010

    invoke-static {v12, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u16([BI)I

    move-result v0

    if-ne v0, v6, :cond_15

    const/16 v0, 0x50

    if-eq v8, v0, :cond_15

    const/4 v0, 0x0

    goto :goto_c

    .line 281
    :cond_15
    move v0, v1

    :goto_c
    add-int/lit8 v6, v7, 0xc

    rsub-int v1, v7, 0x182

    const/16 v18, 0x1

    move/from16 v19, v1

    move-object v1, v11

    move/from16 v20, v2

    move/from16 v2, v18

    move/from16 v18, v3

    move v3, v6

    move v6, v5

    const/16 v22, 0x2

    move/from16 v5, v18

    move/from16 v18, v20

    move/from16 v20, v7

    move v7, v0

    move v0, v8

    move/from16 v8, v19

    move/from16 v19, v9

    move/from16 v9, v17

    move/from16 v23, v10

    move/from16 v10, p1

    invoke-static/range {v1 .. v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->emit(Ljava/util/List;IIIIIIIIZ)V

    .line 266
    add-int/lit8 v7, v20, 0x1

    move v8, v0

    move/from16 v6, v18

    move/from16 v9, v19

    move/from16 v10, v23

    move-object/from16 v0, p0

    goto/16 :goto_7

    .line 283
    :cond_16
    return-object v11

    .line 243
    :cond_17
    :goto_d
    return-object v11
.end method

.method private static priority(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;I)I
    .locals 2

    .line 234
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->rom:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->style:I

    mul-int/lit8 p0, p0, 0x4

    const v1, 0x11dee6

    add-int/2addr p0, v1

    const/16 v1, 0x3000

    and-int/2addr p1, v1

    if-ne p1, v1, :cond_0

    const/4 p1, 0x2

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    add-int/2addr p0, p1

    invoke-static {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result p0

    return p0
.end method

.method private static tileWord(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I
    .locals 2

    .line 233
    add-int/lit8 v0, p1, 0x2

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result v0

    and-int/lit16 v1, v0, 0xf0

    and-int/lit8 v0, v0, 0xf

    shl-int/lit8 v0, v0, 0x1

    add-int/2addr v1, v0

    add-int/lit8 p1, p1, 0x3

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v1

    return p0
.end method

.method private static u16([BI)I
    .locals 1

    .line 231
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u8([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static u32(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I
    .locals 0

    .line 229
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->word(I)I

    move-result p0

    return p0
.end method

.method private static u32([BI)I
    .locals 1

    .line 232
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u16([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->u16([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method private static u8(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;I)I
    .locals 0

    .line 228
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->byteAt(I)I

    move-result p0

    return p0
.end method

.method private static u8([BI)I
    .locals 0

    .line 230
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method
