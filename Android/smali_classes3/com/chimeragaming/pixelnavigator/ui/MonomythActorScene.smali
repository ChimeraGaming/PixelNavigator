.class public final Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;
.super Ljava/lang/Object;
.source "MonomythActorScene.java"


# static fields
.field private static final BITMAPS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final CONTEXTS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private static final LAST:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "*>;>;"
        }
    .end annotation
.end field

.field private static final ROM:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation
.end field

.field private static batchMethod:Ljava/lang/reflect/Method;

.field private static pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 11
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->CONTEXTS:Ljava/util/WeakHashMap;

    .line 12
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->LAST:Ljava/util/WeakHashMap;

    .line 13
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene$1;

    const/16 v1, 0x40

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene$1;-><init>(IFZ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->BITMAPS:Ljava/util/Map;

    .line 17
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene$2;

    const/16 v1, 0x80

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene$2;-><init>(IFZ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->ROM:Ljava/util/LinkedHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static batch(Ljava/lang/Object;[J[I)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "[J[I)",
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

    .line 19
    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->pair:Ljava/lang/reflect/Constructor;

    if-nez v1, :cond_0

    const-string v1, "kotlin.Pair"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Ljava/lang/Object;

    const-class v3, Ljava/lang/Object;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->pair:Ljava/lang/reflect/Constructor;

    :cond_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->batchMethod:Ljava/lang/reflect/Method;

    if-nez v1, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "readBatch"

    const-class v3, Ljava/util/List;

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->batchMethod:Ljava/lang/reflect/Method;

    :cond_1
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->batchMethod:Ljava/lang/reflect/Method;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->pair:Ljava/lang/reflect/Constructor;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    array-length v5, p1

    if-ge v4, v5, :cond_2

    aget-wide v5, p1, v4

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aget v6, p2, v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    const-wide/16 v4, 0x78

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    .line 21
    nop

    :goto_1
    array-length v0, p1

    if-ge v3, v0, :cond_4

    aget-wide v0, p1, v3

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_3

    array-length v0, v0

    aget v1, p2, v3

    if-ne v0, v1, :cond_3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Incomplete native actor batch"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    return-object p0

    .line 19
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static declared-synchronized decode(II[B[BIIZZ)Landroid/graphics/Bitmap;
    .locals 8

    const-class v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;

    monitor-enter v0

    .line 80
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p3}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->BITMAPS:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    monitor-exit v0

    return-object p1

    :cond_0
    const/16 p1, 0x10

    :try_start_1
    new-array v1, p1, [I

    mul-int v2, p4, p5

    new-array v2, v2, [I

    const/4 v3, 0x1

    move v4, v3

    :goto_0
    if-ge v4, p1, :cond_1

    mul-int/lit8 v5, v4, 0x2

    invoke-static {p3, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v5

    and-int/lit8 v6, v5, 0x1f

    mul-int/lit16 v6, v6, 0xff

    div-int/lit8 v6, v6, 0x1f

    shl-int/2addr v6, p1

    const/high16 v7, -0x1000000

    or-int/2addr v6, v7

    ushr-int/lit8 v7, v5, 0x5

    and-int/lit8 v7, v7, 0x1f

    mul-int/lit16 v7, v7, 0xff

    div-int/lit8 v7, v7, 0x1f

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v6, v7

    ushr-int/lit8 v5, v5, 0xa

    and-int/lit8 v5, v5, 0x1f

    mul-int/lit16 v5, v5, 0xff

    div-int/lit8 v5, v5, 0x1f

    or-int/2addr v5, v6

    aput v5, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 81
    :cond_1
    const/4 p1, 0x0

    move p3, p1

    :goto_1
    if-ge p3, p5, :cond_5

    move v4, p1

    :goto_2
    if-ge v4, p4, :cond_4

    ushr-int/lit8 v5, p3, 0x3

    ushr-int/lit8 v6, p4, 0x3

    mul-int/2addr v5, v6

    ushr-int/lit8 v6, v4, 0x3

    add-int/2addr v5, v6

    mul-int/lit8 v5, v5, 0x20

    and-int/lit8 v6, p3, 0x7

    mul-int/lit8 v6, v6, 0x4

    add-int/2addr v5, v6

    and-int/lit8 v6, v4, 0x7

    ushr-int/2addr v6, v3

    add-int/2addr v5, v6

    aget-byte v5, p2, v5

    and-int/lit8 v6, v4, 0x1

    mul-int/lit8 v6, v6, 0x4

    ushr-int/2addr v5, v6

    and-int/lit8 v5, v5, 0xf

    if-eqz p7, :cond_2

    add-int/lit8 v6, p5, -0x1

    sub-int/2addr v6, p3

    goto :goto_3

    :cond_2
    move v6, p3

    :goto_3
    mul-int/2addr v6, p4

    if-eqz p6, :cond_3

    add-int/lit8 v7, p4, -0x1

    sub-int/2addr v7, v4

    goto :goto_4

    :cond_3
    move v7, v4

    :goto_4
    add-int/2addr v6, v7

    aget v5, v1, v5

    aput v5, v2, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_4
    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    .line 82
    :cond_5
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, p4, p5, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->BITMAPS:Ljava/util/Map;

    invoke-interface {p2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object p1

    .line 79
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static findSlot([BIII)I
    .locals 9

    .line 76
    const/16 v0, 0x8

    filled-new-array {v0, v0}, [I

    move-result-object v1

    const/16 v2, 0x10

    filled-new-array {v2, v2}, [I

    move-result-object v3

    const/16 v4, 0x20

    filled-new-array {v4, v4}, [I

    move-result-object v5

    const/16 v6, 0x40

    filled-new-array {v6, v6}, [I

    move-result-object v7

    filled-new-array {v1, v3, v5, v7}, [[I

    move-result-object v1

    filled-new-array {v2, v0}, [I

    move-result-object v3

    filled-new-array {v4, v0}, [I

    move-result-object v5

    filled-new-array {v4, v2}, [I

    move-result-object v7

    filled-new-array {v6, v4}, [I

    move-result-object v8

    filled-new-array {v3, v5, v7, v8}, [[I

    move-result-object v3

    filled-new-array {v0, v2}, [I

    move-result-object v5

    filled-new-array {v0, v4}, [I

    move-result-object v0

    filled-new-array {v2, v4}, [I

    move-result-object v2

    filled-new-array {v4, v6}, [I

    move-result-object v4

    filled-new-array {v5, v0, v2, v4}, [[I

    move-result-object v0

    filled-new-array {v1, v3, v0}, [[[I

    move-result-object v0

    .line 77
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x80

    if-ge v2, v3, :cond_2

    mul-int/lit8 v3, v2, 0x8

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v4

    add-int/lit8 v5, v3, 0x2

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v5

    add-int/lit8 v3, v3, 0x4

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v3

    ushr-int/lit8 v6, v4, 0xe

    const/4 v7, 0x3

    if-eq v6, v7, :cond_1

    and-int/lit16 v4, v4, 0x300

    const/16 v7, 0x200

    if-eq v4, v7, :cond_1

    const v4, 0xf3ff

    and-int/2addr v3, v4

    and-int/2addr v4, p1

    if-eq v3, v4, :cond_0

    goto :goto_1

    :cond_0
    aget-object v3, v0, v6

    ushr-int/lit8 v4, v5, 0xe

    aget-object v3, v3, v4

    aget v4, v3, v1

    if-ne v4, p2, :cond_1

    const/4 v4, 0x1

    aget v3, v3, v4

    if-ne v3, p3, :cond_1

    return v2

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method public static frame(Ljava/lang/Object;I[BI[B)Landroid/graphics/Bitmap;
    .locals 8

    .line 29
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->CONTEXTS:Ljava/util/WeakHashMap;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->CONTEXTS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x0

    if-nez v1, :cond_0

    return-object p0

    .line 30
    :cond_0
    const/4 v2, 0x0

    const/4 v7, 0x0

    move v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    :try_start_1
    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->image(Landroid/content/Context;Ljava/lang/Object;I[BI[BZ)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    return-object p0

    .line 29
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method private static half([BI)I
    .locals 1

    .line 85
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static image(Landroid/content/Context;Ljava/lang/Object;I[BI[BZ)Landroid/graphics/Bitmap;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p6

    invoke-static/range {p3 .. p4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v5

    add-int/lit8 v6, p4, 0x2

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v6

    add-int/lit8 v7, p4, 0x4

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v7

    add-int/lit8 v8, p4, 0x8

    invoke-static {v3, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->word([BI)J

    move-result-wide v8

    .line 34
    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->rom(J)Z

    move-result v10

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    if-eqz v10, :cond_6

    add-int/lit8 v10, p4, 0x2a

    aget-byte v10, v3, v10

    and-int/lit16 v10, v10, 0xff

    add-int/lit8 v14, p4, 0x2b

    aget-byte v3, v3, v14

    and-int/lit16 v3, v3, 0xff

    int-to-long v14, v10

    const-wide/16 v16, 0x4

    mul-long v14, v14, v16

    add-long/2addr v8, v14

    const/4 v10, 0x4

    invoke-static {v1, v8, v9, v10, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->immutable(Ljava/lang/Object;JIZ)[B

    move-result-object v8

    if-nez v8, :cond_0

    return-object v12

    :cond_0
    invoke-static {v8, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->word([BI)J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->rom(J)Z

    move-result v14

    if-nez v14, :cond_1

    return-object v12

    :cond_1
    int-to-long v14, v3

    mul-long v14, v14, v16

    add-long/2addr v14, v8

    invoke-static {v1, v14, v15, v10, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->immutable(Ljava/lang/Object;JIZ)[B

    move-result-object v14

    if-nez v14, :cond_2

    return-object v12

    :cond_2
    invoke-static {v14, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v14

    const v15, 0xfffd

    if-lt v14, v15, :cond_5

    if-nez v3, :cond_3

    return-object v12

    :cond_3
    sub-int/2addr v3, v11

    int-to-long v14, v3

    mul-long v14, v14, v16

    add-long/2addr v8, v14

    invoke-static {v1, v8, v9, v10, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->immutable(Ljava/lang/Object;JIZ)[B

    move-result-object v1

    if-nez v1, :cond_4

    return-object v12

    :cond_4
    invoke-static {v1, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v1

    goto :goto_0

    :cond_5
    move v1, v14

    goto :goto_0

    :cond_6
    move v1, v13

    .line 35
    :goto_0
    invoke-static {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->frame(Landroid/content/Context;II)[B

    move-result-object v3

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->dimensions(Landroid/content/Context;I)[I

    move-result-object v4

    if-eqz v3, :cond_e

    if-nez v4, :cond_7

    goto :goto_4

    :cond_7
    ushr-int/lit8 v7, v7, 0xc

    and-int/lit8 v7, v7, 0xf

    const/16 v8, 0x20

    mul-int/2addr v7, v8

    add-int/lit8 v9, v7, 0x20

    move-object/from16 v10, p5

    invoke-static {v10, v7, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    const/4 v9, 0x2

    move v10, v11

    :goto_1
    if-ge v9, v8, :cond_9

    aget-byte v14, v7, v9

    if-eqz v14, :cond_8

    move v10, v13

    :cond_8
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_9
    if-eqz v10, :cond_b

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->palette(Landroid/content/Context;I)[B

    move-result-object v0

    if-nez v0, :cond_a

    return-object v12

    :cond_a
    move-object v7, v0

    .line 36
    :cond_b
    and-int/lit16 v0, v5, 0x100

    if-nez v0, :cond_c

    and-int/lit16 v5, v6, 0x1000

    if-eqz v5, :cond_c

    move v8, v11

    goto :goto_2

    :cond_c
    move v8, v13

    :goto_2
    if-nez v0, :cond_d

    and-int/lit16 v0, v6, 0x2000

    if-eqz v0, :cond_d

    move v9, v11

    goto :goto_3

    :cond_d
    move v9, v13

    :goto_3
    aget v5, v4, v13

    aget v6, v4, v11

    move/from16 v0, p2

    move-object v2, v3

    move-object v3, v7

    move v4, v5

    move v5, v6

    move v6, v8

    move v7, v9

    invoke-static/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->decode(II[B[BIIZZ)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 35
    :cond_e
    :goto_4
    return-object v12
.end method

.method private static immutable(Ljava/lang/Object;JIZ)[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 24
    const-wide/16 v0, -0x80

    and-long/2addr v0, p1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->ROM:Ljava/util/LinkedHashMap;

    monitor-enter v2

    :try_start_0
    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->ROM:Ljava/util/LinkedHashMap;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v2, 0x0

    if-nez v3, :cond_2

    if-eqz p4, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v3, 0x80

    invoke-static {p0, v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->read(Ljava/lang/Object;JI)[B

    move-result-object v3

    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->ROM:Ljava/util/LinkedHashMap;

    monitor-enter v4

    :try_start_1
    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->ROM:Ljava/util/LinkedHashMap;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v5, v6, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v4

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_1
    :goto_0
    return-object v2

    .line 25
    :cond_2
    :goto_1
    sub-long/2addr p1, v0

    long-to-int p1, p1

    add-int p2, p1, p3

    array-length v4, v3

    if-gt p2, v4, :cond_3

    invoke-static {v3, p1, p2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    return-object p0

    :cond_3
    const-wide/16 v4, 0x80

    add-long/2addr v0, v4

    rsub-int p2, p1, 0x80

    sub-int v4, p3, p2

    invoke-static {p0, v0, v1, v4, p4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->immutable(Ljava/lang/Object;JIZ)[B

    move-result-object p0

    if-nez p0, :cond_4

    return-object v2

    :cond_4
    new-array p3, p3, [B

    const/4 p4, 0x0

    invoke-static {v3, p1, p3, p4, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length p1, p0

    invoke-static {p0, p4, p3, p2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p3

    .line 24
    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method static synthetic lambda$read$0(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 73
    const-string v0, "getMapY"

    :try_start_0
    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->value(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->value(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return p0
.end method

.method public static read(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
    .locals 55
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 47
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->CONTEXTS:Ljava/util/WeakHashMap;

    monitor-enter v2

    :try_start_0
    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->CONTEXTS:Ljava/util/WeakHashMap;

    invoke-virtual {v3, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/Context;

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const/4 v2, 0x0

    if-nez v3, :cond_0

    return-object v2

    .line 48
    :cond_0
    :try_start_1
    const-string v4, "client"

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    const/4 v4, 0x6

    new-array v5, v4, [J

    fill-array-data v5, :array_0

    new-array v4, v4, [I

    fill-array-data v4, :array_1

    invoke-static {v11, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v4

    const-wide/32 v5, 0x2020601

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    const/4 v12, 0x0

    aget-byte v5, v5, v12

    const/4 v13, 0x2

    and-int/2addr v5, v13

    if-eqz v5, :cond_2

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->LAST:Ljava/util/WeakHashMap;

    monitor-enter v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->LAST:Ljava/util/WeakHashMap;

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_1

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :cond_1
    monitor-exit v2

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v0

    .line 49
    :cond_2
    const-string v5, "getMapGroup"

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->value(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v14

    const-string v5, "getMapNumber"

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->value(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v15

    const-wide/32 v16, 0x2038210

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v10, v5

    check-cast v10, [B

    const/16 v9, 0x1c

    invoke-static {v10, v12, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    const-wide/32 v18, 0x3001240

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, [B

    invoke-static {v7, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->word([BI)J

    move-result-wide v20

    .line 50
    const-wide/32 v5, 0x2000000

    cmp-long v5, v20, v5

    if-ltz v5, :cond_21

    const-wide/16 v5, 0x1ac4

    add-long v5, v20, v5

    const-wide/32 v22, 0x2040000

    cmp-long v5, v5, v22

    if-gtz v5, :cond_21

    .line 51
    const/16 v5, 0x70

    const/16 v6, 0x2b0

    invoke-static {v10, v5, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    const-wide/32 v22, 0x5000200

    invoke-static/range {v22 .. v23}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v22, v5

    check-cast v22, [B

    const-wide/32 v23, 0x7000000

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    const-wide/32 v23, 0x20214d0

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v4, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v9, v4

    check-cast v9, [B

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const-string v23, "com.chimeragaming.pixelnavigator.games.pokemonclover.MapSpriteCategory"

    invoke-static/range {v23 .. v23}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v23, "com.chimeragaming.pixelnavigator.games.pokemonclover.GbaMapSprite"

    invoke-static/range {v23 .. v23}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v13

    sget-object v26, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v27, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v28, Landroid/graphics/Bitmap;

    sget-object v29, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v31, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v32, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    move-object/from16 v30, v2

    filled-new-array/range {v26 .. v32}, [Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v13, v12}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v12

    .line 52
    move-object/from16 v26, v4

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    move-object/from16 v27, v5

    const-string v5, "categoryFor"

    sget-object v28, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    move-object/from16 v29, v7

    filled-new-array/range {v28 .. v28}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    const/4 v5, 0x1

    invoke-virtual {v7, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 53
    move-object/from16 v28, v10

    const/4 v10, 0x0

    :goto_0
    const/16 v5, 0x10

    if-ge v10, v5, :cond_d

    mul-int/lit8 v34, v10, 0x24

    aget-byte v5, v6, v34

    const/16 v30, 0x1

    and-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_b

    add-int/lit8 v5, v34, 0x9

    aget-byte v5, v6, v5

    and-int/lit16 v5, v5, 0xff

    if-ne v5, v15, :cond_b

    add-int/lit8 v5, v34, 0xa

    aget-byte v5, v6, v5

    and-int/lit16 v5, v5, 0xff

    if-eq v5, v14, :cond_3

    :goto_1
    move-object/from16 v39, v4

    move-object/from16 v45, v8

    move-object/from16 v25, v9

    move-object/from16 v4, v26

    move-object/from16 v46, v28

    move-object/from16 v43, v29

    move-object/from16 v29, v2

    move/from16 v28, v10

    move-object/from16 v2, v27

    goto/16 :goto_4

    :cond_3
    add-int/lit8 v35, v34, 0x8

    aget-byte v5, v6, v35

    and-int/lit16 v5, v5, 0xff

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v34, 0x1

    aget-byte v5, v6, v5

    and-int/lit8 v5, v5, 0x20

    if-eqz v5, :cond_4

    goto :goto_1

    .line 54
    :cond_4
    add-int/lit8 v5, v34, 0x4

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v5

    add-int/lit8 v36, v34, 0x23

    move-object/from16 v37, v4

    aget-byte v4, v6, v36

    and-int/lit16 v4, v4, 0xff

    move-object/from16 v36, v6

    const/16 v6, 0x250

    if-ge v5, v6, :cond_a

    const/16 v6, 0x40

    if-lt v4, v6, :cond_5

    :goto_2
    move-object/from16 v45, v8

    move-object/from16 v25, v9

    move-object/from16 v4, v26

    move-object/from16 v46, v28

    move-object/from16 v43, v29

    move-object/from16 v6, v36

    move-object/from16 v39, v37

    move-object/from16 v29, v2

    move/from16 v28, v10

    move-object/from16 v2, v27

    goto/16 :goto_4

    :cond_5
    mul-int/lit8 v31, v4, 0x44

    add-int/lit8 v4, v31, 0x3e

    aget-byte v4, v9, v4

    const/4 v6, 0x3

    and-int/2addr v4, v6

    if-ne v4, v6, :cond_a

    add-int/lit8 v4, v31, 0x2e

    invoke-static {v9, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v4

    int-to-short v4, v4

    if-eq v4, v10, :cond_6

    goto :goto_2

    :cond_6
    add-int/lit8 v4, v31, 0x4

    invoke-static {v9, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v4

    const/16 v32, 0x1

    move/from16 v40, v4

    move-object/from16 v38, v26

    move-object/from16 v39, v37

    move-object v4, v3

    move/from16 v26, v5

    move-object/from16 v54, v27

    move/from16 v27, v6

    move-object/from16 v6, v54

    move-object v5, v11

    move-object/from16 v42, v6

    move-object/from16 v41, v36

    move/from16 v6, v26

    move-object/from16 v44, v7

    move-object/from16 v43, v29

    move-object v7, v9

    move-object/from16 v45, v8

    move/from16 v8, v31

    move-object/from16 v29, v2

    move-object/from16 v25, v9

    const/16 v2, 0x1c

    move-object/from16 v9, v22

    move-object/from16 v46, v28

    move/from16 v28, v10

    move/from16 v10, v32

    invoke-static/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->image(Landroid/content/Context;Ljava/lang/Object;I[BI[BZ)Landroid/graphics/Bitmap;

    move-result-object v49

    if-nez v49, :cond_7

    move-object/from16 v4, v38

    move-object/from16 v6, v41

    move-object/from16 v2, v42

    move-object/from16 v7, v44

    goto/16 :goto_4

    :cond_7
    invoke-virtual/range {v49 .. v49}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual/range {v49 .. v49}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    filled-new-array {v4, v5}, [I

    move-result-object v4

    add-int/lit8 v5, v34, 0x10

    move-object/from16 v6, v41

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v5

    int-to-short v5, v5

    add-int/lit8 v5, v5, -0x7

    add-int/lit8 v7, v34, 0x12

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v7

    int-to-short v7, v7

    add-int/lit8 v7, v7, -0x7

    add-int/lit8 v8, v34, 0x2

    aget-byte v8, v6, v8

    const/4 v9, 0x1

    and-int/2addr v8, v9

    if-eqz v8, :cond_8

    move v8, v9

    goto :goto_3

    :cond_8
    const/4 v8, 0x0

    :goto_3
    aget-byte v10, v6, v35

    and-int/lit16 v10, v10, 0xff

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v47

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v48

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v50

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v7, v44

    invoke-virtual {v7, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v51

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v52

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    filled-new-array/range {v47 .. v53}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v12, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 55
    move/from16 v10, v40

    ushr-int/lit8 v26, v10, 0xa

    and-int/lit8 v2, v26, 0x3

    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->priority(Ljava/lang/Object;I)V

    const/4 v2, 0x0

    aget v9, v4, v2

    const/4 v2, 0x1

    aget v4, v4, v2

    move-object/from16 v2, v42

    invoke-static {v2, v10, v9, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->findSlot([BIII)I

    move-result v4

    if-ltz v4, :cond_9

    const-string v9, "setLiveOamSlot"

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v10}, [Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v13, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v9, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    :cond_9
    move-object/from16 v4, v38

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v8, :cond_c

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v8, "latestPlayerFacingDirection"

    invoke-virtual {v5, v8}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    const/4 v8, 0x1

    invoke-virtual {v5, v8}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    add-int/lit8 v34, v34, 0x18

    aget-byte v8, v6, v34

    and-int/lit8 v8, v8, 0xf

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v1, v8}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_4

    .line 54
    :cond_a
    move-object/from16 v45, v8

    move-object/from16 v25, v9

    move-object/from16 v4, v26

    move-object/from16 v46, v28

    move-object/from16 v43, v29

    move-object/from16 v6, v36

    move-object/from16 v39, v37

    move-object/from16 v29, v2

    move/from16 v28, v10

    move-object/from16 v2, v27

    goto :goto_4

    .line 53
    :cond_b
    move-object/from16 v39, v4

    move-object/from16 v45, v8

    move-object/from16 v25, v9

    move-object/from16 v4, v26

    move-object/from16 v46, v28

    move-object/from16 v43, v29

    move-object/from16 v29, v2

    move/from16 v28, v10

    move-object/from16 v2, v27

    :cond_c
    :goto_4
    add-int/lit8 v10, v28, 0x1

    move-object/from16 v27, v2

    move-object/from16 v26, v4

    move-object/from16 v9, v25

    move-object/from16 v2, v29

    move-object/from16 v4, v39

    move-object/from16 v29, v43

    move-object/from16 v8, v45

    move-object/from16 v28, v46

    const/4 v5, 0x1

    goto/16 :goto_0

    .line 58
    :cond_d
    move-object/from16 v39, v4

    move-object/from16 v45, v8

    move-object/from16 v4, v26

    move-object/from16 v46, v28

    move-object/from16 v43, v29

    const/16 v27, 0x3

    move-object/from16 v29, v2

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    const-string v8, "isPlayer"

    const/4 v9, 0x0

    new-array v10, v9, [Ljava/lang/Class;

    invoke-virtual {v13, v8, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    new-array v10, v9, [Ljava/lang/Object;

    invoke-virtual {v8, v6, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_e

    const/4 v2, 0x1

    goto :goto_5

    :cond_f
    const/4 v2, 0x0

    .line 59
    :goto_5
    if-nez v2, :cond_11

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->LAST:Ljava/util/WeakHashMap;

    monitor-enter v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :try_start_4
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->LAST:Ljava/util/WeakHashMap;

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_10

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :cond_10
    monitor-exit v2

    return-object v0

    :catchall_1
    move-exception v0

    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw v0

    .line 60
    :cond_11
    const-wide/16 v8, 0x8

    add-long v8, v20, v8

    const-wide/16 v25, 0x1144

    add-long v20, v20, v25

    const/4 v2, 0x4

    new-array v6, v2, [J

    const/4 v10, 0x0

    aput-wide v16, v6, v10

    const/4 v10, 0x1

    aput-wide v8, v6, v10

    const/4 v10, 0x2

    aput-wide v18, v6, v10

    aput-wide v20, v6, v27

    const/16 v10, 0x980

    const/4 v5, 0x2

    const/16 v13, 0x1c

    filled-new-array {v13, v5, v2, v10}, [I

    move-result-object v5

    invoke-static {v11, v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v5

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 61
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    move-object/from16 v9, v45

    invoke-static {v9, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v8

    if-eqz v8, :cond_20

    const/4 v8, 0x0

    aget-byte v10, v6, v8

    and-int/lit16 v8, v10, 0xff

    if-ne v8, v14, :cond_20

    const/4 v8, 0x1

    aget-byte v6, v6, v8

    and-int/lit16 v6, v6, 0xff

    if-ne v6, v15, :cond_20

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    move-object/from16 v8, v43

    invoke-static {v8, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v6

    if-eqz v6, :cond_20

    .line 62
    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v9, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->word([BI)J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->rom(J)Z

    move-result v6

    if-eqz v6, :cond_12

    const/4 v6, 0x1

    invoke-static {v11, v8, v9, v2, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->immutable(Ljava/lang/Object;JIZ)[B

    move-result-object v2

    goto :goto_6

    :cond_12
    const/4 v2, 0x0

    :goto_6
    if-nez v2, :cond_13

    const/4 v2, 0x0

    goto :goto_7

    :cond_13
    const/4 v6, 0x0

    aget-byte v2, v2, v6

    and-int/lit16 v2, v2, 0xff

    const/16 v6, 0x50

    invoke-static {v6, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 63
    :goto_7
    const/4 v6, 0x0

    :goto_8
    if-ge v6, v2, :cond_1f

    mul-int/lit8 v8, v6, 0x18

    aget-byte v9, v5, v8

    and-int/lit16 v9, v9, 0xff

    if-eqz v9, :cond_1e

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    move-object/from16 v11, v39

    invoke-interface {v11, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_15

    :cond_14
    :goto_9
    move/from16 v21, v2

    move-object/from16 v25, v3

    move-object/from16 v39, v11

    move-object v10, v12

    move-object/from16 v8, v29

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v13, 0x0

    const/16 v27, 0x250

    goto/16 :goto_c

    :cond_15
    add-int/lit8 v10, v8, 0x14

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v10

    if-eqz v10, :cond_16

    const/16 v13, 0x1000

    if-ge v10, v13, :cond_14

    div-int/lit8 v13, v10, 0x8

    add-int/lit16 v13, v13, 0x780

    aget-byte v13, v5, v13

    and-int/lit8 v10, v10, 0x7

    const/4 v14, 0x1

    shl-int v10, v14, v10

    and-int/2addr v10, v13

    if-eqz v10, :cond_16

    goto :goto_9

    .line 64
    :cond_16
    add-int/lit8 v10, v8, 0x2

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v10

    const/16 v15, 0x250

    if-lt v10, v15, :cond_17

    :goto_a
    move/from16 v21, v2

    move-object/from16 v25, v3

    move-object/from16 v39, v11

    move-object v10, v12

    move/from16 v27, v15

    move-object/from16 v8, v29

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v13, 0x0

    goto/16 :goto_c

    :cond_17
    const/4 v13, 0x0

    invoke-static {v3, v10, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->frame(Landroid/content/Context;II)[B

    move-result-object v16

    invoke-static {v3, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->palette(Landroid/content/Context;I)[B

    move-result-object v17

    invoke-static {v3, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->dimensions(Landroid/content/Context;I)[I

    move-result-object v13

    if-eqz v16, :cond_1d

    if-eqz v17, :cond_1d

    if-nez v13, :cond_18

    goto :goto_a

    .line 65
    :cond_18
    add-int/lit8 v14, v8, 0x4

    invoke-static {v5, v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v14

    int-to-short v14, v14

    add-int/lit8 v15, v8, 0x6

    invoke-static {v5, v15}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v15

    int-to-short v15, v15

    if-ltz v14, :cond_1c

    if-gez v15, :cond_19

    move/from16 v21, v2

    move-object/from16 v25, v3

    move-object/from16 v39, v11

    move-object v10, v12

    move-object/from16 v8, v29

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v13, 0x0

    const/16 v27, 0x250

    goto/16 :goto_c

    .line 68
    :cond_19
    move/from16 v21, v2

    const/16 v2, 0x60

    move-object/from16 v25, v3

    move-object/from16 v39, v11

    move-object/from16 v26, v12

    move-object/from16 v3, v46

    invoke-static {v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->word([BI)J

    move-result-wide v11

    long-to-int v2, v11

    const/16 v11, 0x64

    invoke-static {v3, v11}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->word([BI)J

    move-result-wide v11

    long-to-int v11, v11

    const-string v12, "getX"

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->value(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v12

    add-int/lit8 v12, v12, -0x7

    int-to-float v12, v12

    move-object/from16 v46, v3

    int-to-float v3, v2

    const/high16 v18, 0x41800000    # 16.0f

    div-float v3, v3, v18

    add-float/2addr v12, v3

    invoke-static {v2}, Ljava/lang/Integer;->signum(I)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v12, v2

    const-string v2, "getY"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->value(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, -0x7

    int-to-float v2, v2

    int-to-float v3, v11

    div-float v3, v3, v18

    add-float/2addr v2, v3

    invoke-static {v11}, Ljava/lang/Integer;->signum(I)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    .line 69
    int-to-float v3, v14

    sub-float/2addr v3, v12

    mul-float v3, v3, v18

    const/4 v11, 0x0

    aget v12, v13, v11

    const/16 v11, 0x10

    rsub-int/lit8 v12, v12, 0x10

    int-to-float v12, v12

    const/high16 v19, 0x40000000    # 2.0f

    div-float v12, v12, v19

    add-float/2addr v3, v12

    int-to-float v12, v15

    sub-float/2addr v12, v2

    mul-float v12, v12, v18

    add-float v12, v12, v18

    const/4 v2, 0x1

    aget v11, v13, v2

    int-to-float v2, v11

    sub-float/2addr v12, v2

    const/high16 v2, 0x43700000    # 240.0f

    cmpg-float v2, v3, v2

    if-gez v2, :cond_1a

    const/4 v2, 0x0

    aget v11, v13, v2

    int-to-float v2, v11

    add-float/2addr v3, v2

    const/4 v2, 0x0

    cmpl-float v2, v3, v2

    if-lez v2, :cond_1a

    const/high16 v2, 0x43200000    # 160.0f

    cmpg-float v2, v12, v2

    if-gez v2, :cond_1a

    const/4 v2, 0x1

    aget v3, v13, v2

    int-to-float v2, v3

    add-float/2addr v12, v2

    const/4 v2, 0x0

    cmpl-float v2, v12, v2

    if-lez v2, :cond_1a

    move-object/from16 v10, v26

    move-object/from16 v8, v29

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v13, 0x0

    const/16 v27, 0x250

    goto/16 :goto_c

    .line 70
    :cond_1a
    const/4 v2, 0x0

    aget v3, v13, v2

    const/4 v2, 0x1

    aget v18, v13, v2

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/4 v11, 0x0

    move v13, v10

    move v12, v14

    move v14, v11

    move v11, v15

    const/16 v27, 0x250

    move-object/from16 v15, v16

    move-object/from16 v16, v17

    move/from16 v17, v3

    invoke-static/range {v13 .. v20}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->decode(II[B[BIIZZ)Landroid/graphics/Bitmap;

    move-result-object v32

    add-int/lit8 v8, v8, 0x10

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->word([BI)J

    move-result-wide v13

    const-wide/32 v15, 0x82aa3e1

    cmp-long v3, v13, v15

    if-nez v3, :cond_1b

    const-string v3, "PICKUP"

    move-object/from16 v8, v29

    invoke-virtual {v8, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v13, 0x0

    invoke-virtual {v3, v13}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    goto :goto_b

    :cond_1b
    move-object/from16 v8, v29

    const/4 v13, 0x0

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v7, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    :goto_b
    move-object/from16 v34, v3

    .line 71
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v31

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v33

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v35

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v36

    filled-new-array/range {v30 .. v36}, [Ljava/lang/Object;

    move-result-object v9

    move-object/from16 v10, v26

    invoke-virtual {v10, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 65
    :cond_1c
    move/from16 v21, v2

    move-object/from16 v25, v3

    move-object/from16 v39, v11

    move-object v10, v12

    move-object/from16 v8, v29

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v13, 0x0

    const/16 v27, 0x250

    goto :goto_c

    .line 64
    :cond_1d
    move/from16 v21, v2

    move-object/from16 v25, v3

    move-object/from16 v39, v11

    move-object v10, v12

    move/from16 v27, v15

    move-object/from16 v8, v29

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v13, 0x0

    goto :goto_c

    .line 63
    :cond_1e
    move/from16 v21, v2

    move-object/from16 v25, v3

    move-object v10, v12

    move-object/from16 v8, v29

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v13, 0x0

    const/16 v27, 0x250

    :goto_c
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v29, v8

    move-object v12, v10

    move/from16 v2, v21

    move-object/from16 v3, v25

    goto/16 :goto_8

    .line 73
    :cond_1f
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v4, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->LAST:Ljava/util/WeakHashMap;

    monitor-enter v2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :try_start_6
    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->LAST:Ljava/util/WeakHashMap;

    invoke-virtual {v3, v1, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v2

    return-object v0

    :catchall_2
    move-exception v0

    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :try_start_7
    throw v0

    .line 61
    :cond_20
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Native actors changed map during read"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 50
    :cond_21
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Native map unavailable"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    .line 74
    :catch_0
    move-exception v0

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->LAST:Ljava/util/WeakHashMap;

    monitor-enter v3

    :try_start_8
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->LAST:Ljava/util/WeakHashMap;

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_22

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :cond_22
    monitor-exit v3

    return-object v0

    :catchall_3
    move-exception v0

    monitor-exit v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    throw v0

    .line 47
    :catchall_4
    move-exception v0

    :try_start_9
    monitor-exit v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    throw v0

    nop

    :array_0
    .array-data 8
        0x2020601
        0x2038210
        0x3001240
        0x5000200
        0x7000000
        0x20214d0
    .end array-data

    :array_1
    .array-data 4
        0x1
        0x2b0
        0x4
        0x200
        0x400
        0x1100
    .end array-data
.end method

.method private static read(Ljava/lang/Object;JI)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 44
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "read"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    if-eqz p0, :cond_0

    array-length p1, p0

    if-ne p1, p3, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Incomplete native actor frame"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static register(Ljava/lang/Object;)V
    .locals 6

    .line 40
    :try_start_0
    const-string v0, "config"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "pokemon_monomyth"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getGameId"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 41
    :cond_0
    const-string v0, "sceneReader"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->CONTEXTS:Ljava/util/WeakHashMap;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->CONTEXTS:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0, p0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 42
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 43
    return-void
.end method

.method private static rom(J)Z
    .locals 2

    .line 84
    const-wide/32 v0, 0x8000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    const-wide/32 v0, 0xa000000

    cmp-long p0, p0, v0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static value(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private static word([BI)J
    .locals 4

    .line 86
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->half([BI)I

    move-result p0

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method
