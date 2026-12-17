.class public final Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;
.super Ljava/lang/Object;
.source "CotmCoordinates.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;
    }
.end annotation


# static fields
.field private static final ROOM_COUNTS:[I

.field private static final SCALE:F = 0.25f

.field private static final SESSIONS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile left:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->SESSIONS:Ljava/util/Map;

    .line 18
    const/16 v0, 0xf

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->ROOM_COUNTS:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x6
        0x1a
        0x8
        0x19
        0x4
        0x1a
        0x9
        0x1c
        0x1a
        0x18
        0x14
        0x6
        0x15
        0x3
        0x19
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static facingLeft()Z
    .locals 1

    .line 17
    sget-boolean v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->left:Z

    return v0
.end method

.method public static declared-synchronized frame(Ljava/lang/Object;Landroid/graphics/Bitmap;)[F
    .locals 2

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;

    monitor-enter v0

    .line 23
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->frame(Ljava/lang/Object;Landroid/graphics/Bitmap;Ljava/util/Map;)[F

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 23
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized frame(Ljava/lang/Object;Landroid/graphics/Bitmap;Ljava/util/Map;)[F
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;)[F"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const-class v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;

    monitor-enter v2

    .line 28
    const/4 v3, 0x0

    if-nez v1, :cond_0

    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->readBatch(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v4

    goto :goto_0

    .line 27
    :catchall_0
    move-exception v0

    goto/16 :goto_5

    .line 64
    :catch_0
    move-exception v0

    goto/16 :goto_6

    .line 28
    :cond_0
    move-object v4, v1

    .line 29
    :goto_0
    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->playing(Ljava/util/Map;)Z

    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v5, :cond_1

    monitor-exit v2

    return-object v3

    .line 30
    :cond_1
    :try_start_1
    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->SESSIONS:Ljava/util/Map;

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;

    .line 31
    if-nez v5, :cond_4

    .line 32
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->loadRooms(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;

    move-result-object v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 33
    if-nez v5, :cond_2

    monitor-exit v2

    return-object v3

    .line 35
    :cond_2
    :try_start_2
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->readBatch(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v4

    .line 36
    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->playing(Ljava/util/Map;)Z

    move-result v6
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v6, :cond_3

    monitor-exit v2

    return-object v3

    .line 37
    :cond_3
    :try_start_3
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->SESSIONS:Ljava/util/Map;

    invoke-interface {v6, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    :cond_4
    const-wide/32 v6, 0x20253fc

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 40
    const-wide/32 v6, 0x2000034

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 41
    const-wide/32 v7, 0x2023130

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 42
    if-eqz v0, :cond_e

    array-length v7, v0

    const/4 v8, 0x2

    if-ne v7, v8, :cond_e

    if-eqz v6, :cond_e

    array-length v7, v6

    const/16 v9, 0x8

    if-ne v7, v9, :cond_e

    if-eqz v4, :cond_e

    array-length v7, v4

    const/16 v9, 0x40

    if-eq v7, v9, :cond_5

    goto/16 :goto_4

    .line 44
    :cond_5
    const/4 v7, 0x0

    aget-byte v10, v0, v7

    and-int/lit16 v10, v10, 0xff

    const/4 v11, 0x1

    aget-byte v0, v0, v11

    and-int/lit16 v0, v0, 0xff

    .line 45
    sget-object v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->ROOM_COUNTS:[I

    array-length v12, v12

    if-ge v10, v12, :cond_d

    sget-object v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->ROOM_COUNTS:[I

    aget v12, v12, v10

    if-lt v0, v12, :cond_6

    goto/16 :goto_3

    .line 46
    :cond_6
    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->i32([BI)I

    move-result v12

    int-to-float v12, v12

    const/high16 v13, 0x47800000    # 65536.0f

    div-float/2addr v12, v13

    const/4 v14, 0x4

    invoke-static {v6, v14}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->i32([BI)I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v13

    .line 47
    const/16 v13, 0x10

    invoke-static {v4, v13}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->u16([BI)I

    move-result v13

    mul-int/lit8 v13, v13, 0x20

    const/16 v15, 0x12

    invoke-static {v4, v15}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->u16([BI)I

    move-result v15

    mul-int/lit8 v15, v15, 0x20

    .line 48
    if-lez v13, :cond_c

    if-lez v15, :cond_c

    const/high16 v16, -0x3e000000    # -32.0f

    cmpg-float v17, v12, v16

    if-ltz v17, :cond_c

    cmpg-float v16, v6, v16

    if-ltz v16, :cond_c

    add-int/lit8 v13, v13, 0x20

    int-to-float v13, v13

    cmpl-float v13, v12, v13

    if-gtz v13, :cond_c

    add-int/lit8 v15, v15, 0x20

    int-to-float v13, v15

    cmpl-float v13, v6, v13

    if-lez v13, :cond_7

    goto/16 :goto_2

    .line 52
    :cond_7
    iget-object v13, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->x:[[I

    aget-object v13, v13, v10

    aget v13, v13, v0

    mul-int/2addr v13, v9

    add-int/lit16 v13, v13, -0xbc

    .line 53
    iget-object v15, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->y:[[I

    aget-object v15, v15, v10

    aget v15, v15, v0

    mul-int/2addr v15, v9

    const/16 v9, 0x3c

    sub-int/2addr v15, v9

    .line 54
    shl-int/lit8 v16, v10, 0x8

    or-int v3, v16, v0

    .line 55
    iget v14, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->room:I

    if-ne v14, v3, :cond_9

    iget-boolean v14, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->hasPosition:Z

    if-eqz v14, :cond_9

    iget v14, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->playerX:F

    sub-float v14, v12, v14

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v14

    const v16, 0x3dcccccd    # 0.1f

    cmpl-float v14, v14, v16

    if-lez v14, :cond_9

    iget v14, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->playerX:F

    cmpg-float v14, v12, v14

    if-gez v14, :cond_8

    move v14, v11

    goto :goto_1

    :cond_8
    move v14, v7

    :goto_1
    sput-boolean v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->left:Z

    .line 56
    :cond_9
    if-eqz v1, :cond_a

    sget-boolean v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->left:Z

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->playerFacing(Ljava/util/Map;Z)Z

    move-result v1

    sput-boolean v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->left:Z

    .line 57
    :cond_a
    iput v12, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->playerX:F

    iput-boolean v11, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->hasPosition:Z

    .line 58
    iget v1, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->room:I

    if-eq v1, v3, :cond_b

    .line 59
    iput v3, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->room:I

    .line 60
    const-string v1, "CotmCoordinates"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Room "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " at "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ","

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    :cond_b
    int-to-float v1, v10

    int-to-float v0, v0

    int-to-float v3, v13

    const/high16 v5, 0x3e800000    # 0.25f

    mul-float/2addr v12, v5

    add-float/2addr v12, v3

    int-to-float v10, v15

    mul-float/2addr v6, v5

    add-float/2addr v6, v10

    .line 63
    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->u16([BI)I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v5

    add-float/2addr v3, v9

    const/16 v9, 0x3e

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->u16([BI)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v5

    add-float/2addr v10, v4

    const/4 v4, 0x6

    new-array v4, v4, [F

    aput v1, v4, v7

    aput v0, v4, v11

    aput v12, v4, v8

    const/4 v0, 0x3

    aput v6, v4, v0

    const/4 v0, 0x4

    aput v3, v4, v0

    const/4 v0, 0x5

    aput v10, v4, v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 62
    monitor-exit v2

    return-object v4

    .line 49
    :cond_c
    :goto_2
    monitor-exit v2

    const/4 v1, 0x0

    return-object v1

    .line 45
    :cond_d
    :goto_3
    monitor-exit v2

    const/4 v1, 0x0

    return-object v1

    .line 43
    :cond_e
    :goto_4
    monitor-exit v2

    const/4 v1, 0x0

    return-object v1

    .line 27
    :goto_5
    monitor-exit v2

    throw v0

    .line 66
    :goto_6
    monitor-exit v2

    const/4 v1, 0x0

    return-object v1
.end method

.method private static i32([BI)I
    .locals 1

    .line 121
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->u16([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->u16([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method private static loadRooms(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 79
    const-wide/32 v0, 0x866eb08

    const/16 v2, 0x3c

    invoke-static {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->read(Ljava/lang/Object;JI)[B

    move-result-object v0

    .line 80
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 81
    :cond_0
    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->u32([BI)J

    move-result-wide v3

    .line 82
    const/16 v5, 0x38

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->u32([BI)J

    move-result-wide v5

    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->ROOM_COUNTS:[I

    const/16 v8, 0xe

    aget v7, v7, v8

    mul-int/lit8 v7, v7, 0x2

    int-to-long v7, v7

    add-long/2addr v5, v7

    .line 83
    const-wide/32 v7, 0x8000000

    cmp-long v7, v3, v7

    if-ltz v7, :cond_9

    const-wide/32 v7, 0x8800000

    cmp-long v7, v5, v7

    if-gtz v7, :cond_9

    cmp-long v7, v5, v3

    if-lez v7, :cond_9

    sub-long/2addr v5, v3

    const-wide/16 v7, 0x4000

    cmp-long v7, v5, v7

    if-lez v7, :cond_1

    goto/16 :goto_4

    .line 84
    :cond_1
    long-to-int v5, v5

    invoke-static {p0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->read(Ljava/lang/Object;JI)[B

    move-result-object p0

    .line 85
    if-nez p0, :cond_2

    return-object v1

    .line 86
    :cond_2
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;

    invoke-direct {v5, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$1;)V

    .line 87
    move v6, v2

    :goto_0
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->ROOM_COUNTS:[I

    array-length v7, v7

    if-ge v6, v7, :cond_8

    .line 88
    mul-int/lit8 v7, v6, 0x4

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->u32([BI)J

    move-result-wide v7

    sub-long/2addr v7, v3

    .line 89
    const-wide/16 v9, 0x0

    cmp-long v9, v7, v9

    if-ltz v9, :cond_7

    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->ROOM_COUNTS:[I

    aget v9, v9, v6

    mul-int/lit8 v9, v9, 0x2

    int-to-long v9, v9

    add-long/2addr v9, v7

    array-length v11, p0

    int-to-long v11, v11

    cmp-long v9, v9, v11

    if-lez v9, :cond_3

    goto :goto_3

    .line 90
    :cond_3
    iget-object v9, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->x:[[I

    sget-object v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->ROOM_COUNTS:[I

    aget v10, v10, v6

    new-array v10, v10, [I

    aput-object v10, v9, v6

    .line 91
    iget-object v9, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->y:[[I

    sget-object v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->ROOM_COUNTS:[I

    aget v10, v10, v6

    new-array v10, v10, [I

    aput-object v10, v9, v6

    .line 92
    move v9, v2

    :goto_1
    sget-object v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->ROOM_COUNTS:[I

    aget v10, v10, v6

    if-ge v9, v10, :cond_6

    .line 93
    long-to-int v10, v7

    mul-int/lit8 v11, v9, 0x2

    add-int/2addr v10, v11

    .line 94
    aget-byte v11, p0, v10

    and-int/lit16 v11, v11, 0xff

    const/4 v12, 0x1

    add-int/2addr v10, v12

    aget-byte v10, p0, v10

    and-int/lit16 v10, v10, 0xff

    .line 95
    const/4 v13, 0x3

    if-lt v11, v13, :cond_5

    const/16 v13, 0x31

    if-gt v11, v13, :cond_5

    if-lt v10, v12, :cond_5

    const/16 v12, 0x28

    if-le v10, v12, :cond_4

    goto :goto_2

    .line 96
    :cond_4
    iget-object v12, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->x:[[I

    aget-object v12, v12, v6

    aput v11, v12, v9

    .line 97
    iget-object v11, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->y:[[I

    aget-object v11, v11, v6

    aput v10, v11, v9

    .line 92
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 95
    :cond_5
    :goto_2
    return-object v1

    .line 87
    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 89
    :cond_7
    :goto_3
    return-object v1

    .line 100
    :cond_8
    return-object v5

    .line 83
    :cond_9
    :goto_4
    return-object v1
.end method

.method private static playing(Ljava/util/Map;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;)Z"
        }
    .end annotation

    .line 71
    const-wide/32 v0, 0x80000a0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 72
    const-wide/32 v1, 0x20045d8

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    .line 73
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    array-length v2, v0

    const/16 v3, 0x1e

    if-ne v2, v3, :cond_0

    if-eqz p0, :cond_0

    array-length v2, p0

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    aget-byte p0, p0, v1

    const/4 v2, 0x6

    if-ne p0, v2, :cond_0

    new-instance p0, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v4, 0xc

    invoke-direct {p0, v0, v1, v4, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 74
    const-string v2, "DRACULA AGB1"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    new-instance p0, Ljava/lang/String;

    const/4 v2, 0x4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v4, v2, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 75
    const-string v2, "AAME"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x12

    aget-byte p0, v0, p0

    and-int/lit16 p0, p0, 0xff

    const/16 v0, 0x96

    if-ne p0, v0, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    nop

    .line 73
    :goto_0
    return v1
.end method

.method private static read(Ljava/lang/Object;JI)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 104
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "read"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 105
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    .line 106
    if-eqz p0, :cond_0

    array-length p1, p0

    if-ne p1, p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static readBatch(Ljava/lang/Object;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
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

    .line 110
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 111
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 112
    const-wide/32 v2, 0x80000a0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/16 v3, 0x1e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 113
    const-wide/32 v2, 0x20045d8

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 114
    const-wide/32 v2, 0x20253fc

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    const-wide/32 v2, 0x2000034

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/16 v3, 0x8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 116
    const-wide/32 v2, 0x2023130

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/16 v3, 0x40

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v2, Ljava/util/List;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "readBatch"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 118
    const-wide/16 v2, 0x64

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    return-object p0
.end method

.method private static u16([BI)I
    .locals 1

    .line 120
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static u32([BI)J
    .locals 2

    .line 122
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->i32([BI)I

    move-result p0

    int-to-long p0, p0

    const-wide v0, 0xffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method
