.class public final Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;
.super Ljava/lang/Object;
.source "GbaPokemonRecord.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;
    }
.end annotation


# static fields
.field private static final ORDERS:[[I


# direct methods
.method static constructor <clinit>()V
    .locals 28

    .line 5
    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v3, 0x3

    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v4

    filled-new-array {v0, v1, v3, v2}, [I

    move-result-object v5

    filled-new-array {v0, v2, v1, v3}, [I

    move-result-object v6

    filled-new-array {v0, v2, v3, v1}, [I

    move-result-object v7

    filled-new-array {v0, v3, v1, v2}, [I

    move-result-object v8

    filled-new-array {v0, v3, v2, v1}, [I

    move-result-object v9

    filled-new-array {v1, v0, v2, v3}, [I

    move-result-object v10

    filled-new-array {v1, v0, v3, v2}, [I

    move-result-object v11

    filled-new-array {v1, v2, v0, v3}, [I

    move-result-object v12

    filled-new-array {v1, v2, v3, v0}, [I

    move-result-object v13

    filled-new-array {v1, v3, v0, v2}, [I

    move-result-object v14

    filled-new-array {v1, v3, v2, v0}, [I

    move-result-object v15

    filled-new-array {v2, v0, v1, v3}, [I

    move-result-object v16

    filled-new-array {v2, v0, v3, v1}, [I

    move-result-object v17

    filled-new-array {v2, v1, v0, v3}, [I

    move-result-object v18

    filled-new-array {v2, v1, v3, v0}, [I

    move-result-object v19

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v20

    filled-new-array {v2, v3, v1, v0}, [I

    move-result-object v21

    filled-new-array {v3, v0, v1, v2}, [I

    move-result-object v22

    filled-new-array {v3, v0, v2, v1}, [I

    move-result-object v23

    filled-new-array {v3, v1, v0, v2}, [I

    move-result-object v24

    filled-new-array {v3, v1, v2, v0}, [I

    move-result-object v25

    filled-new-array {v3, v2, v0, v1}, [I

    move-result-object v26

    filled-new-array {v3, v2, v1, v0}, [I

    move-result-object v27

    filled-new-array/range {v4 .. v27}, [[I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->ORDERS:[[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decode([BLjava/lang/String;Ljava/lang/String;I)Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;
    .locals 25

    .line 20
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    const-string v4, "pokemon_monomyth"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->details([BI)Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;

    move-result-object v0

    return-object v0

    .line 21
    :cond_0
    const/4 v4, 0x0

    if-eqz v0, :cond_1b

    array-length v5, v0

    const/16 v6, 0x64

    if-ne v5, v6, :cond_1b

    const/4 v5, 0x1

    if-ge v3, v5, :cond_1

    goto/16 :goto_d

    .line 22
    :cond_1
    const-string v6, "EXPANSION_COMPRESSED"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_3

    .line 23
    const-string v6, "pokemon_unbound"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    const-string v6, "pokemon_odyssey"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    :cond_2
    move v6, v5

    goto :goto_0

    :cond_3
    move v6, v7

    .line 24
    :goto_0
    const-string v8, "STANDARD_ENCRYPTED"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const-string v9, "EXPANSION_ENCRYPTED"

    if-nez v8, :cond_5

    const-string v8, "CLOVER_ENCRYPTED"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    goto :goto_1

    :cond_4
    move v8, v7

    goto :goto_2

    :cond_5
    :goto_1
    move v8, v5

    .line 25
    :goto_2
    if-nez v6, :cond_6

    if-nez v8, :cond_6

    return-object v4

    .line 26
    :cond_6
    const/16 v8, 0x30

    new-array v10, v8, [B

    .line 27
    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->word([BI)J

    move-result-wide v11

    const/4 v13, 0x4

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->word([BI)J

    move-result-wide v14

    .line 28
    const/16 v5, 0x20

    if-eqz v6, :cond_7

    invoke-static {v0, v5, v10, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-wide/from16 v23, v14

    goto/16 :goto_6

    .line 30
    :cond_7
    xor-long v16, v11, v14

    .line 31
    new-array v5, v8, [B

    .line 32
    move/from16 v18, v7

    :goto_3
    if-ge v7, v8, :cond_9

    .line 33
    add-int/lit8 v8, v7, 0x20

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->word([BI)J

    move-result-wide v19

    xor-long v19, v19, v16

    .line 34
    const/4 v8, 0x0

    :goto_4
    if-ge v8, v13, :cond_8

    add-int v21, v7, v8

    mul-int/lit8 v22, v8, 0x8

    move-wide/from16 v23, v14

    ushr-long v13, v19, v22

    long-to-int v13, v13

    int-to-byte v13, v13

    aput-byte v13, v5, v21

    add-int/lit8 v8, v8, 0x1

    move-wide/from16 v14, v23

    const/4 v13, 0x4

    goto :goto_4

    .line 35
    :cond_8
    move-wide/from16 v23, v14

    const-wide/32 v13, 0xffff

    move-object v15, v5

    and-long v4, v19, v13

    long-to-int v4, v4

    const/16 v5, 0x10

    ushr-long v19, v19, v5

    and-long v13, v19, v13

    long-to-int v5, v13

    add-int/2addr v4, v5

    add-int v18, v18, v4

    .line 32
    add-int/lit8 v7, v7, 0x4

    move-object v5, v15

    move-wide/from16 v14, v23

    const/4 v4, 0x0

    const/16 v8, 0x30

    const/4 v13, 0x4

    goto :goto_3

    .line 37
    :cond_9
    move-wide/from16 v23, v14

    move-object v15, v5

    const v4, 0xffff

    and-int v4, v18, v4

    const/16 v5, 0x1c

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->half([BI)I

    move-result v5

    if-eq v4, v5, :cond_a

    const/4 v0, 0x0

    return-object v0

    .line 38
    :cond_a
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->ORDERS:[[I

    const-wide/16 v13, 0x18

    rem-long v13, v11, v13

    long-to-int v5, v13

    aget-object v4, v4, v5

    .line 39
    const/4 v5, 0x0

    :goto_5
    const/4 v7, 0x4

    if-ge v5, v7, :cond_b

    mul-int/lit8 v7, v5, 0xc

    aget v13, v4, v5

    const/16 v14, 0xc

    mul-int/2addr v13, v14

    invoke-static {v15, v7, v10, v13, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 41
    :cond_b
    :goto_6
    const/4 v4, 0x0

    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->half([BI)I

    move-result v5

    .line 42
    if-nez v6, :cond_c

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    :cond_c
    and-int/lit16 v5, v5, 0x7ff

    .line 43
    :cond_d
    if-eq v5, v3, :cond_e

    const/4 v0, 0x0

    return-object v0

    .line 44
    :cond_e
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;-><init>()V

    iput-wide v11, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->personality:J

    move-wide/from16 v13, v23

    iput-wide v13, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->otId:J

    .line 45
    const/4 v3, 0x2

    invoke-static {v10, v3}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->half([BI)I

    move-result v5

    iput v5, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->heldItem:I

    const/4 v5, 0x4

    invoke-static {v10, v5}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->word([BI)J

    move-result-wide v13

    .line 46
    const-wide/32 v16, 0x7fffffff

    cmp-long v5, v13, v16

    const-string v7, "pokemon_lazarus"

    if-lez v5, :cond_f

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f

    const/4 v0, 0x0

    return-object v0

    .line 47
    :cond_f
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_10

    const/4 v5, -0x1

    goto :goto_7

    :cond_10
    long-to-int v5, v13

    :goto_7
    iput v5, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->experience:I

    const-wide/16 v7, 0x19

    rem-long v7, v11, v7

    long-to-int v5, v7

    iput v5, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->nature:I

    const/16 v5, 0x9

    invoke-static {v10, v5}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->u([BI)I

    move-result v5

    iput v5, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->friendship:I

    .line 48
    if-eqz v6, :cond_11

    const/16 v5, 0xa

    invoke-static {v10, v5}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->u([BI)I

    move-result v5

    iput v5, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->ball:I

    .line 49
    :cond_11
    const/16 v5, 0x8

    invoke-static {v10, v5}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->u([BI)I

    move-result v5

    .line 50
    move v7, v4

    :goto_8
    const/4 v8, 0x4

    if-ge v7, v8, :cond_13

    .line 51
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->moves:[I

    mul-int/lit8 v9, v7, 0x2

    add-int/lit8 v13, v9, 0xc

    invoke-static {v10, v13}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->half([BI)I

    move-result v13

    aput v13, v8, v7

    .line 52
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->moves:[I

    aget v8, v8, v7

    if-eqz v8, :cond_12

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->pp:[I

    add-int/lit8 v13, v7, 0x14

    invoke-static {v10, v13}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->u([BI)I

    move-result v13

    aput v13, v8, v7

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->ppUps:[I

    ushr-int v9, v5, v9

    and-int/lit8 v9, v9, 0x3

    aput v9, v8, v7

    .line 50
    :cond_12
    add-int/lit8 v7, v7, 0x1

    goto :goto_8

    .line 54
    :cond_13
    const/16 v5, 0x28

    invoke-static {v10, v5}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->word([BI)J

    move-result-wide v7

    .line 55
    move v5, v4

    :goto_9
    const/4 v9, 0x6

    if-ge v5, v9, :cond_14

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->ivs:[I

    mul-int/lit8 v13, v5, 0x5

    ushr-long v13, v7, v13

    const-wide/16 v16, 0x1f

    and-long v13, v13, v16

    long-to-int v13, v13

    aput v13, v9, v5

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->evs:[I

    add-int/lit8 v13, v5, 0x18

    invoke-static {v10, v13}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->u([BI)I

    move-result v13

    aput v13, v9, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    .line 56
    :cond_14
    const-wide/32 v13, 0x40000000

    and-long/2addr v13, v7

    const-wide/16 v16, 0x0

    cmp-long v5, v13, v16

    const-string v9, "pokemon_team_rocket_edition_dragonsden"

    if-nez v5, :cond_16

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_15

    .line 57
    const/16 v5, 0x12

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->u([BI)I

    move-result v0

    const/16 v5, 0x20

    and-int/2addr v0, v5

    if-eqz v0, :cond_17

    goto :goto_a

    :cond_15
    const/16 v5, 0x13

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->u([BI)I

    move-result v0

    const/4 v5, 0x4

    and-int/2addr v0, v5

    if-eqz v0, :cond_17

    :cond_16
    :goto_a
    const/4 v4, 0x1

    :cond_17
    iput-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->egg:Z

    .line 59
    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 60
    const/16 v0, 0x2f

    invoke-static {v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->u([BI)I

    move-result v0

    and-int/lit8 v3, v0, 0x3

    goto :goto_c

    .line 61
    :cond_18
    if-eqz v6, :cond_1a

    const-wide v4, 0x80000000L

    and-long/2addr v4, v7

    cmp-long v0, v4, v16

    if-eqz v0, :cond_19

    goto :goto_c

    :cond_19
    const-wide/16 v2, 0x1

    and-long/2addr v2, v11

    goto :goto_b

    :cond_1a
    const/16 v0, 0x1f

    ushr-long v2, v7, v0

    :goto_b
    long-to-int v3, v2

    :goto_c
    iput v3, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->abilitySlot:I

    .line 62
    const/16 v0, 0x25

    invoke-static {v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->u([BI)I

    move-result v0

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->metLocation:I

    const/16 v0, 0x26

    invoke-static {v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->half([BI)I

    move-result v2

    and-int/lit8 v2, v2, 0x7f

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->metLevel:I

    invoke-static {v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->half([BI)I

    move-result v0

    ushr-int/lit8 v0, v0, 0xf

    const/4 v2, 0x1

    and-int/2addr v0, v2

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->otGender:I

    .line 63
    return-object v1

    .line 21
    :cond_1b
    :goto_d
    const/4 v0, 0x0

    return-object v0
.end method

.method private static half([BI)I
    .locals 1

    .line 66
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static u([BI)I
    .locals 0

    .line 65
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private static word([BI)J
    .locals 4

    .line 67
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->half([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->half([BI)I

    move-result p0

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method
