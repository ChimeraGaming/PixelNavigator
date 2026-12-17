.class public final Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;
.super Ljava/lang/Object;
.source "SwordsSerpentsState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;
    }
.end annotation


# static fields
.field static final ADDRESSES:[J

.field static final SIZES:[I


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

.field public volatile status:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    const/4 v0, 0x7

    new-array v1, v0, [J

    fill-array-data v1, :array_0

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->ADDRESSES:[J

    .line 24
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->SIZES:[I

    return-void

    :array_0
    .array-data 8
        0x2e
        0x4f
        0x80
        0x2a0
        0x600
        0x680
        0x2d
    .end array-data

    :array_1
    .array-data 4
        0x8
        0x11
        0x30
        0x30
        0x80
        0x80
        0x9
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->ranges:Ljava/util/List;

    .line 22
    const-string v0, "Waiting for Swords and Serpents"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->status:Ljava/lang/String;

    .line 25
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->client:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->read:Ljava/lang/reflect/Method;

    const-string p1, "kotlin.Pair"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/lang/Object;

    const-class v1, Ljava/lang/Object;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->pair:Ljava/lang/reflect/Constructor;

    const/4 p1, 0x0

    :goto_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->ADDRESSES:[J

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->ranges:Ljava/util/List;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->pair:Ljava/lang/reflect/Constructor;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->ADDRESSES:[J

    aget-wide v3, v2, p1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->SIZES:[I

    aget v3, v3, p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static decode([B)Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;
    .locals 16

    .line 34
    move-object/from16 v1, p0

    const/4 v0, 0x0

    if-eqz v1, :cond_b

    array-length v2, v1

    const/16 v3, 0x800

    if-eq v2, v3, :cond_0

    goto/16 :goto_6

    :cond_0
    const/16 v2, 0x35

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v2

    const/16 v3, 0x2e

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v3

    const/16 v4, 0x2f

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v4

    const/16 v5, 0x32

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v5

    const/16 v6, 0x82

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v6

    .line 35
    const/16 v7, 0xf

    if-gt v2, v7, :cond_a

    if-gt v3, v7, :cond_a

    if-gt v4, v7, :cond_a

    const/4 v8, 0x3

    if-gt v5, v8, :cond_a

    const/4 v8, 0x1

    if-lt v6, v8, :cond_a

    const/4 v9, 0x4

    if-gt v6, v9, :cond_a

    const/16 v10, 0x33

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->word([BI)I

    move-result v10

    mul-int/lit16 v11, v2, 0x200

    const v12, 0x9570

    add-int/2addr v11, v12

    if-eq v10, v11, :cond_1

    goto/16 :goto_5

    .line 36
    :cond_1
    const/4 v10, 0x0

    move v11, v10

    :goto_0
    const/4 v12, 0x2

    if-ge v11, v9, :cond_7

    mul-int/lit8 v13, v11, 0x20

    add-int/lit16 v13, v13, 0x600

    add-int/lit8 v14, v13, 0xb

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v14

    if-gt v14, v12, :cond_6

    add-int/lit8 v12, v13, 0x15

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v14

    if-lt v14, v8, :cond_6

    add-int/lit8 v14, v13, 0x9

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v14

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v12

    if-le v14, v12, :cond_2

    goto :goto_3

    :cond_2
    move v12, v10

    :goto_1
    const/4 v14, 0x6

    if-ge v12, v14, :cond_5

    add-int v14, v13, v12

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v15

    const/16 v9, 0x20

    if-lt v15, v9, :cond_4

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v9

    const/16 v14, 0x7e

    if-le v9, v14, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 v12, v12, 0x1

    const/4 v9, 0x4

    goto :goto_1

    :cond_4
    :goto_2
    return-object v0

    :cond_5
    add-int/lit8 v11, v11, 0x1

    const/4 v9, 0x4

    goto :goto_0

    :cond_6
    :goto_3
    return-object v0

    .line 37
    :cond_7
    const/16 v0, 0x83

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v9

    const/16 v0, 0x52

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v0

    const/16 v11, 0x680

    invoke-static {v1, v11}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v11

    and-int/2addr v7, v11

    mul-int/2addr v7, v12

    const/16 v11, 0x4f

    invoke-static {v1, v11}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->word([BI)I

    move-result v11

    if-eqz v11, :cond_9

    if-lt v7, v12, :cond_9

    const/16 v11, 0x1c

    if-gt v7, v11, :cond_9

    if-eq v0, v7, :cond_8

    add-int/2addr v7, v8

    if-ne v0, v7, :cond_9

    :cond_8
    if-lt v9, v8, :cond_9

    const/16 v0, 0x8

    if-gt v9, v0, :cond_9

    move v7, v8

    goto :goto_4

    :cond_9
    move v7, v10

    .line 38
    :goto_4
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    move-object v0, v10

    move-object/from16 v1, p0

    move v8, v9

    invoke-direct/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;-><init>([BIIIIIZI)V

    return-object v10

    .line 35
    :cond_a
    :goto_5
    return-object v0

    .line 34
    :cond_b
    :goto_6
    return-object v0
.end method

.method static u([BI)I
    .locals 0

    .line 31
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method static word([BI)I
    .locals 1

    .line 32
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method public readNative()Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;
    .locals 10

    .line 27
    const-string v0, "Connection interrupted"

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->read:Ljava/lang/reflect/Method;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->client:Ljava/lang/Object;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->ranges:Ljava/util/List;

    const-wide/16 v5, 0xfa

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->ADDRESSES:[J

    array-length v5, v5

    if-ge v4, v5, :cond_2

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->ADDRESSES:[J

    aget-wide v6, v5, v4

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-eqz v5, :cond_1

    array-length v5, v5

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->SIZES:[I

    aget v6, v6, v4

    if-eq v5, v6, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->status:Ljava/lang/String;

    return-object v1

    .line 28
    :cond_2
    const-wide/16 v4, 0x2e

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    const-wide/16 v5, 0x2d

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    move v6, v3

    :cond_3
    const/16 v7, 0x8

    if-ge v6, v7, :cond_4

    aget-byte v7, v4, v6

    add-int/lit8 v6, v6, 0x1

    aget-byte v8, v5, v6

    if-eq v7, v8, :cond_3

    const-string v2, "Entering area"

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->status:Ljava/lang/String;

    return-object v1

    .line 29
    :cond_4
    const/16 v4, 0x800

    new-array v4, v4, [B

    move v5, v3

    :goto_2
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->ADDRESSES:[J

    array-length v6, v6

    if-ge v5, v6, :cond_5

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->ADDRESSES:[J

    aget-wide v7, v6, v5

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->ADDRESSES:[J

    aget-wide v8, v7, v5

    long-to-int v7, v8

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->SIZES:[I

    aget v8, v8, v5

    invoke-static {v6, v3, v4, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_5
    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->decode([B)Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    move-result-object v2

    if-nez v2, :cond_6

    const-string v3, "Waiting for gameplay"

    goto :goto_3

    :cond_6
    const-string v3, "Live"

    :goto_3
    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->status:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 30
    :catch_0
    move-exception v2

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->status:Ljava/lang/String;

    return-object v1
.end method
