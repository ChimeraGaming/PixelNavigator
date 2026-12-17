.class public final Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;
.super Ljava/lang/Object;
.source "MightMagicState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;
    }
.end annotation


# static fields
.field static final BANK:[I

.field static final NAMES:[Ljava/lang/String;

.field static final OFFSET:[I


# instance fields
.field final addresses:[J

.field final client:Ljava/lang/Object;

.field final ranges:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final read:Ljava/lang/reflect/Method;

.field final sizes:[I

.field public volatile status:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 56

    .line 7
    const/16 v0, 0x37

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->BANK:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->OFFSET:[I

    .line 8
    const-string v54, "ASTRAL"

    const-string v55, "SOUL MAZE"

    const-string v1, "SORPIGAL"

    const-string v2, "PORTSMITH"

    const-string v3, "ALGARY"

    const-string v4, "DUSK"

    const-string v5, "ERLIQUIN"

    const-string v6, "CSORPIGAL"

    const-string v7, "NBARIER"

    const-string v8, "CPORTSMITH"

    const-string v9, "CERLIQUIN"

    const-string v10, "CAVE DUSK"

    const-string v11, "KORIN BLUFFS"

    const-string v12, "VOLCANO"

    const-string v13, "HAWKSEYE"

    const-string v14, "WHITE WOLF"

    const-string v15, "B  A1"

    const-string v16, "B  A2"

    const-string v17, "B  A3"

    const-string v18, "B  A4"

    const-string v19, "B  B1"

    const-string v20, "B  B2"

    const-string v21, "B  B3"

    const-string v22, "B  B4"

    const-string v23, "B  C1"

    const-string v24, "B  C2"

    const-string v25, "B  C3"

    const-string v26, "B  C4"

    const-string v27, "B  D1"

    const-string v28, "B  D2"

    const-string v29, "B  D3"

    const-string v30, "B  D4"

    const-string v31, "B  E1"

    const-string v32, "B  E2"

    const-string v33, "B  E3"

    const-string v34, "B  E4"

    const-string v35, "DOOM"

    const-string v36, "CASTLE WW"

    const-string v37, "ALAMAR"

    const-string v38, "CASTLE BN"

    const-string v39, "CASTLE BS"

    const-string v40, "DRAGADUNE"

    const-string v41, "DRAGA B1"

    const-string v42, "DRAGA B2"

    const-string v43, "DRAGA B3"

    const-string v44, "ENCHANT B1"

    const-string v45, "ENCHANT B2"

    const-string v46, "QUIV B1"

    const-string v47, "QUIV B2"

    const-string v48, "RAVEN B1"

    const-string v49, "RAVEN B2"

    const-string v50, "PPEEK1"

    const-string v51, "PPEEK2"

    const-string v52, "PPEEK3"

    const-string v53, "PPEEK4"

    filled-new-array/range {v1 .. v55}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->NAMES:[Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 4
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x19
        0x1a
        0x1a
        0x1a
        0x1a
        0x1a
        0x1a
        0x1a
        0x1a
        0x1a
        0x1a
        0x1a
        0x1a
        0x1a
        0x1a
        0x1a
        0x1a
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1b
        0x1c
        0x1c
        0x1c
        0x1c
        0x1c
        0x1c
        0x1c
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->ranges:Ljava/util/List;

    const/16 v0, 0x1e

    new-array v1, v0, [J

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    const-string v0, "Waiting for Might & Magic"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->status:Ljava/lang/String;

    .line 22
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->client:Ljava/lang/Object;

    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v1, Ljava/util/List;

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "readBatch"

    invoke-virtual {p1, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->read:Ljava/lang/reflect/Method;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    const-wide/16 v1, 0x9d

    const/4 v3, 0x0

    aput-wide v1, p1, v3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    const-wide/16 v1, 0x61bc

    const/4 v4, 0x1

    aput-wide v1, p1, v4

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    const-wide/16 v1, 0x618e

    const/4 v5, 0x2

    aput-wide v1, p1, v5

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    const-wide/16 v1, 0x206

    const/4 v6, 0x3

    aput-wide v1, p1, v6

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    const-wide/16 v1, 0x6200

    const/4 v7, 0x4

    aput-wide v1, p1, v7

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    const-wide/16 v1, 0x6300

    const/4 v8, 0x5

    aput-wide v1, p1, v8

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    const/16 v1, 0x10

    aput v1, p1, v3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    aput v5, p1, v4

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    aput v6, v2, v6

    aput v6, p1, v5

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    const/16 v6, 0x100

    aput v6, v2, v8

    aput v6, p1, v7

    const/4 p1, 0x6

    :goto_0
    const/16 v2, 0x17

    if-ge p1, v2, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    add-int/lit8 v7, p1, -0x6

    mul-int/2addr v7, v6

    add-int/lit16 v7, v7, 0x6f00

    int-to-long v7, v7

    aput-wide v7, v2, p1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    aput v6, v2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    const-wide/16 v6, 0x9c

    aput-wide v6, p1, v2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    const/16 v6, 0x11

    aput v6, p1, v2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    const-wide/16 v6, 0x207

    const/16 v2, 0x18

    aput-wide v6, p1, v2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    aput v5, p1, v2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    const-wide/16 v5, 0xb5

    const/16 v2, 0x19

    aput-wide v5, p1, v2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    const/16 v5, 0x1f

    aput v5, p1, v2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    const-wide/16 v5, 0x3f0

    const/16 v2, 0x1a

    aput-wide v5, p1, v2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    aput v1, p1, v2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    const-wide/16 v1, 0x400

    const/16 v5, 0x1b

    aput-wide v1, p1, v5

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    const/16 v1, 0x20

    aput v1, p1, v5

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    const-wide/16 v1, 0x6189

    const/16 v5, 0x1c

    aput-wide v1, p1, v5

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    aput v4, p1, v5

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    const-wide/16 v1, 0x376

    const/16 v5, 0x1d

    aput-wide v1, p1, v5

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    aput v4, p1, v5

    :goto_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    array-length p1, p1

    if-ge v3, p1, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->ranges:Ljava/util/List;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    aget-wide v4, v1, v3

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    aget v2, v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method static battleValues([B[B)[B
    .locals 3

    .line 30
    const/16 v0, 0x30

    new-array v0, v0, [B

    const/4 v1, 0x0

    const/16 v2, 0x10

    invoke-static {p0, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 p0, 0x20

    invoke-static {p1, v1, v0, v2, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method static create([B[B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;
    .locals 16

    .line 31
    move-object/from16 v0, p0

    move-object/from16 v9, p4

    const/4 v1, 0x0

    aget-byte v2, v0, v1

    and-int/lit16 v2, v2, 0xff

    const/4 v3, 0x1

    aget-byte v4, v0, v3

    and-int/lit16 v4, v4, 0xff

    const/4 v5, 0x2

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    const/4 v6, 0x3

    aget-byte v7, v0, v6

    and-int/lit16 v7, v7, 0xff

    const/4 v8, 0x4

    aget-byte v8, v0, v8

    and-int/lit16 v8, v8, 0xff

    const/4 v10, 0x5

    aget-byte v11, v0, v10

    and-int/lit16 v11, v11, 0xff

    const/16 v12, 0x9

    aget-byte v12, v0, v12

    and-int/lit16 v12, v12, 0xff

    const/4 v13, 0x0

    if-lt v4, v3, :cond_a

    const/16 v14, 0x37

    if-gt v4, v14, :cond_a

    const/16 v14, 0xf

    if-gt v5, v14, :cond_a

    if-gt v7, v14, :cond_a

    mul-int/lit8 v14, v7, 0x10

    add-int/2addr v14, v5

    if-ne v8, v14, :cond_a

    if-gt v11, v6, :cond_a

    if-lt v12, v3, :cond_a

    const/4 v6, 0x6

    if-gt v12, v6, :cond_a

    if-eqz v2, :cond_0

    if-eq v2, v4, :cond_0

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->isBattle(I)Z

    move-result v6

    if-nez v6, :cond_0

    goto/16 :goto_3

    :cond_0
    aget-byte v6, p1, v1

    and-int/lit16 v6, v6, 0xff

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->BANK:[I

    add-int/lit8 v14, v4, -0x1

    aget v8, v8, v14

    if-ne v6, v8, :cond_a

    aget-byte v6, p1, v3

    and-int/lit16 v6, v6, 0xff

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->OFFSET:[I

    aget v8, v8, v14

    if-eq v6, v8, :cond_1

    goto/16 :goto_3

    :cond_1
    move v6, v1

    :goto_0
    if-ge v6, v12, :cond_3

    add-int/lit8 v8, v6, 0xa

    aget-byte v8, v0, v8

    and-int/lit16 v8, v8, 0xff

    mul-int/lit16 v8, v8, 0x80

    add-int/lit8 v8, v8, 0x3c

    move-object/from16 v14, p3

    array-length v15, v14

    if-lt v8, v15, :cond_2

    return-object v13

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_3
    move-object/from16 v14, p3

    move v6, v1

    move v8, v6

    :goto_1
    const/16 v15, 0x200

    if-ge v6, v15, :cond_5

    aget-byte v15, p2, v6

    if-eqz v15, :cond_4

    move v8, v3

    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_5
    if-nez v8, :cond_6

    return-object v13

    :cond_6
    array-length v6, v9

    move v8, v1

    :goto_2
    if-ge v8, v6, :cond_8

    aget-byte v15, v9, v8

    and-int/lit16 v15, v15, 0xff

    if-le v15, v10, :cond_7

    return-object v13

    :cond_7
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_8
    aget-byte v3, p5, v3

    and-int/lit16 v3, v3, 0xff

    const/16 v6, 0x1d

    if-ne v3, v6, :cond_9

    aget-byte v1, p5, v1

    and-int/lit16 v1, v1, 0xff

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces;->scriptBank(I)I

    move-result v3

    if-ne v1, v3, :cond_9

    rsub-int/lit8 v1, v11, 0x3

    move v11, v1

    :cond_9
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    add-int/lit8 v1, v12, 0xa

    const/16 v3, 0xa

    invoke-static {v0, v3, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->isBattle(I)Z

    move-result v10

    move-object v0, v13

    move v1, v4

    move v2, v5

    move v3, v7

    move v4, v11

    move v5, v12

    move-object/from16 v6, p2

    move-object v7, v8

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    invoke-direct/range {v0 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;-><init>(IIIII[B[B[B[BZ)V

    :cond_a
    :goto_3
    return-object v13
.end method

.method public static decode([B[B)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;
    .locals 9

    .line 29
    if-eqz p0, :cond_2

    array-length v0, p0

    const/16 v1, 0x800

    if-ne v0, v1, :cond_2

    if-eqz p1, :cond_2

    array-length v0, p1

    const/16 v1, 0x2000

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0xad

    const/16 v2, 0x9d

    invoke-static {p0, v2, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    const/16 v0, 0x1bc

    const/16 v4, 0x1be

    invoke-static {p1, v0, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    const/16 v0, 0x200

    const/16 v5, 0x400

    invoke-static {p1, v0, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    const/16 v0, 0xf00

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    const/16 v0, 0x18e

    const/16 v1, 0x191

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    const/16 v0, 0x207

    const/16 v1, 0x209

    invoke-static {p0, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    invoke-static/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->create([B[B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    move-result-object v0

    if-eqz v0, :cond_1

    aget-byte v1, p0, v2

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0xb5

    const/16 v3, 0xd4

    invoke-static {p0, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    const/16 v3, 0x3f0

    const/16 v4, 0x420

    invoke-static {p0, v3, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    const/16 v4, 0x189

    aget-byte p1, p1, v4

    and-int/lit16 p1, p1, 0xff

    const/16 v4, 0x376

    aget-byte p0, p0, v4

    and-int/lit16 p0, p0, 0xff

    invoke-static {v1, v2, v3, p1, p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->decode(I[B[BII)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;

    move-result-object p0

    iput-object p0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;

    :cond_1
    return-object v0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public readNative()Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;
    .locals 19

    .line 24
    move-object/from16 v1, p0

    const-string v2, "Connection interrupted"

    const/4 v3, 0x0

    :try_start_0
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->read:Ljava/lang/reflect/Method;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->client:Ljava/lang/Object;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->ranges:Ljava/util/List;

    const-wide/16 v6, 0xfa

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    array-length v6, v6

    if-ge v5, v6, :cond_2

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->addresses:[J

    aget-wide v7, v6, v5

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    if-eqz v6, :cond_1

    array-length v6, v6

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->sizes:[I

    aget v7, v7, v5

    if-eq v6, v7, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->status:Ljava/lang/String;

    return-object v3

    .line 25
    :cond_2
    const-wide/16 v5, 0x9d

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    const-wide/16 v6, 0x9c

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    const/16 v9, 0x11

    const/4 v10, 0x2

    invoke-static {v8, v10, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    invoke-virtual {v5}, [B->clone()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    aget-byte v11, v5, v4

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    const/4 v7, 0x1

    aget-byte v6, v6, v7

    if-eq v11, v6, :cond_3

    const-string v0, "Updating encounter"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->status:Ljava/lang/String;

    return-object v3

    :cond_3
    aget-byte v6, v5, v7

    aget-byte v11, v8, v4

    if-eq v6, v11, :cond_4

    const-string v0, "Entering area"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->status:Ljava/lang/String;

    return-object v3

    :cond_4
    const/16 v6, 0x9

    aget-byte v11, v5, v6

    const/16 v12, 0x8

    aget-byte v12, v8, v12
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const-string v13, "Changing party"

    if-eq v11, v12, :cond_5

    :try_start_1
    iput-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->status:Ljava/lang/String;

    return-object v3

    :cond_5
    const/16 v11, 0xa

    move v12, v11

    :goto_2
    aget-byte v14, v5, v6

    and-int/lit16 v14, v14, 0xff

    add-int/2addr v14, v11

    if-ge v12, v14, :cond_7

    const/16 v14, 0x10

    if-ge v12, v14, :cond_7

    aget-byte v14, v5, v12

    add-int/lit8 v15, v12, -0x1

    aget-byte v15, v8, v15

    if-eq v14, v15, :cond_6

    iput-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->status:Ljava/lang/String;

    return-object v3

    :cond_6
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_7
    const/16 v5, 0xf

    invoke-static {v8, v4, v9, v7, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const-wide/16 v5, 0x207

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v16, v5

    check-cast v16, [B

    const-wide/16 v5, 0x206

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    aget-byte v6, v16, v4

    aget-byte v8, v5, v7

    if-ne v6, v8, :cond_d

    aget-byte v6, v16, v7

    aget-byte v5, v5, v10

    if-eq v6, v5, :cond_8

    move-object/from16 v17, v2

    goto/16 :goto_5

    .line 26
    :cond_8
    const/16 v5, 0x200

    new-array v13, v5, [B

    const/16 v5, 0x1100

    new-array v14, v5, [B

    const-wide/16 v5, 0x6200

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const/16 v6, 0x100

    invoke-static {v5, v4, v13, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const-wide/16 v7, 0x6300

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5, v4, v13, v6, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const-wide/16 v7, 0x6f00

    move-wide v10, v7

    :goto_3
    const-wide/32 v17, 0x8000

    cmp-long v5, v10, v17

    if-gez v5, :cond_9

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object/from16 v17, v2

    sub-long v2, v10, v7

    long-to-int v2, v2

    :try_start_2
    invoke-static {v5, v4, v14, v2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const-wide/16 v2, 0x100

    add-long/2addr v10, v2

    move-object/from16 v2, v17

    const/4 v3, 0x0

    goto :goto_3

    :cond_9
    move-object/from16 v17, v2

    const-wide/16 v2, 0x61bc

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, [B

    const-wide/16 v2, 0x618e

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v15, v2

    check-cast v15, [B

    move-object v11, v9

    invoke-static/range {v11 .. v16}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->create([B[B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    move-result-object v2

    aget-byte v3, v9, v4

    and-int/lit16 v3, v3, 0xff

    if-eqz v2, :cond_a

    const-wide/16 v5, 0xb5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    const-wide/16 v6, 0x3f0

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    const-wide/16 v7, 0x400

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->battleValues([B[B)[B

    move-result-object v6

    const-wide/16 v7, 0x6189

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    aget-byte v7, v7, v4

    and-int/lit16 v7, v7, 0xff

    const-wide/16 v8, 0x376

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    aget-byte v0, v0, v4

    and-int/lit16 v0, v0, 0xff

    invoke-static {v3, v5, v6, v7, v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->decode(I[B[BII)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;

    :cond_a
    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->isBattle(I)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "Battle"

    goto :goto_4

    :cond_b
    if-eqz v2, :cond_c

    const-string v0, "Live"

    goto :goto_4

    :cond_c
    const-string v0, "Waiting for gameplay"

    :goto_4
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->status:Ljava/lang/String;

    return-object v2

    .line 25
    :cond_d
    move-object/from16 v17, v2

    :goto_5
    const-string v0, "Updating scene"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->status:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const/4 v2, 0x0

    return-object v2

    .line 27
    :catch_0
    move-exception v0

    goto :goto_6

    :catch_1
    move-exception v0

    move-object/from16 v17, v2

    :goto_6
    move-object/from16 v2, v17

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2
.end method
