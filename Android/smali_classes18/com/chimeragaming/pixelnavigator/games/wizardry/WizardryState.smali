.class public final Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;
.super Ljava/lang/Object;
.source "WizardryState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;
    }
.end annotation


# instance fields
.field battleNeeded:Z

.field final client:Ljava/lang/Object;

.field pages:[I

.field final pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field final read:Ljava/lang/reflect/Method;

.field public volatile status:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const/4 v0, 0x0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->pages:[I

    .line 16
    const-string v0, "Waiting for Wizardry"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->status:Ljava/lang/String;

    .line 17
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->client:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->read:Ljava/lang/reflect/Method;

    const-string p1, "kotlin.Pair"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/lang/Object;

    const-class v1, Ljava/lang/Object;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->pair:Ljava/lang/reflect/Constructor;

    return-void
.end method

.method static addItems([Z[B)Z
    .locals 6

    .line 21
    const/16 v0, 0x9

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->sized([BI)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    const/16 v0, 0x8

    aget-byte v2, p1, v0

    and-int/lit16 v2, v2, 0xff

    if-le v2, v0, :cond_0

    goto :goto_1

    :cond_0
    move v2, v1

    :goto_0
    aget-byte v3, p1, v0

    and-int/lit16 v3, v3, 0xff

    const/4 v4, 0x1

    if-ge v2, v3, :cond_2

    aget-byte v3, p1, v2

    and-int/lit16 v3, v3, 0xff

    const/16 v5, 0x64

    if-le v3, v5, :cond_1

    return v1

    :cond_1
    aput-boolean v4, p0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v4

    :cond_3
    :goto_1
    return v1
.end method

.method static create([BI)Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;
    .locals 7

    .line 33
    const/4 v0, 0x0

    aget-byte v0, p0, v0

    and-int/lit16 v3, v0, 0xff

    const/4 v0, 0x1

    aget-byte v1, p0, v0

    and-int/lit16 v4, v1, 0xff

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v2, v1, 0xff

    const/4 v1, 0x3

    aget-byte p0, p0, v1

    and-int/lit16 v5, p0, 0xff

    if-lt v2, v0, :cond_1

    const/16 p0, 0xa

    if-gt v2, p0, :cond_1

    const/16 p0, 0x13

    if-gt v3, p0, :cond_1

    if-gt v4, p0, :cond_1

    if-gt v5, v1, :cond_1

    if-lt p1, v0, :cond_1

    const/4 p0, 0x6

    if-le p1, p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;

    move-object v1, p0

    move v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;-><init>(IIIII)V

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static decode([B[B)Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;
    .locals 17

    .line 34
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    array-length v3, v0

    const/16 v4, 0x800

    if-ne v3, v4, :cond_5

    if-eqz v1, :cond_5

    array-length v3, v1

    const/16 v4, 0x2000

    if-eq v3, v4, :cond_0

    goto/16 :goto_3

    :cond_0
    const/16 v3, 0x3b

    const/16 v4, 0x3f

    invoke-static {v0, v3, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    const/16 v4, 0x1def

    aget-byte v4, v1, v4

    and-int/lit16 v4, v4, 0xff

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->create([BI)Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;

    move-result-object v3

    if-nez v3, :cond_1

    return-object v2

    :cond_1
    const/16 v4, 0x1ddc

    const/16 v5, 0x1de2

    invoke-static {v1, v4, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->party:I

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->partyPages([BI)[I

    move-result-object v4

    if-nez v4, :cond_2

    move-object v5, v2

    goto :goto_0

    :cond_2
    const/16 v5, 0x65

    new-array v5, v5, [Z

    :goto_0
    if-eqz v4, :cond_4

    array-length v6, v4

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_4

    aget v8, v4, v7

    add-int/lit8 v8, v8, -0x60

    mul-int/lit16 v8, v8, 0x100

    add-int/lit8 v8, v8, 0x54

    add-int/lit8 v9, v8, 0x9

    invoke-static {v1, v8, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->addItems([Z[B)Z

    move-result v8

    if-nez v8, :cond_3

    move-object v14, v2

    goto :goto_2

    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_4
    move-object v14, v5

    :goto_2
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;

    iget v9, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->level:I

    iget v10, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->x:I

    iget v11, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->y:I

    iget v12, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->facing:I

    iget v13, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->party:I

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;->engaged([B)Z

    move-result v15

    invoke-static/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;->decode([B[B)Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

    move-result-object v16

    move-object v8, v2

    invoke-direct/range {v8 .. v16}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;-><init>(IIIII[ZZLcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;)V

    const/16 v1, 0x540

    const/16 v3, 0x590

    invoke-static {v0, v1, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->access$002(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;[B)[B

    :cond_5
    :goto_3
    return-object v2
.end method

.method static synthetic lambda$readNative$0([BLjava/util/Map;I)I
    .locals 6

    .line 31
    const/16 v0, 0x7dee

    if-ne p2, v0, :cond_0

    const/4 p1, 0x0

    aget-byte p0, p0, p1

    :goto_0
    and-int/lit16 p0, p0, 0xff

    return p0

    :cond_0
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    int-to-long v2, p2

    cmp-long v4, v2, v0

    if-ltz v4, :cond_1

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    array-length v4, v4

    int-to-long v4, v4

    add-long/2addr v4, v0

    cmp-long v4, v2, v4

    if-gez v4, :cond_1

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    sub-long/2addr v2, v0

    long-to-int p1, v2

    aget-byte p0, p0, p1

    goto :goto_0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method static partyPages([BI)[I
    .locals 7

    .line 20
    const/4 v0, 0x6

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->sized([BI)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    new-array v0, p1, [I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, p1, :cond_5

    aget-byte v4, p0, v3

    and-int/lit16 v4, v4, 0xff

    aput v4, v0, v3

    aget v4, v0, v3

    const/16 v5, 0x60

    if-lt v4, v5, :cond_4

    aget v4, v0, v3

    const/16 v5, 0x74

    if-lt v4, v5, :cond_1

    goto :goto_2

    :cond_1
    move v4, v2

    :goto_1
    if-ge v4, v3, :cond_3

    aget v5, v0, v3

    aget v6, v0, v4

    if-ne v5, v6, :cond_2

    return-object v1

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    return-object v1

    :cond_5
    return-object v0
.end method

.method static sized([BI)Z
    .locals 0

    .line 19
    if-eqz p0, :cond_0

    array-length p0, p0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method range(Ljava/util/List;JI)V
    .locals 4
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

    .line 18
    nop

    :goto_0
    if-lez p4, :cond_0

    long-to-int v0, p2

    and-int/lit16 v0, v0, 0xff

    rsub-int v0, v0, 0x100

    invoke-static {p4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->pair:Ljava/lang/reflect/Constructor;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    int-to-long v1, v0

    add-long/2addr p2, v1

    sub-int/2addr p4, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public readNative()Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;
    .locals 36

    .line 23
    move-object/from16 v1, p0

    const-string v2, "Connection interrupted"

    :try_start_0
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->pages:[I

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v5, 0x3b

    const/4 v7, 0x4

    invoke-virtual {v1, v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    const-wide/16 v8, 0x7def

    const/4 v10, 0x1

    invoke-virtual {v1, v4, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    const/4 v11, 0x6

    const-wide/16 v12, 0x7ddc

    invoke-virtual {v1, v4, v12, v13, v11}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    const-wide/16 v14, 0x28

    invoke-virtual {v1, v4, v14, v15, v10}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    const/16 v11, 0x1e

    const-wide/16 v14, 0x110

    invoke-virtual {v1, v4, v14, v15, v11}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    const/16 v11, 0x50

    const-wide/16 v14, 0x540

    invoke-virtual {v1, v4, v14, v15, v11}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    array-length v11, v0

    const/4 v15, 0x0

    :goto_0
    const-wide/16 v18, 0x54

    const-wide/16 v20, 0x100

    if-ge v15, v11, :cond_0

    aget v3, v0, v15

    int-to-long v12, v3

    mul-long v12, v12, v20

    add-long v12, v12, v18

    const/16 v3, 0x9

    invoke-virtual {v1, v4, v12, v13, v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    add-int/lit8 v15, v15, 0x1

    const-wide/16 v12, 0x7ddc

    goto :goto_0

    :cond_0
    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->battleNeeded:Z

    const-wide/16 v11, 0x7ad1

    const-wide/16 v14, 0x7ac4

    const-wide/16 v8, 0x7ad2

    const-wide/16 v5, 0x7ac5

    const/4 v13, 0x5

    if-eqz v3, :cond_1

    invoke-virtual {v1, v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    invoke-virtual {v1, v4, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    const-wide/16 v8, 0x238

    invoke-virtual {v1, v4, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    const-wide/16 v8, 0x7bba

    const/16 v3, 0xcc

    invoke-virtual {v1, v4, v8, v9, v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    invoke-virtual {v1, v4, v14, v15, v13}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    invoke-virtual {v1, v4, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    :cond_1
    const-wide/16 v8, 0x3d

    invoke-virtual {v1, v4, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    const-wide/16 v11, 0x7ddb

    const/4 v3, 0x7

    invoke-virtual {v1, v4, v11, v12, v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    const-wide/16 v11, 0x7dee

    const/4 v3, 0x2

    invoke-virtual {v1, v4, v11, v12, v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    const-wide/16 v11, 0x27

    invoke-virtual {v1, v4, v11, v12, v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->range(Ljava/util/List;JI)V

    .line 24
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->read:Ljava/lang/reflect/Method;

    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->client:Ljava/lang/Object;

    const-wide/16 v27, 0xfa

    invoke-static/range {v27 .. v28}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    filled-new-array {v4, v15}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v13, v14, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    const-wide/16 v13, 0x3b

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-interface {v4, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [B

    const-wide/16 v14, 0x7def

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v4, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [B

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    const-wide/16 v24, 0x7dee

    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v4, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    const-wide/16 v22, 0x7ddc

    invoke-static/range {v22 .. v23}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-interface {v4, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [B

    const-wide/16 v22, 0x7ddb

    invoke-static/range {v22 .. v23}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    .line 25
    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->sized([BI)Z

    move-result v6

    if-eqz v6, :cond_16

    invoke-static {v14, v10}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->sized([BI)Z

    move-result v6

    if-eqz v6, :cond_16

    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->sized([BI)Z

    move-result v6

    if-eqz v6, :cond_16

    invoke-static {v9, v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->sized([BI)Z

    move-result v6

    if-nez v6, :cond_2

    goto/16 :goto_c

    .line 26
    :cond_2
    aget-byte v6, v13, v3

    const/16 v22, 0x0

    aget-byte v8, v8, v22

    if-ne v6, v8, :cond_15

    aget-byte v6, v14, v22

    aget-byte v8, v9, v10

    if-ne v6, v8, :cond_15

    const-wide/16 v16, 0x28

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->sized([BI)Z

    move-result v6

    if-eqz v6, :cond_15

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->sized([BI)Z

    move-result v3

    if-eqz v3, :cond_15

    const-wide/16 v16, 0x28

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    const/4 v6, 0x0

    aget-byte v3, v3, v6

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    aget-byte v8, v8, v10

    if-eq v3, v8, :cond_3

    goto/16 :goto_b

    .line 27
    :cond_3
    const/4 v3, 0x0

    aget-byte v6, v14, v3

    and-int/lit16 v6, v6, 0xff

    invoke-static {v13, v6}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->create([BI)Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;

    move-result-object v6

    if-nez v6, :cond_4

    const-string v0, "Waiting for gameplay"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->status:Ljava/lang/String;

    const/4 v0, 0x0

    new-array v0, v0, [I

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->pages:[I

    const/4 v2, 0x0

    return-object v2

    .line 28
    :cond_4
    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->party:I

    invoke-static {v15, v8}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->partyPages([BI)[I

    move-result-object v8

    if-eqz v8, :cond_5

    invoke-static {v8, v0}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x7

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->sized([BI)Z

    move-result v0

    if-eqz v0, :cond_5

    move v13, v10

    goto :goto_1

    :cond_5
    const/4 v13, 0x0

    :goto_1
    if-eqz v13, :cond_8

    move v0, v13

    const/4 v13, 0x0

    :cond_6
    :goto_2
    iget v11, v6, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->party:I

    if-ge v13, v11, :cond_7

    aget-byte v11, v15, v13

    add-int/lit8 v13, v13, 0x1

    aget-byte v12, v5, v13

    if-eq v11, v12, :cond_6

    const/4 v0, 0x0

    goto :goto_2

    :cond_7
    move v13, v0

    .line 29
    :cond_8
    if-nez v8, :cond_9

    const/4 v0, 0x0

    new-array v3, v0, [I

    goto :goto_3

    :cond_9
    move-object v3, v8

    :goto_3
    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->pages:[I

    if-eqz v13, :cond_a

    const/16 v3, 0x65

    new-array v3, v3, [Z

    goto :goto_4

    :cond_a
    const/4 v3, 0x0

    .line 30
    :goto_4
    if-eqz v13, :cond_d

    array-length v5, v8

    move/from16 v26, v13

    const/4 v11, 0x0

    :goto_5
    if-ge v11, v5, :cond_c

    aget v12, v8, v11

    int-to-long v12, v12

    mul-long v12, v12, v20

    add-long v12, v12, v18

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v4, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [B

    invoke-static {v3, v12}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->addItems([Z[B)Z

    move-result v12

    if-nez v12, :cond_b

    const/16 v26, 0x0

    :cond_b
    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    :cond_c
    move/from16 v13, v26

    .line 31
    :cond_d
    const-wide/16 v11, 0x28

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    const/16 v26, 0x0

    aget-byte v0, v5, v26

    and-int/lit16 v0, v0, 0xff

    const-wide/16 v11, 0x110

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;->engaged(I[B)Z

    move-result v0

    const-wide/16 v11, 0x7ac5

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->sized([BI)Z

    move-result v5

    if-eqz v5, :cond_e

    const-wide/16 v11, 0x7ac4

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    const/4 v8, 0x5

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->sized([BI)Z

    move-result v5

    if-eqz v5, :cond_e

    const-wide/16 v11, 0x7ad2

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->sized([BI)Z

    move-result v5

    if-eqz v5, :cond_e

    const-wide/16 v11, 0x7ad1

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    const/4 v8, 0x5

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->sized([BI)Z

    move-result v5

    if-eqz v5, :cond_e

    goto :goto_6

    :cond_e
    move/from16 v10, v26

    :goto_6
    if-eqz v10, :cond_11

    move/from16 v5, v26

    :goto_7
    if-ge v5, v7, :cond_11

    const-wide/16 v11, 0x7ac5

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    aget-byte v8, v8, v5

    const-wide/16 v14, 0x7ac4

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    add-int/lit8 v17, v5, 0x1

    aget-byte v7, v7, v17

    if-ne v8, v7, :cond_f

    const-wide/16 v7, 0x7ad2

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v4, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    aget-byte v5, v11, v5

    const-wide/16 v11, 0x7ad1

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    aget-byte v7, v7, v17

    if-eq v5, v7, :cond_10

    goto :goto_8

    :cond_f
    const-wide/16 v11, 0x7ad1

    :goto_8
    move/from16 v10, v26

    :cond_10
    move/from16 v5, v17

    const/4 v7, 0x4

    goto :goto_7

    :cond_11
    if-eqz v0, :cond_12

    iget-boolean v5, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->battleNeeded:Z

    if-eqz v5, :cond_12

    if-eqz v10, :cond_12

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$$ExternalSyntheticLambda0;

    invoke-direct {v5, v9, v4}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$$ExternalSyntheticLambda0;-><init>([BLjava/util/Map;)V

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;->decode(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Memory;)Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

    move-result-object v5

    move-object/from16 v35, v5

    goto :goto_9

    :cond_12
    const/16 v35, 0x0

    :goto_9
    iput-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->battleNeeded:Z

    const-string v5, "Live"

    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->status:Ljava/lang/String;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->level:I

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->x:I

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->y:I

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->facing:I

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->party:I

    if-eqz v13, :cond_13

    move-object/from16 v33, v3

    goto :goto_a

    :cond_13
    const/16 v33, 0x0

    :goto_a
    move-object/from16 v27, v5

    move/from16 v28, v7

    move/from16 v29, v8

    move/from16 v30, v9

    move/from16 v31, v10

    move/from16 v32, v6

    move/from16 v34, v0

    invoke-direct/range {v27 .. v35}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;-><init>(IIIII[ZZLcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;)V

    const-wide/16 v6, 0x540

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    const/16 v3, 0x50

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->sized([BI)Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->access$002(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;[B)[B

    :cond_14
    return-object v5

    .line 26
    :cond_15
    :goto_b
    const-string v0, "Entering area"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 25
    :cond_16
    :goto_c
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->status:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x0

    return-object v2

    .line 32
    :catch_0
    move-exception v0

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2
.end method
