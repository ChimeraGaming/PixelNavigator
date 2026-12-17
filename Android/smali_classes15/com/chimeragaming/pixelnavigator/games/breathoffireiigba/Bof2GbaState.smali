.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;
.super Ljava/lang/Object;
.source "Bof2GbaState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattlePartyMember;
    }
.end annotation


# static fields
.field private static final FRESH:[B

.field private static final SOUND:[B


# instance fields
.field private anchorArea:I

.field private anchorBaseX:I

.field private anchorBaseY:I

.field private anchorFootX:I

.field private anchorFootY:I

.field private backgroundArea:I

.field private backgroundControls:J

.field private backgroundGraphics:[B

.field private volatile battle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

.field private battleReadAt:J

.field private final client:Ljava/lang/Object;

.field private dropTable:[B

.field private monsterTable:[B

.field private final pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private final poses:[B

.field private final read:Ljava/lang/reflect/Method;

.field public status:Ljava/lang/String;

.field private verified:Z

.field private verifiedAt:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 12
    const/16 v0, 0x8

    new-array v1, v0, [B

    fill-array-data v1, :array_0

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->FRESH:[B

    .line 13
    new-array v0, v0, [B

    fill-array-data v0, :array_1

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->SOUND:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x38t
        0x20t
        0x8t
        -0x80t
        -0x5ft
        0x1ct
        0x49t
        0x19t
    .end array-data

    :array_1
    .array-data 1
        0x4t
        -0x20t
        0x2dt
        -0x1bt
        0x0t
        -0x20t
        0x4ft
        -0x1ft
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 29
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;-><init>(Ljava/lang/Object;[B)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;[B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->anchorArea:I

    .line 22
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->backgroundArea:I

    .line 27
    const-string v0, "Waiting for gameplay"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->status:Ljava/lang/String;

    .line 32
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->client:Ljava/lang/Object;

    .line 33
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->poses:[B

    .line 34
    const-string p2, "kotlin.Pair"

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    const-class v0, Ljava/lang/Object;

    const-class v1, Ljava/lang/Object;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->pair:Ljava/lang/reflect/Constructor;

    .line 35
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class p2, Ljava/util/List;

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {p2, v0}, [Ljava/lang/Class;

    move-result-object p2

    const-string v0, "readBatch"

    invoke-virtual {p1, v0, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->read:Ljava/lang/reflect/Method;

    .line 36
    return-void
.end method

.method private static battleLayout([B)Z
    .locals 3

    .line 204
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v1

    .line 205
    and-int/lit8 v2, v1, 0x7

    if-nez v2, :cond_0

    const/16 v2, 0x1700

    and-int/2addr v1, v2

    if-ne v1, v2, :cond_0

    .line 206
    const/16 v1, 0x8

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0x8c

    const/16 v2, 0xc

    if-ne v1, v2, :cond_0

    .line 207
    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0x8c

    if-ne v1, v2, :cond_0

    .line 208
    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result p0

    and-int/lit16 p0, p0, 0x8c

    const/4 v1, 0x4

    if-ne p0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 205
    :goto_0
    return v0
.end method

.method private static battleName([BII)Ljava/lang/String;
    .locals 5

    .line 247
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 248
    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_4

    .line 249
    add-int v2, p1, v1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    .line 250
    if-eqz v2, :cond_4

    const/16 v3, 0x80

    if-ne v2, v3, :cond_0

    goto :goto_2

    .line 251
    :cond_0
    const/16 v3, 0x2a

    if-lt v2, v3, :cond_1

    const/16 v4, 0x43

    if-gt v2, v4, :cond_1

    add-int/lit8 v2, v2, 0x41

    sub-int/2addr v2, v3

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 252
    :cond_1
    const/16 v3, 0x48

    if-lt v2, v3, :cond_2

    const/16 v4, 0x61

    if-gt v2, v4, :cond_2

    add-int/lit8 v2, v2, 0x61

    sub-int/2addr v2, v3

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 253
    :cond_2
    const/16 v3, 0xef

    if-ne v2, v3, :cond_3

    const/16 v2, 0x2e

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 254
    :cond_3
    const/16 v2, 0x3f

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 248
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 256
    :cond_4
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static battleSpriteSize(IIZ)I
    .locals 5

    .line 318
    const/16 v0, 0x8

    if-nez p0, :cond_0

    shl-int p0, v0, p1

    return p0

    .line 319
    :cond_0
    const/4 v1, 0x1

    const/16 v2, 0x40

    const/16 v3, 0x10

    const/16 v4, 0x20

    if-ne p0, v1, :cond_2

    if-eqz p2, :cond_1

    filled-new-array {v3, v4, v4, v2}, [I

    move-result-object p0

    aget p0, p0, p1

    goto :goto_0

    .line 320
    :cond_1
    filled-new-array {v0, v0, v3, v4}, [I

    move-result-object p0

    aget p0, p0, p1

    .line 319
    :goto_0
    return p0

    .line 321
    :cond_2
    const/4 v1, 0x2

    if-ne p0, v1, :cond_4

    if-eqz p2, :cond_3

    filled-new-array {v0, v0, v3, v4}, [I

    move-result-object p0

    aget p0, p0, p1

    goto :goto_1

    .line 322
    :cond_3
    filled-new-array {v3, v4, v4, v2}, [I

    move-result-object p0

    aget p0, p0, p1

    .line 321
    :goto_1
    return p0

    .line 323
    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method private static bytes(Ljava/util/Map;JI)[B
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JI)[B"
        }
    .end annotation

    .line 43
    new-array v0, p3, [B

    .line 44
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p3, :cond_2

    .line 45
    int-to-long v3, v2

    add-long/2addr v3, p1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    sub-int v4, p3, v2

    const/16 v5, 0x4000

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 46
    if-eqz v3, :cond_1

    array-length v5, v3

    if-eq v5, v4, :cond_0

    goto :goto_1

    .line 47
    :cond_0
    invoke-static {v3, v1, v0, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 44
    add-int/lit16 v2, v2, 0x4000

    goto :goto_0

    .line 46
    :cond_1
    :goto_1
    const/4 p0, 0x0

    return-object p0

    .line 49
    :cond_2
    return-object v0
.end method

.method private static fallbackFoot(IIFF[BIIII)[I
    .locals 4

    .line 360
    const/4 v0, 0x0

    if-ne p0, p1, :cond_5

    invoke-static {p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->fieldLayout([B)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_3

    .line 361
    :cond_0
    const/16 p0, 0xc

    invoke-static {p4, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result p0

    .line 362
    and-int/lit16 p1, p0, 0x4000

    const/16 v1, 0x200

    const/16 v2, 0x100

    if-eqz p1, :cond_1

    move p1, v1

    goto :goto_0

    :cond_1
    move p1, v2

    .line 363
    :goto_0
    const v3, 0x8000

    and-int/2addr p0, v3

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    .line 364
    :goto_1
    const/16 p0, 0x18

    invoke-static {p4, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result p0

    and-int/lit16 p0, p0, 0x1ff

    add-int/2addr p5, p0

    .line 365
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p0

    sub-int/2addr p0, p7

    .line 364
    invoke-static {p5, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->unwrapNear(III)I

    move-result p0

    .line 366
    const/16 p1, 0x1a

    invoke-static {p4, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result p1

    and-int/lit16 p1, p1, 0x1ff

    add-int/2addr p6, p1

    .line 367
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p1

    sub-int/2addr p1, p8

    .line 366
    invoke-static {p6, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->unwrapNear(III)I

    move-result p1

    .line 368
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    sub-int/2addr p2, p0

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p0

    sub-int/2addr p0, p1

    .line 369
    if-ltz p2, :cond_4

    if-gt p2, v2, :cond_4

    if-ltz p0, :cond_4

    const/16 p1, 0xb0

    if-le p0, p1, :cond_3

    goto :goto_2

    .line 370
    :cond_3
    const/4 p1, -0x1

    filled-new-array {p2, p0, p1}, [I

    move-result-object p0

    return-object p0

    .line 369
    :cond_4
    :goto_2
    return-object v0

    .line 360
    :cond_5
    :goto_3
    return-object v0
.end method

.method private static fieldLayout([B)Z
    .locals 2

    .line 201
    const/16 v0, 0xc

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v0

    const/16 v1, 0x4007

    if-ne v0, v1, :cond_0

    const/16 v0, 0xe

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result p0

    const/16 v0, 0x4207

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static findPlayerFoot([B)[I
    .locals 17

    .line 445
    move-object/from16 v0, p0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x7f

    if-ge v2, v3, :cond_10

    .line 446
    mul-int/lit8 v3, v2, 0x8

    .line 447
    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v4

    add-int/lit8 v5, v3, 0x2

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v5

    add-int/lit8 v3, v3, 0x4

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v3

    .line 448
    and-int/lit16 v6, v4, 0xff

    .line 449
    and-int/lit16 v7, v5, 0x1ff

    .line 450
    const/16 v8, 0x100

    if-lt v7, v8, :cond_0

    add-int/lit16 v7, v7, -0x200

    .line 451
    :cond_0
    const/16 v9, 0x80

    const/16 v10, 0x4000

    const/16 v11, 0xa0

    const v12, 0xfc00

    const v14, 0xc000

    if-ge v6, v11, :cond_6

    and-int v15, v4, v14

    if-nez v15, :cond_6

    and-int v15, v5, v14

    if-ne v15, v10, :cond_6

    const v15, 0xffff

    and-int/2addr v15, v3

    const/16 v1, 0x800

    if-ne v15, v1, :cond_6

    .line 453
    nop

    .line 454
    const/4 v1, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_1
    if-ge v1, v9, :cond_5

    .line 455
    mul-int/lit8 v10, v1, 0x8

    .line 456
    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v9

    add-int/lit8 v11, v10, 0x2

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v11

    add-int/lit8 v10, v10, 0x4

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v10

    .line 457
    and-int/lit16 v13, v9, 0xff

    add-int/lit8 v8, v6, 0x10

    if-ne v13, v8, :cond_4

    and-int v8, v9, v14

    if-nez v8, :cond_4

    and-int v8, v11, v14

    if-nez v8, :cond_4

    and-int v8, v10, v12

    and-int v9, v3, v12

    if-eq v8, v9, :cond_1

    .line 458
    goto :goto_2

    .line 459
    :cond_1
    and-int/lit16 v8, v11, 0x1ff

    .line 460
    const/16 v9, 0x100

    if-lt v8, v9, :cond_2

    add-int/lit16 v8, v8, -0x200

    .line 461
    :cond_2
    const/4 v9, 0x1

    if-ne v8, v7, :cond_3

    and-int/lit16 v11, v10, 0x3ff

    const/16 v13, 0x40

    if-ne v11, v13, :cond_3

    move v15, v9

    .line 462
    :cond_3
    add-int/lit8 v11, v7, 0x8

    if-ne v8, v11, :cond_4

    and-int/lit16 v8, v10, 0x3ff

    const/16 v10, 0x41

    if-ne v8, v10, :cond_4

    move/from16 v16, v9

    .line 454
    :cond_4
    :goto_2
    add-int/lit8 v1, v1, 0x1

    const/16 v8, 0x100

    const/16 v9, 0x80

    const/16 v10, 0x4000

    const/16 v11, 0xa0

    goto :goto_1

    .line 464
    :cond_5
    if-eqz v15, :cond_6

    if-eqz v16, :cond_6

    const/16 v0, 0x8

    add-int/2addr v7, v0

    add-int/lit8 v6, v6, 0x18

    filled-new-array {v7, v6, v2}, [I

    move-result-object v0

    return-object v0

    .line 466
    :cond_6
    const/16 v1, 0xa0

    if-ge v6, v1, :cond_f

    and-int v1, v4, v14

    if-nez v1, :cond_f

    and-int v1, v5, v14

    if-nez v1, :cond_f

    and-int/lit16 v1, v3, 0x3ff

    const/4 v4, 0x2

    if-eq v1, v4, :cond_7

    .line 467
    goto/16 :goto_6

    .line 468
    :cond_7
    add-int/lit8 v1, v2, 0x1

    :goto_3
    add-int/lit8 v4, v2, 0x6

    const/16 v5, 0x80

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge v1, v4, :cond_f

    .line 469
    mul-int/lit8 v4, v1, 0x8

    .line 470
    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v8

    add-int/lit8 v9, v4, 0x2

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v9

    add-int/lit8 v4, v4, 0x4

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v4

    .line 471
    and-int/lit16 v10, v8, 0xff

    .line 472
    const/16 v11, 0xa0

    if-ge v10, v11, :cond_e

    sub-int v13, v10, v6

    const/16 v15, 0x8

    if-ne v13, v15, :cond_d

    and-int/2addr v8, v14

    if-nez v8, :cond_e

    and-int v8, v9, v14

    const/16 v13, 0x4000

    if-ne v8, v13, :cond_c

    and-int v8, v3, v12

    and-int/2addr v4, v12

    if-eq v8, v4, :cond_8

    .line 474
    const/16 v8, 0x100

    const/16 v9, 0x8

    goto :goto_5

    .line 475
    :cond_8
    and-int/lit16 v4, v9, 0x1ff

    .line 476
    const/16 v8, 0x100

    if-lt v4, v8, :cond_9

    add-int/lit16 v4, v4, -0x200

    .line 477
    :cond_9
    sub-int v9, v7, v4

    if-ltz v9, :cond_b

    const/4 v15, 0x7

    if-le v9, v15, :cond_a

    const/16 v9, 0x8

    goto :goto_5

    .line 478
    :cond_a
    const/16 v9, 0x8

    add-int/2addr v4, v9

    add-int/lit8 v10, v10, 0x10

    filled-new-array {v4, v10, v2}, [I

    move-result-object v0

    return-object v0

    .line 477
    :cond_b
    const/16 v9, 0x8

    goto :goto_5

    .line 472
    :cond_c
    const/16 v8, 0x100

    const/16 v9, 0x8

    goto :goto_5

    :cond_d
    move v9, v15

    const/16 v8, 0x100

    goto :goto_4

    :cond_e
    const/16 v8, 0x100

    const/16 v9, 0x8

    :goto_4
    const/16 v13, 0x4000

    .line 468
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 445
    :cond_f
    :goto_6
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 481
    :cond_10
    const/4 v0, 0x0

    return-object v0
.end method

.method private static findPlayerPoseFoot([B[B[BI)[I
    .locals 28

    .line 383
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    if-eqz v0, :cond_1c

    array-length v4, v0

    const/16 v5, 0x400

    if-lt v4, v5, :cond_1c

    if-eqz v1, :cond_1c

    array-length v4, v1

    const/16 v5, 0x6c

    if-lt v4, v5, :cond_1c

    if-eqz v2, :cond_1c

    array-length v4, v2

    const v5, 0x180fc

    if-ge v4, v5, :cond_0

    goto/16 :goto_c

    .line 385
    :cond_0
    const/16 v4, 0x2e

    aget-byte v4, v1, v4

    and-int/lit16 v4, v4, 0xff

    and-int/lit8 v5, v4, 0x3f

    const/16 v6, 0x28

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v6

    .line 386
    and-int/lit16 v7, v4, 0x80

    if-eqz v7, :cond_1

    const/high16 v7, 0x10000

    add-int/2addr v6, v7

    .line 387
    :cond_1
    and-int/lit8 v4, v4, 0x40

    if-eqz v4, :cond_2

    const v4, 0x8000

    add-int/2addr v6, v4

    .line 388
    :cond_2
    const/4 v4, 0x2

    if-lt v5, v4, :cond_1b

    const/16 v7, 0x20

    if-gt v5, v7, :cond_1b

    if-ltz v6, :cond_1b

    mul-int/lit8 v8, v5, 0x4

    add-int/2addr v8, v6

    array-length v9, v2

    if-le v8, v9, :cond_3

    const/4 v0, 0x0

    goto/16 :goto_b

    .line 389
    :cond_3
    const/16 v8, 0x30

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v8

    shr-int/lit8 v8, v8, 0xe

    and-int/lit8 v8, v8, 0x3

    .line 390
    const/16 v9, 0x37

    aget-byte v9, v1, v9

    and-int/lit8 v9, v9, 0xe

    move/from16 v10, p3

    and-int/lit16 v10, v10, 0xff

    add-int/2addr v9, v10

    and-int/lit8 v9, v9, 0xf

    const/4 v10, 0x1

    shr-int/2addr v9, v10

    .line 391
    const/16 v11, 0x1e

    invoke-static {v1, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v1

    .line 392
    add-int/lit8 v11, v6, 0x2

    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v11

    .line 393
    invoke-static {v11, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->poseTile(II)I

    move-result v12

    const/16 v13, 0x200

    and-int/2addr v11, v13

    if-eqz v11, :cond_4

    move v11, v10

    goto :goto_0

    :cond_4
    const/4 v11, 0x0

    .line 394
    :goto_0
    const/4 v15, 0x0

    :goto_1
    const/16 v3, 0x80

    if-ge v15, v3, :cond_1a

    .line 395
    mul-int/lit8 v7, v15, 0x8

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v4

    add-int/lit8 v14, v7, 0x2

    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v14

    add-int/lit8 v7, v7, 0x4

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v7

    .line 396
    and-int/lit16 v10, v4, 0x300

    if-ge v10, v13, :cond_19

    shr-int/lit8 v10, v4, 0xe

    if-ne v10, v8, :cond_19

    shr-int/lit8 v10, v14, 0xe

    if-ne v10, v11, :cond_19

    and-int/lit16 v10, v7, 0x3ff

    if-ne v10, v12, :cond_19

    shr-int/lit8 v7, v7, 0xc

    if-eq v7, v9, :cond_5

    .line 397
    move/from16 v19, v1

    move/from16 v20, v6

    move/from16 v22, v11

    move/from16 v17, v12

    move v3, v13

    move v14, v15

    const/4 v1, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x1

    const/16 v15, 0x20

    goto/16 :goto_a

    .line 398
    :cond_5
    and-int/lit16 v7, v14, 0x1ff

    and-int/lit16 v4, v4, 0xff

    .line 399
    const/16 v10, 0x100

    if-lt v7, v10, :cond_6

    add-int/lit16 v7, v7, -0x200

    .line 400
    :cond_6
    const/16 v14, 0xa0

    if-lt v4, v14, :cond_7

    add-int/lit16 v4, v4, -0x100

    .line 401
    :cond_7
    new-array v14, v5, [I

    new-array v10, v5, [I

    new-array v13, v5, [I

    .line 402
    move/from16 v17, v12

    new-array v12, v3, [Z

    const/16 v18, 0x1

    aput-boolean v18, v12, v15

    .line 403
    const/16 v18, 0x0

    aput v7, v14, v18

    aput v4, v10, v18

    aput v11, v13, v18

    .line 404
    nop

    .line 405
    const/4 v3, 0x1

    :goto_2
    if-ge v3, v5, :cond_13

    .line 406
    mul-int/lit8 v19, v3, 0x4

    add-int v19, v6, v19

    move/from16 v20, v6

    const/16 v16, 0x2

    add-int/lit8 v6, v19, 0x2

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v6

    .line 407
    invoke-static {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->poseTile(II)I

    move-result v2

    move/from16 v19, v1

    const/16 v1, 0x200

    and-int/2addr v6, v1

    if-eqz v6, :cond_8

    const/4 v1, 0x1

    goto :goto_3

    :cond_8
    const/4 v1, 0x0

    .line 408
    :goto_3
    nop

    .line 409
    const/4 v6, -0x1

    const/16 v21, 0x41

    move/from16 v22, v11

    move/from16 v11, v21

    move/from16 v21, v6

    const/4 v6, 0x0

    :goto_4
    move/from16 v23, v15

    const/16 v15, 0x80

    if-ge v6, v15, :cond_f

    .line 410
    aget-boolean v18, v12, v6

    if-eqz v18, :cond_9

    move/from16 v27, v3

    move/from16 v24, v5

    move-object/from16 v26, v10

    move-object/from16 v25, v13

    const/16 v3, 0x200

    const/16 v15, 0x20

    goto :goto_5

    .line 411
    :cond_9
    mul-int/lit8 v15, v6, 0x8

    move/from16 v24, v5

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v5

    move-object/from16 v25, v13

    add-int/lit8 v13, v15, 0x2

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v13

    add-int/lit8 v15, v15, 0x4

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v15

    .line 412
    move-object/from16 v26, v10

    and-int/lit16 v10, v5, 0x300

    move/from16 v27, v3

    const/16 v3, 0x200

    if-ge v10, v3, :cond_d

    shr-int/lit8 v10, v5, 0xe

    if-ne v10, v8, :cond_d

    shr-int/lit8 v10, v13, 0xe

    if-ne v10, v1, :cond_d

    and-int/lit16 v10, v15, 0x3ff

    if-ne v10, v2, :cond_d

    shr-int/lit8 v10, v15, 0xc

    if-eq v10, v9, :cond_a

    .line 413
    const/16 v15, 0x20

    goto :goto_5

    .line 414
    :cond_a
    and-int/lit16 v10, v13, 0x1ff

    and-int/lit16 v5, v5, 0xff

    .line 415
    const/16 v13, 0x100

    if-lt v10, v13, :cond_b

    add-int/lit16 v10, v10, -0x200

    .line 416
    :cond_b
    const/16 v13, 0xa0

    if-lt v5, v13, :cond_c

    add-int/lit16 v5, v5, -0x100

    .line 417
    :cond_c
    sub-int/2addr v10, v7

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v13

    sub-int/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v15

    add-int/2addr v13, v15

    .line 418
    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    const/16 v15, 0x20

    if-gt v10, v15, :cond_e

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-gt v5, v15, :cond_e

    if-ge v13, v11, :cond_e

    .line 419
    move/from16 v21, v6

    move v11, v13

    goto :goto_5

    .line 412
    :cond_d
    const/16 v15, 0x20

    .line 409
    :cond_e
    :goto_5
    add-int/lit8 v6, v6, 0x1

    move/from16 v15, v23

    move/from16 v5, v24

    move-object/from16 v13, v25

    move-object/from16 v10, v26

    move/from16 v3, v27

    goto/16 :goto_4

    .line 422
    :cond_f
    move/from16 v27, v3

    move/from16 v24, v5

    move-object/from16 v26, v10

    move-object/from16 v25, v13

    const/16 v3, 0x200

    const/16 v15, 0x20

    if-gez v21, :cond_10

    const/4 v1, 0x0

    goto :goto_6

    .line 423
    :cond_10
    mul-int/lit8 v2, v21, 0x8

    add-int/lit8 v5, v2, 0x2

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v5

    and-int/lit16 v5, v5, 0x1ff

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    .line 424
    const/16 v6, 0x100

    if-lt v5, v6, :cond_11

    add-int/lit16 v5, v5, -0x200

    .line 425
    :cond_11
    const/16 v6, 0xa0

    if-lt v2, v6, :cond_12

    add-int/lit16 v2, v2, -0x100

    .line 426
    :cond_12
    const/4 v10, 0x1

    aput-boolean v10, v12, v21

    aput v5, v14, v27

    aput v2, v26, v27

    aput v1, v25, v27

    .line 405
    add-int/lit8 v1, v27, 0x1

    move-object/from16 v2, p2

    move v3, v1

    move/from16 v1, v19

    move/from16 v6, v20

    move/from16 v11, v22

    move/from16 v15, v23

    move/from16 v5, v24

    move-object/from16 v13, v25

    move-object/from16 v10, v26

    goto/16 :goto_2

    :cond_13
    move/from16 v19, v1

    move/from16 v24, v5

    move/from16 v20, v6

    move-object/from16 v26, v10

    move/from16 v22, v11

    move-object/from16 v25, v13

    move/from16 v23, v15

    const/16 v3, 0x200

    const/16 v15, 0x20

    const/4 v1, 0x1

    .line 428
    :goto_6
    if-nez v1, :cond_14

    move/from16 v14, v23

    move/from16 v5, v24

    const/4 v1, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x1

    goto/16 :goto_a

    .line 429
    :cond_14
    nop

    .line 430
    const/high16 v1, -0x80000000

    move v4, v1

    const/4 v2, 0x0

    :goto_7
    move/from16 v5, v24

    if-ge v2, v5, :cond_15

    aget v6, v26, v2

    aget v7, v25, v2

    .line 431
    const/4 v10, 0x0

    invoke-static {v8, v7, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->poseSizePixels(IIZ)I

    move-result v7

    add-int/2addr v6, v7

    .line 430
    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/lit8 v2, v2, 0x1

    move/from16 v24, v5

    goto :goto_7

    .line 432
    :cond_15
    nop

    .line 433
    const v2, 0x7fffffff

    const/4 v6, 0x0

    :goto_8
    if-ge v6, v5, :cond_17

    .line 434
    aget v7, v26, v6

    aget v10, v25, v6

    const/4 v11, 0x0

    invoke-static {v8, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->poseSizePixels(IIZ)I

    move-result v10

    add-int/2addr v7, v10

    if-eq v7, v4, :cond_16

    const/4 v12, 0x1

    goto :goto_9

    .line 435
    :cond_16
    aget v7, v14, v6

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 436
    aget v7, v14, v6

    aget v10, v25, v6

    const/4 v12, 0x1

    invoke-static {v8, v10, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->poseSizePixels(IIZ)I

    move-result v10

    add-int/2addr v7, v10

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 433
    :goto_9
    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    .line 438
    :cond_17
    const/4 v11, 0x0

    const/4 v12, 0x1

    add-int/2addr v2, v1

    const/4 v1, 0x2

    div-int/2addr v2, v1

    .line 439
    if-ltz v2, :cond_18

    const/16 v6, 0x100

    if-gt v2, v6, :cond_18

    if-ltz v4, :cond_18

    const/16 v6, 0xb0

    if-gt v4, v6, :cond_18

    .line 440
    move/from16 v14, v23

    filled-new-array {v2, v4, v14}, [I

    move-result-object v0

    return-object v0

    .line 439
    :cond_18
    move/from16 v14, v23

    goto :goto_a

    .line 396
    :cond_19
    move/from16 v19, v1

    move/from16 v20, v6

    move/from16 v22, v11

    move/from16 v17, v12

    move v3, v13

    move v14, v15

    const/4 v1, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x1

    const/16 v15, 0x20

    .line 394
    :goto_a
    add-int/lit8 v2, v14, 0x1

    move v4, v1

    move v13, v3

    move v10, v12

    move v7, v15

    move/from16 v12, v17

    move/from16 v1, v19

    move/from16 v6, v20

    move/from16 v11, v22

    move v15, v2

    move-object/from16 v2, p2

    goto/16 :goto_1

    .line 442
    :cond_1a
    const/4 v0, 0x0

    return-object v0

    .line 388
    :cond_1b
    const/4 v0, 0x0

    :goto_b
    return-object v0

    .line 384
    :cond_1c
    :goto_c
    const/4 v0, 0x0

    return-object v0
.end method

.method private static graphicsControls([BI)J
    .locals 6

    .line 196
    nop

    .line 197
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x8

    if-ge v2, v3, :cond_0

    add-int v3, p1, v2

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    int-to-long v3, v3

    mul-int/lit8 v5, v2, 0x8

    shl-long/2addr v3, v5

    or-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 198
    :cond_0
    return-wide v0
.end method

.method private static half([BI)I
    .locals 1

    .line 194
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static poseSizePixels(IIZ)I
    .locals 4

    .line 377
    const/16 v0, 0x8

    const/16 v1, 0x10

    if-nez p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    return v0

    .line 378
    :cond_1
    const/4 v2, 0x1

    const/16 v3, 0x20

    if-ne p0, v2, :cond_5

    if-eqz p2, :cond_3

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    move v0, v3

    goto :goto_2

    :cond_3
    if-nez p1, :cond_4

    goto :goto_2

    :cond_4
    :goto_1
    move v0, v1

    :goto_2
    return v0

    .line 379
    :cond_5
    const/4 v2, 0x2

    if-ne p0, v2, :cond_9

    if-eqz p2, :cond_6

    if-nez p1, :cond_7

    goto :goto_3

    :cond_6
    if-nez p1, :cond_8

    :cond_7
    move v0, v1

    goto :goto_3

    :cond_8
    move v0, v3

    :goto_3
    return v0

    .line 380
    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method private static poseTile(II)I
    .locals 0

    .line 373
    add-int/2addr p0, p1

    const p1, 0xffff

    and-int/2addr p0, p1

    .line 374
    and-int/lit8 p1, p0, 0xf

    and-int/lit16 p0, p0, 0x1f0

    shl-int/lit8 p0, p0, 0x1

    or-int/2addr p0, p1

    return p0
.end method

.method private readBattle([B[B[B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 214
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 215
    const-wide/32 v7, 0x6004000

    const v9, 0xc000

    invoke-direct {v0, v6, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 216
    const-wide/32 v10, 0x4000000

    const/16 v12, 0x10

    invoke-direct {v0, v6, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 217
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->monsterTable:[B

    const/16 v14, 0x200

    const/16 v15, 0x1900

    const-wide/32 v9, 0x835bdcc

    const-wide/32 v7, 0x81937a0

    const/4 v11, 0x4

    if-eqz v13, :cond_0

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->dropTable:[B

    if-nez v13, :cond_1

    .line 218
    :cond_0
    invoke-direct {v0, v6, v7, v8, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 219
    invoke-direct {v0, v6, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 220
    const-wide/32 v9, 0x8193874

    invoke-direct {v0, v6, v9, v10, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 221
    const-wide/32 v9, 0x835bdd0

    invoke-direct {v0, v6, v9, v10, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 223
    :cond_1
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->read:Ljava/lang/reflect/Method;

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->client:Ljava/lang/Object;

    const-wide/16 v20, 0xfa

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    filled-new-array {v6, v13}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v9, v10, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    .line 224
    const-wide/32 v9, 0x6004000

    const v13, 0xc000

    invoke-static {v6, v9, v10, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v9

    .line 225
    const-wide/32 v14, 0x4000000

    invoke-static {v6, v14, v15, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v12

    .line 226
    const/4 v14, 0x0

    if-eqz v9, :cond_7

    if-eqz v12, :cond_7

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->battleLayout([B)Z

    move-result v15

    if-eqz v15, :cond_7

    .line 227
    const/16 v15, 0x8

    invoke-static {v1, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->graphicsControls([BI)J

    move-result-wide v16

    invoke-static {v12, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->graphicsControls([BI)J

    move-result-wide v18

    cmp-long v12, v16, v18

    if-eqz v12, :cond_2

    goto/16 :goto_1

    .line 228
    :cond_2
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->monsterTable:[B

    if-eqz v12, :cond_3

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->dropTable:[B

    if-nez v12, :cond_4

    .line 229
    :cond_3
    invoke-static {v6, v7, v8, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v7

    new-array v8, v11, [B

    fill-array-data v8, :array_0

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->starts([B[B)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 230
    const-wide/32 v7, 0x835bdcc

    invoke-static {v6, v7, v8, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v7

    new-array v8, v11, [B

    fill-array-data v8, :array_1

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->starts([B[B)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 231
    const/16 v7, 0x1900

    const-wide/32 v11, 0x8193874

    invoke-static {v6, v11, v12, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v7

    iput-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->monsterTable:[B

    .line 232
    const/16 v7, 0x200

    const-wide/32 v10, 0x835bdd0

    invoke-static {v6, v10, v11, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v6

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->dropTable:[B

    .line 235
    :cond_4
    const v6, 0x18000

    new-array v6, v6, [B

    .line 236
    array-length v7, v3

    const/4 v8, 0x0

    invoke-static {v3, v8, v6, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 237
    const/16 v3, 0x4000

    array-length v7, v9

    invoke-static {v9, v8, v6, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 238
    const/high16 v3, 0x10000

    array-length v7, v4

    invoke-static {v4, v8, v6, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 239
    invoke-static {v1, v2, v6, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->decodeBattleArena([B[B[B[B)[I

    move-result-object v3

    .line 240
    invoke-static {v1, v2, v6, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->decodeBattleActors([B[B[B[B)[I

    move-result-object v1

    .line 241
    if-eqz v3, :cond_6

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->monsterTable:[B

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->dropTable:[B

    .line 242
    move-object/from16 v6, p6

    invoke-static {v6, v2, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->readEnemies([B[B[B)Ljava/util/List;

    move-result-object v2

    move-object/from16 v4, p7

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->readParty([B[B)Ljava/util/List;

    move-result-object v4

    invoke-direct {v14, v3, v1, v2, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;-><init>([I[ILjava/util/List;Ljava/util/List;)V

    .line 241
    :cond_6
    :goto_0
    return-object v14

    .line 227
    :cond_7
    :goto_1
    return-object v14

    :array_0
    .array-data 1
        0x2ct
        0x2t
        -0x80t
        -0x7dt
    .end array-data

    :array_1
    .array-data 1
        0x2ft
        0xbt
        0x1ct
        0x6t
    .end array-data
.end method

.method private static readEnemies([B[B[B)Ljava/util/List;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;",
            ">;"
        }
    .end annotation

    .line 259
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 260
    if-nez v0, :cond_0

    return-object v2

    .line 261
    :cond_0
    const/4 v15, 0x0

    :goto_0
    const/4 v4, 0x6

    if-ge v15, v4, :cond_a

    .line 262
    mul-int/lit16 v4, v15, 0xc4

    .line 263
    const/16 v5, 0x8

    invoke-static {v0, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->battleName([BII)Ljava/lang/String;

    move-result-object v6

    .line 264
    add-int/lit8 v7, v4, 0x8

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v7

    add-int/lit8 v8, v4, 0xa

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v8

    .line 265
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_9

    if-lez v7, :cond_9

    if-eqz v8, :cond_9

    const/16 v9, 0x7530

    if-le v8, v9, :cond_1

    move/from16 v18, v15

    goto/16 :goto_7

    .line 266
    :cond_1
    nop

    .line 267
    if-eqz v1, :cond_8

    if-eqz p2, :cond_8

    .line 268
    nop

    .line 269
    const/4 v9, -0x1

    move v11, v9

    const/4 v10, 0x0

    :goto_1
    const/16 v12, 0xc8

    if-ge v10, v12, :cond_5

    .line 270
    mul-int/lit8 v12, v10, 0x20

    .line 271
    invoke-static {v1, v12, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->battleName([BII)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v6, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_4

    add-int/lit8 v13, v12, 0x8

    .line 272
    invoke-static {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v13

    if-eq v13, v8, :cond_2

    goto :goto_2

    .line 273
    :cond_2
    if-ltz v11, :cond_3

    goto :goto_3

    .line 274
    :cond_3
    move v11, v12

    .line 269
    :cond_4
    :goto_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_5
    move v9, v11

    .line 276
    :goto_3
    if-ltz v9, :cond_8

    .line 277
    add-int/lit8 v5, v9, 0x18

    aget-byte v5, v1, v5

    and-int/lit16 v5, v5, 0xff

    .line 278
    mul-int/lit8 v5, v5, 0x2

    aget-byte v10, p2, v5

    and-int/lit16 v10, v10, 0xff

    add-int/lit8 v5, v5, 0x1

    aget-byte v5, p2, v5

    and-int/lit16 v5, v5, 0xff

    .line 279
    const-string v11, "None"

    if-nez v10, :cond_6

    move-object v10, v11

    goto :goto_4

    :cond_6
    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaDrops;->itemName(I)Ljava/lang/String;

    move-result-object v10

    .line 280
    :goto_4
    if-nez v5, :cond_7

    goto :goto_5

    :cond_7
    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaDrops;->itemName(I)Ljava/lang/String;

    move-result-object v11

    .line 281
    :goto_5
    add-int/lit8 v9, v9, 0x13

    aget-byte v5, v1, v9

    and-int/lit16 v5, v5, 0xff

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaDrops;->chance(I)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v17, v5

    move-object v14, v10

    move-object/from16 v16, v11

    goto :goto_6

    .line 284
    :cond_8
    const-string v5, ""

    move-object v14, v5

    move-object/from16 v16, v14

    move-object/from16 v17, v16

    :goto_6
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;

    add-int/lit8 v5, v4, 0x24

    .line 285
    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v9

    add-int/lit8 v5, v4, 0x26

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v10

    add-int/lit8 v5, v4, 0x28

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v11

    add-int/lit8 v5, v4, 0x18

    .line 286
    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v12

    add-int/lit8 v4, v4, 0x1a

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v18

    move-object v4, v13

    move v5, v15

    move-object v3, v13

    move/from16 v13, v18

    move/from16 v18, v15

    move-object/from16 v15, v16

    move-object/from16 v16, v17

    invoke-direct/range {v4 .. v16}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;-><init>(ILjava/lang/String;IIIIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 284
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 265
    :cond_9
    move/from16 v18, v15

    .line 261
    :goto_7
    add-int/lit8 v15, v18, 0x1

    goto/16 :goto_0

    .line 289
    :cond_a
    return-object v2
.end method

.method private static readParty([B[B)Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattlePartyMember;",
            ">;"
        }
    .end annotation

    .line 292
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 293
    if-eqz v0, :cond_d

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 294
    :cond_0
    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x4

    if-ge v4, v5, :cond_c

    .line 295
    mul-int/lit16 v6, v4, 0xc4

    add-int/lit8 v7, v6, 0x7

    aget-byte v7, v0, v7

    and-int/lit16 v7, v7, 0xff

    .line 296
    add-int/lit8 v8, v6, 0x4

    aget-byte v8, v0, v8

    const/16 v9, 0x80

    and-int/2addr v8, v9

    if-nez v8, :cond_a

    const/4 v8, 0x1

    if-lt v7, v8, :cond_a

    const/16 v10, 0x63

    if-le v7, v10, :cond_1

    const/4 v8, 0x0

    goto/16 :goto_3

    .line 297
    :cond_1
    invoke-static {v0, v6, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->battleName([BII)Ljava/lang/String;

    move-result-object v6

    .line 298
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_2

    const/4 v8, 0x0

    goto/16 :goto_3

    .line 299
    :cond_2
    nop

    .line 300
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0xf0

    const/16 v15, 0xa0

    :goto_1
    if-ge v12, v9, :cond_9

    .line 301
    mul-int/lit8 v9, v12, 0x8

    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v11

    add-int/lit8 v10, v9, 0x2

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v10

    .line 302
    add-int/2addr v9, v5

    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v9

    shr-int/lit8 v9, v9, 0xc

    and-int/lit8 v9, v9, 0xf

    if-ne v9, v4, :cond_7

    shr-int/lit8 v9, v11, 0x8

    and-int/lit8 v9, v9, 0x3

    const/4 v5, 0x2

    if-ne v9, v5, :cond_3

    const/16 v3, 0xf0

    const/4 v8, 0x0

    goto :goto_2

    .line 303
    :cond_3
    and-int/lit16 v5, v10, 0x1ff

    and-int/lit16 v9, v11, 0xff

    .line 304
    const/16 v3, 0x100

    if-lt v5, v3, :cond_4

    add-int/lit16 v5, v5, -0x200

    .line 305
    :cond_4
    shr-int/lit8 v3, v11, 0xe

    shr-int/lit8 v10, v10, 0xe

    .line 306
    invoke-static {v3, v10, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->battleSpriteSize(IIZ)I

    move-result v11

    .line 307
    const/4 v8, 0x0

    invoke-static {v3, v10, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->battleSpriteSize(IIZ)I

    move-result v3

    .line 308
    if-eqz v11, :cond_6

    if-eqz v3, :cond_6

    const/16 v3, 0xf0

    if-ge v5, v3, :cond_8

    add-int/2addr v11, v5

    if-lez v11, :cond_8

    const/16 v10, 0xa0

    if-lt v9, v10, :cond_5

    goto :goto_2

    .line 309
    :cond_5
    invoke-static {v14, v5}, Ljava/lang/Math;->min(II)I

    move-result v14

    invoke-static {v13, v11}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 310
    invoke-static {v15, v9}, Ljava/lang/Math;->min(II)I

    move-result v15

    goto :goto_2

    .line 308
    :cond_6
    const/16 v3, 0xf0

    goto :goto_2

    .line 302
    :cond_7
    const/16 v3, 0xf0

    const/4 v8, 0x0

    .line 300
    :cond_8
    :goto_2
    add-int/lit8 v12, v12, 0x1

    const/4 v5, 0x4

    const/4 v8, 0x1

    const/16 v9, 0x80

    goto :goto_1

    .line 312
    :cond_9
    const/4 v8, 0x0

    if-le v13, v14, :cond_b

    const/16 v3, 0xa0

    if-ge v15, v3, :cond_b

    .line 313
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattlePartyMember;

    add-int/2addr v14, v13

    int-to-float v5, v14

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v5, v9

    int-to-float v9, v15

    invoke-direct {v3, v6, v7, v5, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattlePartyMember;-><init>(Ljava/lang/String;IFF)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 296
    :cond_a
    const/4 v8, 0x0

    .line 294
    :cond_b
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 315
    :cond_c
    return-object v2

    .line 293
    :cond_d
    :goto_4
    return-object v2
.end method

.method private request(Ljava/util/List;JI)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;JI)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_0

    .line 40
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->pair:Ljava/lang/reflect/Constructor;

    int-to-long v2, v0

    add-long/2addr v2, p2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    sub-int v3, p4, v0

    const/16 v4, 0x4000

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 39
    add-int/lit16 v0, v0, 0x4000

    goto :goto_0

    .line 41
    :cond_0
    return-void
.end method

.method private static starts([B[B)Z
    .locals 4

    .line 52
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    array-length v1, p0

    array-length v2, p1

    if-ge v1, v2, :cond_0

    goto :goto_1

    .line 53
    :cond_0
    move v1, v0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_2

    aget-byte v2, p0, v1

    aget-byte v3, p1, v1

    if-eq v2, v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 54
    :cond_2
    const/4 p0, 0x1

    return p0

    .line 52
    :cond_3
    :goto_1
    return v0
.end method

.method private static unwrapNear(III)I
    .locals 1

    .line 356
    sub-int/2addr p1, p0

    int-to-float p1, p1

    int-to-float v0, p2

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    mul-int/2addr p1, p2

    add-int/2addr p0, p1

    return p0
.end method

.method private static word([BI)J
    .locals 7

    .line 191
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method public battle()Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->battle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    return-object v0
.end method

.method public readNative()Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;
    .locals 42

    .line 59
    move-object/from16 v9, p0

    const-string v10, "Connection interrupted"

    const/4 v11, 0x0

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 60
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    .line 61
    iget-boolean v3, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->verified:Z

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_1

    iget-wide v6, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->verifiedAt:J

    sub-long v6, v1, v6

    const-wide/32 v12, 0x3b9aca00

    cmp-long v3, v6, v12

    if-ltz v3, :cond_0

    goto :goto_0

    :cond_0
    move v3, v5

    goto :goto_1

    :cond_1
    :goto_0
    move v3, v4

    .line 62
    :goto_1
    const-wide/32 v6, 0x8000b0c

    const/16 v8, 0x1e

    const-wide/32 v12, 0x80000a0

    if-eqz v3, :cond_2

    .line 63
    invoke-direct {v9, v0, v12, v13, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 64
    sget-object v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->FRESH:[B

    array-length v14, v14

    invoke-direct {v9, v0, v6, v7, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 65
    sget-object v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->SOUND:[B

    array-length v14, v14

    const-wide/32 v6, 0x8400000

    invoke-direct {v9, v0, v6, v7, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 67
    :cond_2
    const-wide/32 v6, 0x3001410

    const/16 v14, 0x8

    invoke-direct {v9, v0, v6, v7, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 68
    const/16 v15, 0x6c

    const-wide/32 v6, 0x3004d50

    invoke-direct {v9, v0, v6, v7, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 69
    const/16 v6, 0x498

    const-wide/32 v14, 0x30047dc

    invoke-direct {v9, v0, v14, v15, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 70
    const/16 v7, 0x310

    const-wide/32 v14, 0x3004ddc

    invoke-direct {v9, v0, v14, v15, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 71
    const-wide/32 v14, 0x3002670

    const/16 v7, 0xa

    invoke-direct {v9, v0, v14, v15, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 72
    const-wide/32 v14, 0x3002890

    const/16 v7, 0x510

    invoke-direct {v9, v0, v14, v15, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 73
    const-wide/32 v14, 0x3002db0

    const/16 v7, 0x7c0

    invoke-direct {v9, v0, v14, v15, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 74
    const-wide/32 v14, 0x3005070

    const/16 v7, 0x4d8

    invoke-direct {v9, v0, v14, v15, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 75
    const-wide/32 v14, 0x3002820

    invoke-direct {v9, v0, v14, v15, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 76
    const-wide/32 v14, 0x2006e34

    const/16 v7, 0x20

    invoke-direct {v9, v0, v14, v15, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 77
    const-wide/32 v14, 0x5000000

    const/16 v7, 0x400

    invoke-direct {v9, v0, v14, v15, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 78
    const-wide/32 v14, 0x6000000

    const/16 v6, 0x4000

    invoke-direct {v9, v0, v14, v15, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 79
    const-wide/32 v14, 0x6010000

    const v6, 0x8000

    invoke-direct {v9, v0, v14, v15, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 80
    const-wide/32 v14, 0x7000000

    invoke-direct {v9, v0, v14, v15, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 83
    const-wide/32 v14, 0x4000000

    const/16 v6, 0x60

    invoke-direct {v9, v0, v14, v15, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 84
    iget-object v6, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->read:Ljava/lang/reflect/Method;

    iget-object v14, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->client:Ljava/lang/Object;

    const-wide/16 v24, 0xfa

    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    filled-new-array {v0, v15}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v6, v14, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 85
    const/4 v6, -0x1

    const/4 v14, 0x4

    if-eqz v3, :cond_8

    .line 86
    invoke-static {v0, v12, v13, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v3

    .line 87
    if-nez v3, :cond_3

    iput-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->status:Ljava/lang/String;

    return-object v11

    .line 88
    :cond_3
    const-string v8, "BOF2"

    new-instance v12, Ljava/lang/String;

    sget-object v13, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v12, v3, v5, v14, v13}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    const-string v8, "AB2P"

    new-instance v12, Ljava/lang/String;

    sget-object v13, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v15, 0xc

    invoke-direct {v12, v3, v15, v14, v13}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 89
    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    const/16 v8, 0x12

    aget-byte v8, v3, v8

    const/16 v12, -0x6a

    if-ne v8, v12, :cond_7

    const/16 v8, 0x1c

    aget-byte v3, v3, v8

    if-eqz v3, :cond_4

    goto :goto_3

    .line 95
    :cond_4
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->FRESH:[B

    array-length v3, v3

    const-wide/32 v12, 0x8000b0c

    invoke-static {v0, v12, v13, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v3

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->FRESH:[B

    invoke-static {v3, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->starts([B[B)Z

    move-result v3

    if-eqz v3, :cond_6

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->SOUND:[B

    array-length v3, v3

    .line 96
    const-wide/32 v12, 0x8400000

    invoke-static {v0, v12, v13, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v3

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->SOUND:[B

    invoke-static {v3, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->starts([B[B)Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_2

    .line 101
    :cond_5
    iput-boolean v4, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->verified:Z

    iput-wide v1, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->verifiedAt:J

    goto :goto_4

    .line 97
    :cond_6
    :goto_2
    iput-boolean v5, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->verified:Z

    iput-object v11, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->backgroundGraphics:[B

    iput v6, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->anchorArea:I

    .line 98
    iput-object v11, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->monsterTable:[B

    iput-object v11, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->dropTable:[B

    .line 99
    const-string v0, "Different Breath of Fire II patch"

    iput-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->status:Ljava/lang/String;

    return-object v11

    .line 91
    :cond_7
    :goto_3
    iput-boolean v5, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->verified:Z

    iput-object v11, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->backgroundGraphics:[B

    iput v6, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->anchorArea:I

    .line 92
    iput-object v11, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->monsterTable:[B

    iput-object v11, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->dropTable:[B

    .line 93
    const-string v0, "Waiting for Breath of Fire II"

    iput-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->status:Ljava/lang/String;

    return-object v11

    .line 103
    :cond_8
    :goto_4
    const-wide/32 v12, 0x4000000

    const/16 v3, 0x60

    invoke-static {v0, v12, v13, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v3

    const-wide/32 v12, 0x5000000

    invoke-static {v0, v12, v13, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v8

    .line 104
    const-wide/32 v12, 0x6000000

    const/16 v15, 0x4000

    invoke-static {v0, v12, v13, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v12

    .line 105
    const-wide/32 v5, 0x6010000

    const v13, 0x8000

    invoke-static {v0, v5, v6, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v5

    const-wide/32 v14, 0x7000000

    invoke-static {v0, v14, v15, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v14

    .line 106
    const-wide/32 v6, 0x3001410

    const/16 v15, 0x8

    invoke-static {v0, v6, v7, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v20

    .line 107
    move-object v15, v14

    const/16 v6, 0x6c

    const-wide/32 v13, 0x3004d50

    invoke-static {v0, v13, v14, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v14

    .line 108
    move-object/from16 v19, v12

    const/16 v6, 0x498

    const-wide/32 v11, 0x30047dc

    invoke-static {v0, v11, v12, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v11

    .line 109
    const/16 v6, 0x310

    const-wide/32 v12, 0x3004ddc

    invoke-static {v0, v12, v13, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v12

    .line 110
    move-object/from16 v21, v8

    const-wide/32 v7, 0x3002890

    const/16 v6, 0x510

    invoke-static {v0, v7, v8, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v36

    .line 111
    const-wide/32 v6, 0x3002db0

    const/16 v8, 0x7c0

    invoke-static {v0, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v37

    .line 112
    const-wide/32 v6, 0x3002670

    const/16 v8, 0xa

    invoke-static {v0, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v38

    .line 113
    const-wide/32 v6, 0x3005070

    const/16 v8, 0x4d8

    invoke-static {v0, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v39

    .line 114
    const-wide/32 v6, 0x3002820

    invoke-static {v0, v6, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v8

    .line 115
    const-wide/32 v6, 0x2006e34

    const/16 v13, 0x20

    invoke-static {v0, v6, v7, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v40

    .line 116
    if-eqz v3, :cond_1b

    if-eqz v21, :cond_1b

    if-eqz v19, :cond_1b

    if-eqz v5, :cond_1b

    if-eqz v15, :cond_1b

    if-eqz v20, :cond_1b

    if-eqz v14, :cond_1b

    if-eqz v38, :cond_1b

    if-eqz v36, :cond_1b

    if-eqz v37, :cond_1b

    if-eqz v39, :cond_1b

    if-eqz v8, :cond_1b

    if-nez v40, :cond_9

    move-object v1, v10

    goto/16 :goto_d

    .line 122
    :cond_9
    const/4 v0, 0x4

    aget-byte v7, v20, v0

    and-int/lit16 v0, v7, 0xff

    const/4 v7, 0x5

    aget-byte v7, v20, v7

    and-int/lit16 v7, v7, 0xff

    const/16 v13, 0x8

    shl-int/lit8 v16, v7, 0x8

    or-int v0, v0, v16

    .line 123
    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->battleLayout([B)Z

    move-result v13

    if-eqz v13, :cond_c

    .line 124
    const-string v0, "BattleDex"

    iput-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->status:Ljava/lang/String;

    .line 125
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->battle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    if-eqz v0, :cond_a

    iget-wide v6, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->battleReadAt:J

    sub-long v6, v1, v6

    const-wide/32 v13, 0x5f5e100

    cmp-long v0, v6, v13

    if-ltz v0, :cond_b

    .line 126
    :cond_a
    iput-wide v1, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->battleReadAt:J

    .line 127
    move-object/from16 v1, p0

    move-object v2, v3

    move-object/from16 v3, v21

    move-object/from16 v4, v19

    move-object v6, v15

    move-object v7, v11

    move-object v8, v12

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->readBattle([B[B[B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    move-result-object v0

    .line 129
    if-eqz v0, :cond_b

    iput-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->battle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    .line 131
    :cond_b
    const/4 v1, 0x0

    return-object v1

    .line 133
    :cond_c
    const/4 v1, 0x0

    iput-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->battle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    .line 134
    const/16 v1, 0x300

    const-string v2, "Waiting for field"

    if-lt v0, v1, :cond_d

    :try_start_1
    iput-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 139
    :cond_d
    const/16 v1, 0x261

    if-eq v0, v1, :cond_e

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->fieldLayout([B)Z

    move-result v11

    if-nez v11, :cond_e

    .line 140
    const-string v0, "Menu or battle"

    iput-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 142
    :cond_e
    const/16 v7, 0x8

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->graphicsControls([BI)J

    move-result-wide v11

    .line 143
    iget-object v13, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->backgroundGraphics:[B

    if-eqz v13, :cond_10

    iget v13, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->backgroundArea:I

    if-ne v13, v0, :cond_10

    iget-wide v6, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->backgroundControls:J

    cmp-long v6, v6, v11

    if-eqz v6, :cond_f

    goto :goto_5

    :cond_f
    move-object/from16 v22, v2

    move-object/from16 v18, v5

    move-object/from16 v16, v14

    goto/16 :goto_6

    .line 144
    :cond_10
    :goto_5
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 145
    move-object/from16 v16, v14

    const-wide/32 v13, 0x6004000

    const v7, 0xc000

    invoke-direct {v9, v6, v13, v14, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 146
    const/16 v7, 0x8

    const-wide/32 v13, 0x3001410

    invoke-direct {v9, v6, v13, v14, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 147
    const-wide/32 v13, 0x4000008

    invoke-direct {v9, v6, v13, v14, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->request(Ljava/util/List;JI)V

    .line 148
    iget-object v13, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->read:Ljava/lang/reflect/Method;

    iget-object v14, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->client:Ljava/lang/Object;

    const-wide/16 v22, 0xfa

    invoke-static/range {v22 .. v23}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v13, v14, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    .line 149
    const-wide/32 v13, 0x6004000

    const v7, 0xc000

    invoke-static {v6, v13, v14, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v14

    .line 150
    move-object/from16 v22, v2

    const-wide/32 v1, 0x3001410

    const/16 v7, 0x8

    invoke-static {v6, v1, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v1

    .line 151
    move-object/from16 v18, v5

    const-wide/32 v4, 0x4000008

    invoke-static {v6, v4, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    .line 152
    if-eqz v14, :cond_1a

    if-eqz v1, :cond_1a

    if-nez v4, :cond_11

    move-object/from16 v17, v10

    goto/16 :goto_c

    .line 155
    :cond_11
    const/4 v5, 0x4

    :try_start_2
    aget-byte v13, v1, v5

    and-int/lit16 v5, v13, 0xff

    const/4 v13, 0x5

    aget-byte v1, v1, v13

    and-int/lit16 v1, v1, 0xff

    const/16 v7, 0x8

    shl-int/2addr v1, v7

    or-int/2addr v1, v5

    .line 156
    if-ne v1, v0, :cond_19

    const/4 v1, 0x0

    invoke-static {v4, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->graphicsControls([BI)J

    move-result-wide v4

    cmp-long v1, v4, v11

    if-eqz v1, :cond_12

    move-object/from16 v17, v10

    move-object/from16 v12, v22

    goto/16 :goto_b

    .line 159
    :cond_12
    iput-object v14, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->backgroundGraphics:[B

    iput v0, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->backgroundArea:I

    iput-wide v11, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->backgroundControls:J

    .line 161
    :goto_6
    const v1, 0x18000

    new-array v1, v1, [B

    .line 162
    move-object/from16 v4, v19

    array-length v5, v4

    const/4 v11, 0x0

    invoke-static {v4, v11, v1, v11, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 163
    iget-object v4, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->backgroundGraphics:[B

    iget-object v5, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->backgroundGraphics:[B

    array-length v5, v5

    const/16 v11, 0x4000

    const/4 v12, 0x0

    invoke-static {v4, v12, v1, v11, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 164
    move-object/from16 v4, v18

    array-length v5, v4

    const/high16 v11, 0x10000

    invoke-static {v4, v12, v1, v11, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 165
    const/16 v4, 0x261

    if-ne v0, v4, :cond_13

    .line 166
    move-object v5, v15

    move-object/from16 v4, v21

    :try_start_3
    invoke-static {v3, v4, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->decodeFishingScene([B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;

    move-result-object v11
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_7

    .line 167
    :cond_13
    move-object v5, v15

    move-object/from16 v4, v21

    :try_start_4
    invoke-static {v3, v4, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->decodeActors([B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;

    move-result-object v11
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 168
    :goto_7
    if-nez v11, :cond_14

    move-object/from16 v12, v22

    :try_start_5
    iput-object v12, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->status:Ljava/lang/String;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    const/4 v1, 0x0

    return-object v1

    .line 169
    :cond_14
    move-object/from16 v12, v22

    move-object/from16 v6, v16

    const/4 v14, 0x4

    :try_start_6
    invoke-static {v6, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->word([BI)J

    move-result-wide v14

    long-to-float v14, v14

    const/high16 v15, 0x43800000    # 256.0f

    div-float/2addr v14, v15

    move-object v15, v3

    const/16 v7, 0x8

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->word([BI)J

    move-result-wide v2
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    long-to-float v2, v2

    const/high16 v3, 0x43800000    # 256.0f

    div-float v3, v2, v3

    .line 170
    const/16 v2, 0x261

    if-ne v0, v2, :cond_15

    const/16 v2, 0x78

    const/16 v6, 0x50

    const/4 v7, -0x1

    :try_start_7
    filled-new-array {v2, v6, v7}, [I

    move-result-object v2
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    goto :goto_8

    .line 171
    :cond_15
    :try_start_8
    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->poses:[B

    const/4 v7, 0x0

    aget-byte v13, v8, v7

    move v7, v13

    and-int/lit16 v7, v7, 0xff

    invoke-static {v5, v6, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->findPlayerPoseFoot([B[B[BI)[I

    move-result-object v2
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 172
    :goto_8
    if-nez v2, :cond_16

    :try_start_9
    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->findPlayerFoot([B)[I

    move-result-object v2
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3

    :cond_16
    move-object v6, v2

    .line 173
    if-nez v6, :cond_18

    .line 174
    :try_start_a
    iget v2, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->anchorArea:I

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->anchorBaseX:I

    iget v7, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->anchorBaseY:I

    iget v13, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->anchorFootX:I
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    move-object/from16 v17, v10

    :try_start_b
    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->anchorFootY:I

    move/from16 v24, v0

    move/from16 v25, v2

    move/from16 v26, v14

    move/from16 v27, v3

    move-object/from16 v28, v15

    move/from16 v29, v6

    move/from16 v30, v7

    move/from16 v31, v13

    move/from16 v32, v10

    invoke-static/range {v24 .. v32}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->fallbackFoot(IIFF[BIIII)[I

    move-result-object v6

    .line 176
    if-nez v6, :cond_17

    iput-object v12, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    :cond_17
    move-object v10, v15

    goto :goto_9

    .line 178
    :cond_18
    move-object/from16 v17, v10

    iput v0, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->anchorArea:I

    .line 179
    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v7, 0x0

    aget v10, v6, v7

    sub-int/2addr v2, v10

    const/16 v7, 0x18

    move-object v10, v15

    invoke-static {v10, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v7

    and-int/lit16 v7, v7, 0x1ff

    sub-int/2addr v2, v7

    iput v2, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->anchorBaseX:I

    .line 180
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/4 v2, 0x1

    aget v12, v6, v2

    sub-int/2addr v7, v12

    const/16 v12, 0x1a

    invoke-static {v10, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->half([BI)I

    move-result v12

    and-int/lit16 v12, v12, 0x1ff

    sub-int/2addr v7, v12

    iput v7, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->anchorBaseY:I

    .line 182
    :goto_9
    const/4 v7, 0x0

    aget v12, v6, v7

    iput v12, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->anchorFootX:I

    const/4 v2, 0x1

    aget v7, v6, v2

    iput v7, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->anchorFootY:I

    .line 183
    const-string v7, "Live"

    iput-object v7, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->status:Ljava/lang/String;

    .line 184
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    const/4 v12, 0x0

    aget v28, v6, v12

    const/4 v2, 0x1

    aget v29, v6, v2

    const/4 v2, 0x2

    aget v30, v6, v2

    aget-byte v2, v8, v12

    and-int/lit16 v2, v2, 0xff

    move/from16 v41, v2

    move-object/from16 v24, v7

    move/from16 v25, v0

    move/from16 v26, v14

    move/from16 v27, v3

    move-object/from16 v31, v11

    move-object/from16 v32, v10

    move-object/from16 v33, v4

    move-object/from16 v34, v1

    move-object/from16 v35, v5

    invoke-direct/range {v24 .. v41}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;-><init>(IFFIIILcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;[B[B[B[B[B[B[B[B[BI)V

    return-object v7

    .line 187
    :catch_0
    move-exception v0

    move-object/from16 v17, v10

    :goto_a
    move-object/from16 v1, v17

    goto :goto_e

    .line 156
    :cond_19
    move-object/from16 v17, v10

    move-object/from16 v12, v22

    .line 157
    :goto_b
    iput-object v12, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->status:Ljava/lang/String;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_1

    const/4 v1, 0x0

    return-object v1

    .line 187
    :catch_1
    move-exception v0

    goto :goto_a

    .line 152
    :cond_1a
    move-object/from16 v17, v10

    .line 153
    :goto_c
    move-object/from16 v1, v17

    :try_start_c
    iput-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 116
    :cond_1b
    move-object v1, v10

    .line 120
    :goto_d
    iput-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->status:Ljava/lang/String;
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2

    const/4 v1, 0x0

    return-object v1

    .line 187
    :catch_2
    move-exception v0

    goto :goto_e

    :catch_3
    move-exception v0

    move-object v1, v10

    :goto_e
    iput-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1
.end method
