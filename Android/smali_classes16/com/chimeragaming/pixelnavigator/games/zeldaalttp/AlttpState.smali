.class public final Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;
.super Ljava/lang/Object;
.source "AlttpState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;
    }
.end annotation


# instance fields
.field public backgroundRevision:J

.field private final client:Ljava/lang/Object;

.field private final graphicsHashes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private previous:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

.field private final read:Ljava/lang/reflect/Method;

.field public recognizedGame:Z

.field private scanCursor:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->graphicsHashes:Ljava/util/Map;

    .line 17
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->client:Ljava/lang/Object;

    .line 18
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->pair:Ljava/lang/reflect/Constructor;

    .line 19
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->read:Ljava/lang/reflect/Method;

    .line 20
    return-void
.end method

.method private batch(Ljava/util/List;)Ljava/util/Map;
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

    .line 22
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->client:Ljava/lang/Object;

    const-wide/16 v2, 0x96

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1
.end method

.method public static decode([B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;
    .locals 21

    .line 97
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    const/16 v4, 0x20

    move-object/from16 v5, p0

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->valid([BI)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_c

    const/16 v6, 0x200

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->valid([BI)Z

    move-result v6

    if-eqz v6, :cond_c

    const/16 v6, 0x160

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->valid([BI)Z

    move-result v8

    if-eqz v8, :cond_c

    .line 98
    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->valid([BI)Z

    move-result v4

    if-eqz v4, :cond_c

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->valid([BI)Z

    move-result v8

    if-nez v8, :cond_0

    goto/16 :goto_3

    .line 99
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->headerValid([B)Z

    move-result v5

    if-nez v5, :cond_1

    return-object v7

    .line 100
    :cond_1
    const/16 v5, 0x5c

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v9

    .line 101
    const/4 v5, 0x7

    if-eq v9, v5, :cond_2

    const/16 v5, 0x9

    if-eq v9, v5, :cond_2

    const/16 v5, 0xb

    if-ne v9, v5, :cond_3

    :cond_2
    const/16 v5, 0x5d

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v5

    if-eqz v5, :cond_4

    :cond_3
    return-object v7

    .line 102
    :cond_4
    const/16 v5, 0x62

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v5

    const/4 v8, 0x0

    if-eqz v5, :cond_5

    move v10, v4

    goto :goto_0

    :cond_5
    move v10, v8

    .line 103
    :goto_0
    const/16 v5, 0x1e6

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->word([BI)I

    move-result v11

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->word([BI)I

    move-result v12

    .line 104
    if-eqz v10, :cond_6

    const/16 v5, 0x180

    if-ge v11, v5, :cond_7

    :cond_6
    if-nez v10, :cond_8

    const/16 v5, 0x90

    if-lt v12, v5, :cond_8

    :cond_7
    return-object v7

    .line 105
    :cond_8
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 106
    move v6, v8

    :goto_1
    const/16 v7, 0x10

    if-ge v6, v7, :cond_b

    add-int/lit16 v7, v6, 0xd0

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v7

    if-eqz v7, :cond_a

    .line 107
    add-int/lit16 v7, v6, 0x120

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v15

    .line 108
    const/16 v7, 0xf9

    if-lt v15, v7, :cond_9

    goto :goto_2

    .line 109
    :cond_9
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;

    add-int/lit8 v13, v6, 0x10

    invoke-static {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v13

    add-int/lit8 v14, v6, 0x30

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v14

    mul-int/lit16 v14, v14, 0x100

    add-int v16, v13, v14

    .line 110
    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v13

    add-int/lit8 v14, v6, 0x20

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v14

    mul-int/lit16 v14, v14, 0x100

    add-int v17, v13, v14

    add-int/lit16 v13, v6, 0x150

    invoke-static {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v18

    add-int/lit16 v13, v6, 0x80

    invoke-static {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v19

    move-object v13, v7

    move v14, v6

    invoke-direct/range {v13 .. v19}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;-><init>(IIIIII)V

    .line 109
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    :cond_a
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 112
    :cond_b
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    const/16 v6, 0x76

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->word([BI)I

    move-result v13

    .line 113
    invoke-static {v2, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->word([BI)I

    move-result v14

    const/16 v6, 0xc

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->word([BI)I

    move-result v15

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->word([BI)I

    move-result v16

    const/16 v6, 0x8

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->word([BI)I

    move-result v17

    .line 114
    invoke-static {v3, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v18

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v19

    move-object v8, v1

    move-object/from16 v20, v5

    invoke-direct/range {v8 .. v20}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;-><init>(IZIIIIIIIIILjava/util/List;)V

    .line 112
    return-object v1

    .line 98
    :cond_c
    :goto_3
    return-object v7
.end method

.method private static headerValid([B)Z
    .locals 5

    .line 117
    const/16 v0, 0x20

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->valid([BI)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 118
    :cond_0
    aget-byte v0, p0, v1

    const/16 v2, 0x47

    if-ne v0, v2, :cond_1

    const/4 v0, 0x1

    aget-byte v2, p0, v0

    const/16 v3, 0x42

    if-ne v2, v3, :cond_1

    const/4 v2, 0x2

    aget-byte v2, p0, v2

    const/16 v3, 0x41

    if-ne v2, v3, :cond_1

    const/4 v2, 0x3

    aget-byte v2, p0, v2

    const/16 v4, 0x5a

    if-ne v2, v4, :cond_1

    const/16 v2, 0xc

    aget-byte v2, p0, v2

    if-ne v2, v3, :cond_1

    const/16 v2, 0xd

    aget-byte v2, p0, v2

    if-ne v2, v4, :cond_1

    const/16 v2, 0xe

    aget-byte v2, p0, v2

    const/16 v3, 0x4c

    if-ne v2, v3, :cond_1

    const/16 v2, 0xf

    aget-byte v2, p0, v2

    const/16 v3, 0x45

    if-ne v2, v3, :cond_1

    const/16 v2, 0x1c

    aget-byte p0, p0, v2

    if-nez p0, :cond_1

    move v1, v0

    :cond_1
    return v1
.end method

.method private observe(J[BI)V
    .locals 0

    .line 64
    invoke-static {p3, p4}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->valid([BI)Z

    move-result p4

    if-nez p4, :cond_0

    return-void

    .line 65
    :cond_0
    invoke-static {p3}, Ljava/util/Arrays;->hashCode([B)I

    move-result p3

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->graphicsHashes:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p4, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 66
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-eq p1, p3, :cond_1

    iget-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->backgroundRevision:J

    const-wide/16 p3, 0x1

    add-long/2addr p1, p3

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->backgroundRevision:J

    .line 67
    :cond_1
    return-void
.end method

.method private request(Ljava/util/List;JI)V
    .locals 1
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

    .line 25
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->pair:Ljava/lang/reflect/Constructor;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 26
    return-void
.end method

.method private static u([BI)I
    .locals 0

    .line 123
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private static valid([BI)Z
    .locals 0

    .line 122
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

.method private static word([BI)I
    .locals 1

    .line 124
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result p0

    mul-int/lit16 p0, p0, 0x100

    add-int/2addr v0, p0

    return v0
.end method


# virtual methods
.method public background(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;I)[I
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 69
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 70
    const-wide/32 v3, 0x6000000

    move-wide v5, v3

    :goto_0
    const-wide/32 v7, 0x6010000

    cmp-long v7, v5, v7

    const-wide/16 v8, 0x4000

    const/16 v10, 0x4000

    if-gez v7, :cond_0

    invoke-direct {v0, v2, v5, v6, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->request(Ljava/util/List;JI)V

    add-long/2addr v5, v8

    goto :goto_0

    .line 71
    :cond_0
    const-wide/32 v5, 0x5000000

    const/16 v7, 0x200

    invoke-direct {v0, v2, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->request(Ljava/util/List;JI)V

    const-wide/32 v11, 0x4000000

    const/16 v13, 0x60

    invoke-direct {v0, v2, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->request(Ljava/util/List;JI)V

    .line 72
    iget-boolean v14, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->indoors:Z

    const-wide/32 v11, 0x201c000

    const-wide/32 v5, 0x2018000

    if-nez v14, :cond_1

    invoke-direct {v0, v2, v5, v6, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->request(Ljava/util/List;JI)V

    invoke-direct {v0, v2, v11, v12, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->request(Ljava/util/List;JI)V

    .line 73
    :cond_1
    const-wide/32 v11, 0x3002b80

    invoke-direct {v0, v2, v11, v12, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->request(Ljava/util/List;JI)V

    .line 74
    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v2

    .line 75
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v2, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    const/high16 v12, 0x10000

    new-array v12, v12, [B

    .line 76
    invoke-static {v11, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->valid([BI)Z

    move-result v14

    const/16 v16, 0x0

    if-eqz v14, :cond_d

    const/16 v14, 0x5c

    invoke-static {v11, v14}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v14

    iget v15, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->module:I

    if-ne v14, v15, :cond_d

    const/16 v14, 0x5d

    invoke-static {v11, v14}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v14

    if-nez v14, :cond_d

    .line 77
    const/16 v14, 0x62

    invoke-static {v11, v14}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v14

    const/4 v15, 0x0

    if-eqz v14, :cond_2

    const/4 v14, 0x1

    goto :goto_1

    :cond_2
    move v14, v15

    :goto_1
    iget-boolean v5, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->indoors:Z

    if-ne v14, v5, :cond_d

    const/16 v5, 0x1e6

    invoke-static {v11, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->word([BI)I

    move-result v5

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->room:I

    if-ne v5, v6, :cond_d

    .line 78
    const/16 v5, 0x160

    invoke-static {v11, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->word([BI)I

    move-result v5

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->area:I

    if-ne v5, v6, :cond_d

    const/16 v5, 0x76

    invoke-static {v11, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->word([BI)I

    move-result v5

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->map:I

    if-eq v5, v6, :cond_3

    goto/16 :goto_7

    .line 79
    :cond_3
    move v5, v15

    :goto_2
    const/4 v6, 0x4

    if-ge v5, v6, :cond_5

    .line 80
    int-to-long v13, v5

    mul-long/2addr v13, v8

    add-long/2addr v13, v3

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->valid([BI)Z

    move-result v13

    if-nez v13, :cond_4

    return-object v16

    .line 81
    :cond_4
    mul-int/lit16 v13, v5, 0x4000

    invoke-static {v6, v15, v12, v13, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 79
    add-int/lit8 v5, v5, 0x1

    const/16 v13, 0x60

    goto :goto_2

    .line 83
    :cond_5
    const-wide/32 v3, 0x5000000

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    const-wide/32 v4, 0x4000000

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 84
    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->valid([BI)Z

    move-result v5

    if-eqz v5, :cond_c

    const/16 v5, 0x60

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->valid([BI)Z

    move-result v5

    if-nez v5, :cond_6

    goto/16 :goto_6

    .line 85
    :cond_6
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->graphicsHashes:Ljava/util/Map;

    const-wide/32 v7, 0x5000000

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static {v3}, Ljava/util/Arrays;->hashCode([B)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v5, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->indoors:Z

    const-wide/16 v7, 0x1000

    if-eqz v1, :cond_8

    .line 87
    nop

    :goto_3
    if-ge v15, v6, :cond_7

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->graphicsHashes:Ljava/util/Map;

    int-to-long v9, v15

    mul-long/2addr v9, v7

    const-wide/32 v13, 0x600c000

    add-long/2addr v9, v13

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    mul-int/lit16 v5, v15, 0x1000

    const v9, 0xc000

    add-int/2addr v9, v5

    const v10, 0xd000

    add-int/2addr v5, v10

    invoke-static {v12, v9, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([B)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v15, v15, 0x1

    goto :goto_3

    .line 88
    :cond_7
    invoke-static {v12, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground;->dungeon([B[B[B)[I

    move-result-object v1

    return-object v1

    .line 90
    :cond_8
    const v1, 0x8000

    new-array v1, v1, [B

    const-wide/32 v5, 0x2018000

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    const-wide/32 v13, 0x201c000

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 91
    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->valid([BI)Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-static {v2, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->valid([BI)Z

    move-result v6

    if-nez v6, :cond_9

    goto :goto_5

    .line 92
    :cond_9
    invoke-static {v5, v15, v1, v15, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v2, v15, v1, v10, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 93
    nop

    :goto_4
    const/16 v2, 0x8

    if-ge v15, v2, :cond_a

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->graphicsHashes:Ljava/util/Map;

    int-to-long v5, v15

    mul-long/2addr v5, v7

    const-wide/32 v9, 0x2018000

    add-long/2addr v5, v9

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    mul-int/lit16 v6, v15, 0x1000

    add-int/lit8 v15, v15, 0x1

    mul-int/lit16 v11, v15, 0x1000

    invoke-static {v1, v6, v11}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    invoke-static {v6}, Ljava/util/Arrays;->hashCode([B)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 94
    :cond_a
    move/from16 v2, p2

    invoke-static {v12, v3, v4, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpBackground;->world([B[B[B[BI)[I

    move-result-object v1

    return-object v1

    .line 91
    :cond_b
    :goto_5
    return-object v16

    .line 84
    :cond_c
    :goto_6
    return-object v16

    .line 78
    :cond_d
    :goto_7
    return-object v16
.end method

.method public read()Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 29
    const-wide/32 v2, 0x80000a0

    .line 42
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 29
    const/16 v5, 0x20

    invoke-direct {v0, v1, v2, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->request(Ljava/util/List;JI)V

    .line 30
    const-wide/32 v2, 0x3002b80

    .line 43
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 30
    const/16 v7, 0x200

    invoke-direct {v0, v1, v2, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->request(Ljava/util/List;JI)V

    .line 31
    const-wide/32 v8, 0x3003102

    const/16 v10, 0x160

    invoke-direct {v0, v1, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->request(Ljava/util/List;JI)V

    .line 32
    const-wide/32 v11, 0x30038e4

    invoke-direct {v0, v1, v11, v12, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->request(Ljava/util/List;JI)V

    .line 33
    const-wide/32 v13, 0x300388e

    const/4 v5, 0x1

    invoke-direct {v0, v1, v13, v14, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->request(Ljava/util/List;JI)V

    .line 34
    const-wide/32 v2, 0x3002ec9

    invoke-direct {v0, v1, v2, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->request(Ljava/util/List;JI)V

    .line 35
    const-wide/32 v2, 0x3002e82

    const/16 v15, 0xc

    invoke-direct {v0, v1, v2, v3, v15}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->request(Ljava/util/List;JI)V

    .line 36
    nop

    .line 37
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->previous:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    const/16 v15, 0x1000

    const-wide/32 v2, 0x5000000

    if-eqz v10, :cond_2

    .line 38
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->previous:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    iget-boolean v10, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->indoors:Z

    if-eqz v10, :cond_0

    const-wide/32 v18, 0x600c000

    goto :goto_0

    :cond_0
    const-wide/32 v18, 0x2018000

    :goto_0
    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->scanCursor:I

    add-int/lit8 v5, v10, 0x1

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->scanCursor:I

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->previous:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    iget-boolean v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->indoors:Z

    if-eqz v5, :cond_1

    const/4 v5, 0x4

    goto :goto_1

    :cond_1
    const/16 v5, 0x8

    :goto_1
    rem-int/2addr v10, v5

    int-to-long v13, v10

    const-wide/16 v20, 0x1000

    mul-long v13, v13, v20

    add-long v13, v18, v13

    .line 39
    invoke-direct {v0, v1, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->request(Ljava/util/List;JI)V

    invoke-direct {v0, v1, v2, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->request(Ljava/util/List;JI)V

    goto :goto_2

    .line 37
    :cond_2
    const-wide/16 v13, -0x1

    .line 41
    :goto_2
    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v5

    .line 42
    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->headerValid([B)Z

    move-result v10

    iput-boolean v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->recognizedGame:Z

    .line 43
    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    .line 44
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    const-wide/32 v11, 0x300388e

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v5, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    .line 43
    invoke-static {v4, v10, v8, v9, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->decode([B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    move-result-object v4

    .line 45
    const/4 v8, 0x0

    if-nez v4, :cond_3

    return-object v8

    .line 46
    :cond_3
    const-wide/32 v9, 0x3002ec9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    const/4 v10, 0x0

    if-eqz v9, :cond_4

    array-length v11, v9

    const/4 v12, 0x1

    if-ne v11, v12, :cond_5

    aget-byte v9, v9, v10

    and-int/lit16 v9, v9, 0xff

    goto :goto_3

    :cond_4
    const/4 v12, 0x1

    :cond_5
    const/4 v9, -0x1

    :goto_3
    iput v9, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->theme:I

    .line 47
    const-wide/32 v16, 0x3002e82

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    .line 48
    const/16 v11, 0xc

    invoke-static {v9, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->valid([BI)Z

    move-result v11

    if-eqz v11, :cond_6

    move v11, v10

    :goto_4
    const/4 v12, 0x6

    if-ge v11, v12, :cond_6

    iget-object v12, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->chestLocations:[I

    mul-int/lit8 v8, v11, 0x2

    invoke-static {v9, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->word([BI)I

    move-result v8

    aput v8, v12, v11

    add-int/lit8 v11, v11, 0x1

    const/4 v8, 0x0

    const/4 v12, 0x1

    goto :goto_4

    .line 49
    :cond_6
    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    const/16 v9, 0x158

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->word([BI)I

    move-result v8

    iput v8, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->chestFlags:I

    .line 50
    invoke-interface {v1}, Ljava/util/List;->clear()V

    const-wide/32 v8, 0x3002b80

    invoke-direct {v0, v1, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->request(Ljava/util/List;JI)V

    .line 51
    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 52
    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->valid([BI)Z

    move-result v6

    if-eqz v6, :cond_c

    const/16 v6, 0x5c

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v6

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->module:I

    if-ne v6, v8, :cond_c

    .line 53
    const/16 v6, 0x5d

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v6

    if-nez v6, :cond_c

    const/16 v6, 0x62

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->u([BI)I

    move-result v6

    if-eqz v6, :cond_7

    const/4 v6, 0x1

    goto :goto_5

    :cond_7
    move v6, v10

    :goto_5
    iget-boolean v8, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->indoors:Z

    if-ne v6, v8, :cond_c

    .line 54
    const/16 v6, 0x1e6

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->word([BI)I

    move-result v6

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->room:I

    if-ne v6, v8, :cond_c

    const/16 v6, 0x160

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->word([BI)I

    move-result v6

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->area:I

    if-ne v6, v8, :cond_c

    const/16 v6, 0x76

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->word([BI)I

    move-result v1

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->map:I

    if-eq v1, v6, :cond_8

    goto :goto_8

    .line 56
    :cond_8
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->previous:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    if-eqz v1, :cond_b

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->previous:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->key()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->key()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    goto :goto_6

    .line 58
    :cond_9
    const-wide/16 v8, 0x0

    cmp-long v1, v13, v8

    if-ltz v1, :cond_a

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-direct {v0, v13, v14, v1, v15}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->observe(J[BI)V

    .line 59
    :cond_a
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-direct {v0, v2, v3, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->observe(J[BI)V

    goto :goto_7

    .line 56
    :cond_b
    :goto_6
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->graphicsHashes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    iput v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->scanCursor:I

    .line 61
    :goto_7
    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->previous:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    return-object v4

    .line 55
    :cond_c
    :goto_8
    const/4 v1, 0x0

    return-object v1
.end method
