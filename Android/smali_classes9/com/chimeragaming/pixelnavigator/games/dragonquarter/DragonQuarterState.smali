.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;
.super Ljava/lang/Object;
.source "DragonQuarterState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;
    }
.end annotation


# static fields
.field public static final BATTLE:J = 0x54f3a0L

.field public static final BATTLE_COUNT:I = 0xa

.field public static final BATTLE_SIZE:I = 0x220

.field private static final CODE:J = 0x1682b0L

.field private static final CODE_SHA:Ljava/lang/String; = "6b8633ac0c1c902d73a9ee9aeacc190d682a5c0b93bb549e06b5a6fa35f5a071"

.field public static final FIELD:J = 0x7f6ba0L

.field public static final FIELD_COUNT:I = 0x30

.field public static final FIELD_SIZE:I = 0x1d0

.field public static final MODE:J = 0x7fd760L

.field public static final PARTY:J = 0x7fc2a0L


# instance fields
.field final client:Ljava/lang/Object;

.field final pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field final read:Ljava/lang/reflect/Method;

.field public status:Ljava/lang/String;

.field verified:Z

.field verifiedAt:J


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    const-string v0, "Waiting for Breath of Fire: Dragon Quarter"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->status:Ljava/lang/String;

    .line 22
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->client:Ljava/lang/Object;

    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->pair:Ljava/lang/reflect/Constructor;

    .line 23
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->read:Ljava/lang/reflect/Method;

    .line 24
    return-void
.end method

.method static collect(Ljava/util/Map;JI)[B
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JI)[B"
        }
    .end annotation

    .line 29
    new-array v0, p3, [B

    .line 30
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p3, :cond_2

    sub-int v3, p3, v2

    const/16 v4, 0x400

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-long v4, v2

    add-long/2addr v4, p1

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {p0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 31
    if-eqz v4, :cond_1

    array-length v5, v4

    if-eq v5, v3, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {v4, v1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 30
    add-int/lit16 v2, v2, 0x400

    goto :goto_0

    .line 31
    :cond_1
    :goto_1
    const/4 p0, 0x0

    return-object p0

    .line 32
    :cond_2
    return-object v0
.end method

.method static digest([B)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 44
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    and-int/lit16 v4, v3, 0xff

    ushr-int/lit8 v4, v4, 0x4

    const-string v5, "0123456789abcdef"

    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v3, v3, 0xf

    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static half([BI)I
    .locals 1

    .line 37
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method static integer([BI)I
    .locals 1

    .line 38
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->half([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->half([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method static number([BI)F
    .locals 0

    .line 40
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->integer([BI)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    return p0
.end method

.method static pointer(JI)Z
    .locals 4

    .line 41
    const-wide/16 v0, 0x3

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const-wide/32 v0, 0x100000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    int-to-long v0, p2

    add-long/2addr p0, v0

    const-wide/32 v0, 0x2000000

    cmp-long p0, p0, v0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static word([BI)J
    .locals 2

    .line 39
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->integer([BI)I

    move-result p0

    int-to-long p0, p0

    const-wide v0, 0xffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method batch(Ljava/util/List;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->client:Ljava/lang/Object;

    const-wide/16 v2, 0xc8

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1
.end method

.method public readNative()Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;
    .locals 27

    .line 48
    move-object/from16 v1, p0

    const/4 v2, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v14

    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->verified:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_1

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->verifiedAt:J

    sub-long v5, v14, v5

    const-wide/32 v7, 0x3b9aca00

    cmp-long v0, v5, v7

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v4

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v3

    .line 49
    :goto_1
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/16 v6, 0x10

    const-wide/32 v7, 0x7fd760

    invoke-virtual {v1, v5, v7, v8, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->request(Ljava/util/List;JI)V

    const/16 v9, 0x5700

    const-wide/32 v10, 0x7f6ba0

    invoke-virtual {v1, v5, v10, v11, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->request(Ljava/util/List;JI)V

    .line 50
    const/16 v12, 0x1540

    const-wide/32 v9, 0x54f3a0

    invoke-virtual {v1, v5, v9, v10, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->request(Ljava/util/List;JI)V

    const/16 v11, 0x1c

    const-wide/32 v9, 0x7fc2a0

    invoke-virtual {v1, v5, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->request(Ljava/util/List;JI)V

    const-wide/32 v9, 0x73b190

    const/16 v13, 0xc

    invoke-virtual {v1, v5, v9, v10, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->request(Ljava/util/List;JI)V

    .line 51
    const-wide/32 v9, 0x1ec4000

    const/16 v13, 0x400

    invoke-virtual {v1, v5, v9, v10, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->request(Ljava/util/List;JI)V

    const-wide/32 v9, 0x1eca000

    invoke-virtual {v1, v5, v9, v10, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->request(Ljava/util/List;JI)V

    .line 52
    const-wide/32 v9, 0x1682b0

    const/16 v13, 0x18

    if-eqz v0, :cond_2

    const/16 v11, 0x40

    invoke-virtual {v1, v5, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->request(Ljava/util/List;JI)V

    const-wide/32 v6, 0x116a000

    invoke-virtual {v1, v5, v6, v7, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->request(Ljava/util/List;JI)V

    .line 53
    :cond_2
    invoke-virtual {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v5

    .line 54
    if-eqz v0, :cond_7

    const/16 v0, 0x40

    invoke-static {v5, v9, v10, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->collect(Ljava/util/Map;JI)[B

    move-result-object v0

    const-wide/32 v6, 0x116a000

    invoke-static {v5, v6, v7, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->collect(Ljava/util/Map;JI)[B

    move-result-object v6

    .line 55
    if-eqz v0, :cond_6

    if-nez v6, :cond_3

    goto :goto_3

    .line 56
    :cond_3
    const-string v7, "6b8633ac0c1c902d73a9ee9aeacc190d682a5c0b93bb549e06b5a6fa35f5a071"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->digest([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/String;

    sget-object v7, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v8, 0xb

    invoke-direct {v0, v6, v4, v8, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v6, "Goo Element"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_2

    .line 58
    :cond_4
    iput-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->verified:Z

    iput-wide v14, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->verifiedAt:J

    goto :goto_4

    .line 57
    :cond_5
    :goto_2
    iput-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->verified:Z

    const-string v0, "Different game"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->status:Ljava/lang/String;

    return-object v2

    .line 55
    :cond_6
    :goto_3
    const-string v0, "Connection interrupted"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->status:Ljava/lang/String;

    return-object v2

    .line 60
    :cond_7
    :goto_4
    const/16 v0, 0x10

    const-wide/32 v6, 0x7fd760

    invoke-static {v5, v6, v7, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->collect(Ljava/util/Map;JI)[B

    move-result-object v8

    const/16 v0, 0x5700

    const-wide/32 v6, 0x7f6ba0

    invoke-static {v5, v6, v7, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->collect(Ljava/util/Map;JI)[B

    move-result-object v0

    .line 61
    const-wide/32 v6, 0x54f3a0

    invoke-static {v5, v6, v7, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->collect(Ljava/util/Map;JI)[B

    move-result-object v9

    const/16 v6, 0x1c

    const-wide/32 v11, 0x7fc2a0

    invoke-static {v5, v11, v12, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->collect(Ljava/util/Map;JI)[B

    move-result-object v6

    const-wide/32 v10, 0x73b190

    const/16 v12, 0xc

    invoke-static {v5, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->collect(Ljava/util/Map;JI)[B

    move-result-object v10

    .line 62
    if-eqz v8, :cond_1a

    if-eqz v0, :cond_1a

    if-eqz v9, :cond_1a

    if-eqz v6, :cond_1a

    if-nez v10, :cond_8

    goto/16 :goto_10

    .line 63
    :cond_8
    aget-byte v8, v8, v4

    const/16 v11, 0xff

    and-int/lit16 v12, v8, 0xff

    const/4 v8, 0x5

    if-le v12, v8, :cond_9

    const-string v0, "Entering area"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->status:Ljava/lang/String;

    return-object v2

    .line 64
    :cond_9
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    const/4 v13, 0x4

    move-object/from16 v20, v5

    const-wide/32 v4, 0x7fd760

    invoke-virtual {v1, v7, v4, v5, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->request(Ljava/util/List;JI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    const/4 v4, 0x2

    const-string v2, "Entering battle"

    if-ne v12, v4, :cond_d

    const/4 v4, 0x0

    :goto_5
    const/16 v13, 0xa

    if-ge v4, v13, :cond_d

    .line 66
    mul-int/lit16 v13, v4, 0x220

    :try_start_1
    aget-byte v21, v9, v13

    and-int/lit8 v21, v21, 0x1

    if-nez v21, :cond_a

    move-object/from16 v24, v6

    goto :goto_6

    .line 67
    :cond_a
    add-int/lit16 v3, v13, 0x176

    aget-byte v3, v9, v3

    and-int/2addr v3, v11

    add-int/lit16 v11, v13, 0x16c

    move-object/from16 v24, v6

    invoke-static {v9, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->word([BI)J

    move-result-wide v5

    .line 68
    const/16 v11, 0x61

    if-ge v3, v11, :cond_c

    const/16 v11, 0x70

    invoke-static {v5, v6, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->pointer(JI)Z

    move-result v25

    if-nez v25, :cond_b

    goto :goto_7

    .line 69
    :cond_b
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;

    invoke-direct {v11, v4, v3, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;-><init>(IIJ)V

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v3, 0x70

    invoke-virtual {v1, v7, v5, v6, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->request(Ljava/util/List;JI)V

    .line 70
    int-to-long v5, v13

    const-wide/32 v18, 0x54f3a0

    add-long v5, v5, v18

    const/4 v3, 0x4

    invoke-virtual {v1, v7, v5, v6, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->request(Ljava/util/List;JI)V

    const-wide/16 v25, 0x16c

    add-long v5, v5, v25

    const/16 v3, 0xc

    invoke-virtual {v1, v7, v5, v6, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->request(Ljava/util/List;JI)V

    .line 65
    :goto_6
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v6, v24

    const/4 v3, 0x1

    const/16 v11, 0xff

    const/4 v13, 0x4

    goto :goto_5

    .line 68
    :cond_c
    :goto_7
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 65
    :cond_d
    move-object/from16 v24, v6

    .line 72
    invoke-virtual {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v3

    const-wide/32 v4, 0x7fd760

    const/4 v6, 0x4

    invoke-static {v3, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->collect(Ljava/util/Map;JI)[B

    move-result-object v4

    .line 73
    if-eqz v4, :cond_19

    const/4 v5, 0x0

    aget-byte v4, v4, v5

    const/16 v5, 0xff

    and-int/2addr v4, v5

    if-eq v4, v12, :cond_e

    goto/16 :goto_f

    .line 74
    :cond_e
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_17

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;

    .line 75
    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->slot:I

    int-to-long v6, v6

    const-wide/16 v22, 0x220

    mul-long v6, v6, v22

    const-wide/32 v18, 0x54f3a0

    add-long v6, v6, v18

    const/4 v9, 0x4

    invoke-static {v3, v6, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->collect(Ljava/util/Map;JI)[B

    move-result-object v11

    const-wide/16 v22, 0x16c

    add-long v6, v6, v22

    const/16 v9, 0xc

    invoke-static {v3, v6, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->collect(Ljava/util/Map;JI)[B

    move-result-object v6

    .line 76
    move-object v7, v10

    iget-wide v9, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->stats:J

    const/16 v13, 0x70

    invoke-static {v3, v9, v10, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->collect(Ljava/util/Map;JI)[B

    move-result-object v9

    .line 77
    if-eqz v11, :cond_16

    if-eqz v6, :cond_16

    if-eqz v9, :cond_16

    const/4 v10, 0x0

    aget-byte v11, v11, v10

    const/16 v21, 0x1

    and-int/lit8 v11, v11, 0x1

    if-eqz v11, :cond_16

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->word([BI)J

    move-result-wide v22

    iget-wide v10, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->stats:J

    cmp-long v10, v22, v10

    if-nez v10, :cond_16

    const/16 v10, 0xa

    aget-byte v6, v6, v10

    const/16 v10, 0xff

    and-int/2addr v6, v10

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->id:I

    if-eq v6, v10, :cond_f

    goto/16 :goto_d

    .line 78
    :cond_f
    const/4 v6, 0x0

    :goto_9
    const/16 v10, 0x18

    if-ge v6, v10, :cond_10

    aget-byte v10, v9, v6

    if-eqz v10, :cond_10

    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    .line 79
    :cond_10
    new-instance v10, Ljava/lang/String;

    sget-object v11, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/4 v13, 0x0

    invoke-direct {v10, v9, v13, v6, v11}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->name:Ljava/lang/String;

    const/16 v10, 0x18

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->integer([BI)I

    move-result v11

    iput v11, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->hp:I

    .line 80
    const/16 v10, 0x64

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->integer([BI)I

    move-result v10

    iput v10, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->maxHp:I

    const/16 v10, 0x1e

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->half([BI)I

    move-result v10

    iput v10, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->level:I

    .line 81
    if-eqz v6, :cond_15

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->hp:I

    if-ltz v10, :cond_15

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->maxHp:I

    if-lez v10, :cond_15

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->hp:I

    iget v11, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->maxHp:I

    if-gt v10, v11, :cond_15

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->maxHp:I

    const v11, 0xf4240

    if-gt v10, v11, :cond_15

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->level:I

    const/16 v10, 0xff

    if-le v5, v10, :cond_11

    goto :goto_c

    .line 82
    :cond_11
    const/4 v5, 0x0

    :goto_a
    if-ge v5, v6, :cond_14

    aget-byte v11, v9, v5

    const/16 v13, 0x20

    if-lt v11, v13, :cond_13

    aget-byte v11, v9, v5

    const/16 v13, 0x7e

    if-le v11, v13, :cond_12

    goto :goto_b

    :cond_12
    add-int/lit8 v5, v5, 0x1

    goto :goto_a

    :cond_13
    :goto_b
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 83
    :cond_14
    move-object v10, v7

    goto/16 :goto_8

    .line 81
    :cond_15
    :goto_c
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 77
    :cond_16
    :goto_d
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 84
    :cond_17
    move-object v7, v10

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;

    move-object/from16 v3, v24

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->number([BI)F

    move-result v9

    const/16 v4, 0x14

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->number([BI)F

    move-result v10

    const/16 v4, 0x18

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->number([BI)F

    move-result v11

    .line 85
    const/4 v3, 0x0

    invoke-static {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->number([BI)F

    move-result v13

    const/4 v3, 0x4

    invoke-static {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->number([BI)F

    move-result v16

    const/16 v3, 0x8

    invoke-static {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->number([BI)F

    move-result v17

    move-object/from16 v3, v20

    const-wide/32 v4, 0x1ec4000

    const/16 v6, 0x400

    invoke-static {v3, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->collect(Ljava/util/Map;JI)[B

    move-result-object v18

    const-wide/32 v4, 0x1eca000

    invoke-static {v3, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->collect(Ljava/util/Map;JI)[B

    move-result-object v19

    move-object v3, v2

    move v4, v12

    move-object v5, v0

    move-object v6, v8

    move v7, v9

    move v8, v10

    move v9, v11

    move v10, v13

    move/from16 v11, v16

    move v0, v12

    move/from16 v12, v17

    move-object/from16 v13, v18

    move-wide v15, v14

    move-object/from16 v14, v19

    invoke-direct/range {v3 .. v16}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;-><init>(I[BLjava/util/List;FFFFFF[B[BJ)V

    .line 86
    const/4 v3, 0x2

    if-ne v0, v3, :cond_18

    const-string v0, "Battle"

    goto :goto_e

    :cond_18
    const-string v0, "Connected"

    :goto_e
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->status:Ljava/lang/String;

    return-object v2

    .line 73
    :cond_19
    :goto_f
    const-string v0, "Entering area"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 62
    :cond_1a
    :goto_10
    const-string v0, "Connection interrupted"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->status:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v2, 0x0

    return-object v2

    .line 87
    :catch_0
    move-exception v0

    const-string v0, "RetroArch memory unavailable"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2
.end method

.method request(Ljava/util/List;JI)V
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

    .line 26
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;->pair:Ljava/lang/reflect/Constructor;

    int-to-long v2, v0

    add-long/2addr v2, p2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    sub-int v3, p4, v0

    const/16 v4, 0x400

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit16 v0, v0, 0x400

    goto :goto_0

    .line 27
    :cond_0
    return-void
.end method
