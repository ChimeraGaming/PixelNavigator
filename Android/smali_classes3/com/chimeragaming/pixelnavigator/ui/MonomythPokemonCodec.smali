.class public final Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;
.super Ljava/lang/Object;
.source "MonomythPokemonCodec.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;
    }
.end annotation


# static fields
.field private static final BLOCKS:[[I

.field private static final SHINY_LOCKED:[I


# direct methods
.method static constructor <clinit>()V
    .locals 28

    .line 9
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

    filled-new-array {v0, v3, v1, v2}, [I

    move-result-object v7

    filled-new-array {v0, v2, v3, v1}, [I

    move-result-object v8

    filled-new-array {v0, v3, v2, v1}, [I

    move-result-object v9

    filled-new-array {v1, v0, v2, v3}, [I

    move-result-object v10

    filled-new-array {v1, v0, v3, v2}, [I

    move-result-object v11

    filled-new-array {v2, v0, v1, v3}, [I

    move-result-object v12

    filled-new-array {v3, v0, v1, v2}, [I

    move-result-object v13

    filled-new-array {v2, v0, v3, v1}, [I

    move-result-object v14

    filled-new-array {v3, v0, v2, v1}, [I

    move-result-object v15

    filled-new-array {v1, v2, v0, v3}, [I

    move-result-object v16

    filled-new-array {v1, v3, v0, v2}, [I

    move-result-object v17

    filled-new-array {v2, v1, v0, v3}, [I

    move-result-object v18

    filled-new-array {v3, v1, v0, v2}, [I

    move-result-object v19

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v20

    filled-new-array {v3, v2, v0, v1}, [I

    move-result-object v21

    filled-new-array {v1, v2, v3, v0}, [I

    move-result-object v22

    filled-new-array {v1, v3, v2, v0}, [I

    move-result-object v23

    filled-new-array {v2, v1, v3, v0}, [I

    move-result-object v24

    filled-new-array {v3, v1, v2, v0}, [I

    move-result-object v25

    filled-new-array {v2, v3, v1, v0}, [I

    move-result-object v26

    filled-new-array {v3, v2, v1, v0}, [I

    move-result-object v27

    filled-new-array/range {v4 .. v27}, [[I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->BLOCKS:[[I

    .line 23
    const/16 v0, 0x13

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->SHINY_LOCKED:[I

    return-void

    :array_0
    .array-data 4
        0x137
        0x12c
        0x56
        0x189
        0x183
        0x185
        0x186
        0x187
        0x184
        0x188
        0x129
        0x12a
        0x128
        0x12b
        0x17c
        0x18a
        0x182
        0x18d
        0x18e
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000([BI)I
    .locals 0

    .line 7
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->half([BI)I

    move-result p0

    return p0
.end method

.method static synthetic access$100([BI)J
    .locals 0

    .line 7
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->word([BI)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$200([BI)I
    .locals 0

    .line 7
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->u([BI)I

    move-result p0

    return p0
.end method

.method public static decode([B)Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;
    .locals 17

    .line 40
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    array-length v2, v0

    const/16 v3, 0x64

    if-ne v2, v3, :cond_7

    const/16 v2, 0x13

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->u([BI)I

    move-result v2

    const/4 v4, 0x1

    and-int/2addr v2, v4

    if-eqz v2, :cond_0

    goto/16 :goto_4

    .line 41
    :cond_0
    const/16 v2, 0x30

    new-array v5, v2, [B

    new-array v6, v2, [B

    .line 42
    const/4 v7, 0x0

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->word([BI)J

    move-result-wide v8

    const/4 v10, 0x4

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->word([BI)J

    move-result-wide v11

    invoke-static {v8, v9, v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->nativeKey(JJ)I

    move-result v8

    .line 43
    move v9, v7

    move v11, v9

    :goto_0
    const v12, 0xffff

    if-ge v9, v2, :cond_2

    add-int/lit8 v13, v9, 0x20

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->word([BI)J

    move-result-wide v13

    long-to-int v13, v13

    xor-int/2addr v13, v8

    .line 44
    move v14, v7

    :goto_1
    if-ge v14, v10, :cond_1

    add-int v15, v9, v14

    mul-int/lit8 v16, v14, 0x8

    ushr-int v2, v13, v16

    int-to-byte v2, v2

    aput-byte v2, v5, v15

    add-int/lit8 v14, v14, 0x1

    const/16 v2, 0x30

    goto :goto_1

    :cond_1
    and-int v2, v13, v12

    ushr-int/lit8 v12, v13, 0x10

    add-int/2addr v2, v12

    add-int/2addr v11, v2

    .line 43
    add-int/lit8 v9, v9, 0x4

    const/16 v2, 0x30

    goto :goto_0

    .line 45
    :cond_2
    and-int v2, v11, v12

    const/16 v8, 0x1c

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->half([BI)I

    move-result v8

    if-eq v2, v8, :cond_3

    return-object v1

    .line 46
    :cond_3
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->BLOCKS:[[I

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->word([BI)J

    move-result-wide v8

    const-wide/16 v11, 0x18

    rem-long/2addr v8, v11

    long-to-int v8, v8

    aget-object v2, v2, v8

    .line 47
    move v8, v7

    :goto_2
    if-ge v8, v10, :cond_4

    aget v9, v2, v8

    const/16 v11, 0xc

    mul-int/2addr v9, v11

    mul-int/lit8 v12, v8, 0xc

    invoke-static {v5, v9, v6, v12, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 48
    :cond_4
    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->half([BI)I

    move-result v2

    const/16 v5, 0x54

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->u([BI)I

    move-result v5

    const/16 v7, 0x56

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->half([BI)I

    move-result v7

    const/16 v8, 0x58

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->half([BI)I

    move-result v8

    .line 49
    if-lt v2, v4, :cond_6

    const/16 v9, 0x194

    if-gt v2, v9, :cond_6

    if-lt v5, v4, :cond_6

    if-gt v5, v3, :cond_6

    if-lt v8, v4, :cond_6

    if-le v7, v8, :cond_5

    goto :goto_3

    .line 50
    :cond_5
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;

    invoke-direct {v1, v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;-><init>([B[B)V

    return-object v1

    .line 49
    :cond_6
    :goto_3
    return-object v1

    .line 40
    :cond_7
    :goto_4
    return-object v1
.end method

.method public static details([BI)Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;
    .locals 10

    .line 63
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->decode([B)Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;

    move-result-object p0

    if-eqz p0, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->species:I

    if-eq v0, p1, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->secure:[B

    .line 64
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;-><init>()V

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->personality:J

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->personality:J

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->otId:J

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->otId:J

    .line 65
    const/4 v1, 0x2

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->half([BI)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->heldItem:I

    const/4 v1, 0x4

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->word([BI)J

    move-result-wide v2

    long-to-int v2, v2

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->experience:I

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->personality:J

    const-wide/16 v4, 0x19

    rem-long/2addr v2, v4

    long-to-int v2, v2

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->nature:I

    const/16 v2, 0x9

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->u([BI)I

    move-result v2

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->friendship:I

    .line 66
    const/16 v2, 0x8

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->u([BI)I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_1

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->moves:[I

    mul-int/lit8 v6, v4, 0x2

    add-int/lit8 v7, v6, 0xc

    invoke-static {p1, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->half([BI)I

    move-result v7

    aput v7, v5, v4

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->pp:[I

    add-int/lit8 v7, v4, 0x14

    invoke-static {p1, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->u([BI)I

    move-result v7

    aput v7, v5, v4

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->ppUps:[I

    ushr-int v6, v2, v6

    and-int/lit8 v6, v6, 0x3

    aput v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 67
    :cond_1
    const/16 v2, 0x28

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->word([BI)J

    move-result-wide v4

    :goto_1
    const/4 v2, 0x6

    if-ge v3, v2, :cond_2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->ivs:[I

    mul-int/lit8 v6, v3, 0x5

    ushr-long v6, v4, v6

    const-wide/16 v8, 0x1f

    and-long/2addr v6, v8

    long-to-int v6, v6

    aput v6, v2, v3

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->evs:[I

    add-int/lit8 v6, v3, 0x18

    invoke-static {p1, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->u([BI)I

    move-result v6

    aput v6, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 68
    :cond_2
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->coat:I

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->nativeCoat:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->extra:I

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->nativeExtra:I

    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->egg:Z

    iput-boolean p0, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->egg:Z

    const/16 p0, 0x2f

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->u([BI)I

    move-result p0

    ushr-int/2addr p0, v1

    and-int/lit8 p0, p0, 0x3

    iput p0, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->abilitySlot:I

    const/16 p0, 0x25

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->u([BI)I

    move-result p0

    iput p0, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->metLocation:I

    const/16 p0, 0x26

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->half([BI)I

    move-result v1

    and-int/lit8 v1, v1, 0x7f

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->metLevel:I

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->half([BI)I

    move-result p0

    ushr-int/lit8 p0, p0, 0xf

    and-int/lit8 p0, p0, 0x1

    iput p0, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->otGender:I

    .line 70
    const/16 p0, 0xa

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->u([BI)I

    move-result p0

    and-int/lit8 p0, p0, 0x1f

    iput p0, v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->ball:I

    return-object v0

    .line 63
    :cond_3
    :goto_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static encode([B[B)[B
    .locals 10

    .line 53
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->decode([B)Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;

    move-result-object v0

    if-eqz v0, :cond_4

    if-eqz p1, :cond_4

    array-length v1, p1

    const/16 v2, 0x30

    if-ne v1, v2, :cond_4

    .line 54
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    new-array v1, v2, [B

    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->personality:J

    iget-wide v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->otId:J

    invoke-static {v3, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->nativeKey(JJ)I

    move-result v3

    .line 55
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->BLOCKS:[[I

    iget-wide v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->personality:J

    const-wide/16 v7, 0x18

    rem-long/2addr v5, v7

    long-to-int v0, v5

    aget-object v0, v4, v0

    .line 56
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/4 v6, 0x4

    if-ge v5, v6, :cond_0

    mul-int/lit8 v6, v5, 0xc

    aget v7, v0, v5

    const/16 v8, 0xc

    mul-int/2addr v7, v8

    invoke-static {p1, v6, v1, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 57
    :cond_0
    move p1, v4

    move v0, p1

    :goto_1
    if-ge p1, v2, :cond_2

    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->word([BI)J

    move-result-wide v7

    long-to-int v5, v7

    const v7, 0xffff

    and-int/2addr v7, v5

    ushr-int/lit8 v8, v5, 0x10

    add-int/2addr v7, v8

    add-int/2addr v0, v7

    xor-int/2addr v5, v3

    move v7, v4

    :goto_2
    if-ge v7, v6, :cond_1

    add-int/lit8 v8, p1, 0x20

    add-int/2addr v8, v7

    mul-int/lit8 v9, v7, 0x8

    ushr-int v9, v5, v9

    int-to-byte v9, v9

    aput-byte v9, p0, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 p1, p1, 0x4

    goto :goto_1

    .line 58
    :cond_2
    const/16 p1, 0x1c

    int-to-byte v1, v0

    aput-byte v1, p0, p1

    ushr-int/lit8 p1, v0, 0x8

    int-to-byte p1, p1

    const/16 v0, 0x1d

    aput-byte p1, p0, v0

    .line 59
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->decode([B)Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;

    move-result-object p1

    if-eqz p1, :cond_3

    return-object p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid native Pokemon update."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 53
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid native Pokemon record."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static half([BI)I
    .locals 1

    .line 81
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method public static inspect([B)Ljava/lang/Object;
    .locals 7

    .line 73
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->decode([B)Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 74
    :cond_0
    :try_start_0
    const-string v2, "com.chimeragaming.pixelnavigator.games.gba.Gen3PartyReader$PartyPokemon"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 75
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 76
    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->species:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->shiny:Z

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 77
    const-string v4, "nickname"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const-string v5, "egg"

    invoke-virtual {v2, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->nickname([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v3, v6}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->egg:Z

    invoke-virtual {v5, v3, v0}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    const-string v0, "nativeRecord"

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v3, p0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    .line 78
    :catch_0
    move-exception p0

    return-object v1
.end method

.method public static isShiny(JJII)Z
    .locals 9

    .line 26
    const/4 v0, 0x0

    const/16 v1, 0xf

    if-ne p5, v1, :cond_0

    return v0

    .line 27
    :cond_0
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->SHINY_LOCKED:[I

    array-length v3, v2

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_2

    aget v5, v2, v4

    if-ne p4, v5, :cond_1

    return v0

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 28
    :cond_2
    const/16 p4, 0x8

    ushr-long v2, p2, p4

    xor-long/2addr v2, p2

    const/16 v4, 0x10

    ushr-long v5, p2, v4

    xor-long/2addr v2, v5

    const/16 v7, 0x18

    ushr-long v7, p2, v7

    xor-long/2addr v2, v7

    long-to-int v2, v2

    and-int/2addr v2, v1

    .line 29
    const/4 v3, 0x1

    if-nez v2, :cond_3

    move v2, v3

    goto :goto_1

    :cond_3
    if-ne v2, v1, :cond_4

    const/16 v2, 0xe

    .line 30
    :cond_4
    :goto_1
    ushr-long v7, p0, v4

    xor-long/2addr p0, v7

    xor-long/2addr p0, p2

    xor-long/2addr p0, v5

    long-to-int p0, p0

    const p1, 0xffff

    and-int/2addr p0, p1

    .line 31
    if-lt p0, p4, :cond_5

    if-ne p5, v2, :cond_6

    :cond_5
    move v0, v3

    :cond_6
    return v0
.end method

.method public static nativeKey(JJ)I
    .locals 1

    .line 35
    long-to-int p0, p0

    long-to-int p1, p2

    .line 36
    xor-int/lit16 p2, p0, 0x690

    const/4 p3, 0x7

    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->ror(II)I

    move-result p2

    add-int/2addr p2, p1

    const/16 p3, 0xb

    invoke-static {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->ror(II)I

    move-result p3

    add-int/2addr p2, p3

    .line 37
    const/high16 p3, 0x5a000000

    xor-int/2addr p3, p1

    const/16 v0, 0xd

    invoke-static {p2, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->ror(II)I

    move-result p2

    xor-int/2addr p2, p3

    const/16 p3, 0x11

    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->ror(II)I

    move-result p2

    add-int/2addr p0, p2

    const/4 p2, 0x5

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->ror(II)I

    move-result p1

    xor-int/2addr p0, p1

    return p0
.end method

.method private static ror(II)I
    .locals 0

    .line 33
    invoke-static {p0, p1}, Ljava/lang/Integer;->rotateRight(II)I

    move-result p0

    return p0
.end method

.method public static shinyCoat(J)I
    .locals 4

    .line 61
    const/16 v0, 0x8

    ushr-long v0, p0, v0

    xor-long/2addr v0, p0

    const/16 v2, 0x10

    ushr-long v2, p0, v2

    xor-long/2addr v0, v2

    const/16 v2, 0x18

    ushr-long/2addr p0, v2

    xor-long/2addr p0, v0

    long-to-int p0, p0

    const/16 p1, 0xf

    and-int/2addr p0, p1

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    if-ne p0, p1, :cond_1

    const/16 p0, 0xe

    :cond_1
    :goto_0
    return p0
.end method

.method private static u([BI)I
    .locals 0

    .line 80
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private static word([BI)J
    .locals 4

    .line 82
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->half([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->half([BI)I

    move-result p0

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method
