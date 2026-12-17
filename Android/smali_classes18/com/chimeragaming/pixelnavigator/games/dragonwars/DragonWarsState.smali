.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;
.super Ljava/lang/Object;
.source "DragonWarsState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;
    }
.end annotation


# static fields
.field static final HEIGHT:[I

.field static final WIDTH:[I


# instance fields
.field final client:Ljava/lang/Object;

.field final guards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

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

.field sceneReady:Z

.field public volatile status:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 6
    const/16 v0, 0x20

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->WIDTH:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->HEIGHT:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x32
        0x22
        0x11
        0x12
        0x12
        0x12
        0x12
        0x12
        0x12
        0x10
        0x8
        0xe
        0x10
        0x12
        0x8
        0x10
        0x11
        0x10
        0x8
        0x12
        0xf
        0x10
        0x10
        0x12
        0x8
        0x11
        0x10
        0x22
        0x10
        0x20
        0x8
        0x8
    .end array-data

    :array_1
    .array-data 4
        0x21
        0x22
        0x12
        0x12
        0x11
        0x11
        0x12
        0x12
        0x12
        0x10
        0x8
        0xf
        0x10
        0x11
        0x8
        0x10
        0x12
        0x10
        0x8
        0x12
        0x11
        0x10
        0x10
        0x10
        0x8
        0x11
        0x10
        0x21
        0x10
        0x20
        0x8
        0x8
    .end array-data
.end method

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
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->ranges:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->guards:Ljava/util/List;

    const-string v0, "Waiting for Dragon Wars"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->status:Ljava/lang/String;

    .line 21
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->client:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->read:Ljava/lang/reflect/Method;

    const-string p1, "kotlin.Pair"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/lang/Object;

    const-class v1, Ljava/lang/Object;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/16 v0, 0x0

    const/16 p1, 0x800

    invoke-virtual {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->range(JI)V

    const-wide/16 v0, 0x6000

    const/16 p1, 0x2000

    invoke-virtual {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->range(JI)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->guards:Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/16 v1, 0x6a29

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->guards:Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/16 v1, 0x607

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->guards:Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/16 v1, 0x5f2

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static decode([B[B)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;
    .locals 6

    .line 27
    const/4 v0, 0x0

    if-eqz p0, :cond_7

    array-length v1, p0

    const/16 v2, 0x800

    if-ne v1, v2, :cond_7

    if-eqz p1, :cond_7

    array-length v1, p1

    const/16 v2, 0x2000

    if-eq v1, v2, :cond_0

    goto/16 :goto_3

    :cond_0
    const/16 v1, 0xa2b

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v1

    const/16 v2, 0xa2c

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v2

    const/16 v3, 0x20

    if-ge v1, v3, :cond_7

    const/4 v3, 0x4

    if-ge v2, v3, :cond_7

    const/16 v2, 0x607

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v2

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->WIDTH:[I

    aget v3, v3, v1

    if-ne v2, v3, :cond_7

    const/16 v2, 0x608

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v2

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->HEIGHT:[I

    aget v3, v3, v1

    if-ne v2, v3, :cond_7

    const/16 v2, 0xa29

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v2

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->WIDTH:[I

    aget v3, v3, v1

    if-ge v2, v3, :cond_7

    const/16 v2, 0xa2a

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v2

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->HEIGHT:[I

    aget v1, v3, v1

    if-ge v2, v1, :cond_7

    const/16 v1, 0x5f2

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v1

    const/16 v2, 0xff

    if-eq v1, v2, :cond_1

    goto :goto_3

    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x7

    if-ge v2, v3, :cond_5

    mul-int/lit8 v3, v2, 0x60

    add-int/lit16 v3, v3, 0x100

    add-int/lit8 v3, v3, 0x10

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->word([BI)I

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;

    invoke-direct {v3, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;-><init>([BI)V

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->kind:I

    const/4 v5, 0x6

    if-gt v4, v5, :cond_4

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->name:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_2

    :cond_3
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    return-object v0

    :cond_5
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_3

    :cond_6
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    invoke-direct {v0, p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;-><init>([B[BLjava/util/List;)V

    :cond_7
    :goto_3
    return-object v0
.end method

.method static guard(Ljava/util/Map;J[BII)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;J[BII)Z"
        }
    .end annotation

    .line 25
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    const/4 p1, 0x0

    if-eqz p0, :cond_3

    array-length p2, p0

    if-eq p2, p5, :cond_0

    goto :goto_1

    :cond_0
    move p2, p1

    :goto_0
    if-ge p2, p5, :cond_2

    aget-byte v0, p0, p2

    add-int v1, p4, p2

    aget-byte v1, p3, v1

    if-eq v0, v1, :cond_1

    return p1

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_1
    return p1
.end method

.method static u([BI)I
    .locals 1

    .line 26
    if-ltz p1, :cond_1

    array-length v0, p0

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method static word([BI)I
    .locals 1

    .line 26
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method range(JI)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 22
    nop

    :goto_0
    if-lez p3, :cond_0

    const-wide/16 v0, 0xff

    and-long/2addr v0, p1

    long-to-int v0, v0

    rsub-int v0, v0, 0x100

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->ranges:Ljava/util/List;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->pair:Ljava/lang/reflect/Constructor;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    int-to-long v1, v0

    add-long/2addr p1, v1

    sub-int/2addr p3, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public readNative()Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;
    .locals 22

    .line 23
    move-object/from16 v1, p0

    :try_start_0
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->sceneReady:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x0

    const-string v3, "Waiting for gameplay"

    const/4 v4, 0x1

    const-wide/16 v5, 0xfa

    const/4 v7, 0x0

    if-nez v0, :cond_3

    :try_start_1
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->read:Ljava/lang/reflect/Method;

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->client:Ljava/lang/Object;

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->guards:Ljava/util/List;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    filled-new-array {v9, v10}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const-wide/16 v8, 0x6a29

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    const-wide/16 v9, 0x607

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v8, :cond_2

    array-length v9, v8

    const/4 v10, 0x4

    if-ne v9, v10, :cond_2

    if-eqz v0, :cond_2

    array-length v9, v0

    const/4 v10, 0x2

    if-eq v9, v10, :cond_0

    goto :goto_0

    :cond_0
    aget-byte v9, v8, v10

    and-int/lit16 v9, v9, 0xff

    const/16 v10, 0x20

    if-ge v9, v10, :cond_1

    aget-byte v10, v8, v7

    and-int/lit16 v10, v10, 0xff

    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->WIDTH:[I

    aget v11, v11, v9

    if-ge v10, v11, :cond_1

    aget-byte v10, v8, v4

    and-int/lit16 v10, v10, 0xff

    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->HEIGHT:[I

    aget v11, v11, v9

    if-ge v10, v11, :cond_1

    const/4 v10, 0x3

    aget-byte v8, v8, v10

    and-int/lit16 v8, v8, 0xff

    if-gt v8, v10, :cond_1

    aget-byte v8, v0, v7

    and-int/lit16 v8, v8, 0xff

    sget-object v10, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->WIDTH:[I

    aget v10, v10, v9

    if-ne v8, v10, :cond_1

    aget-byte v0, v0, v4

    and-int/lit16 v0, v0, 0xff

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->HEIGHT:[I

    aget v8, v8, v9

    if-eq v0, v8, :cond_3

    :cond_1
    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->status:Ljava/lang/String;

    return-object v2

    :cond_2
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->unavailable()Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    move-result-object v0

    return-object v0

    :cond_3
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->read:Ljava/lang/reflect/Method;

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->client:Ljava/lang/Object;

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->ranges:Ljava/util/List;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    filled-new-array {v9, v10}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const/16 v8, 0x800

    new-array v15, v8, [B

    const/16 v9, 0x2000

    new-array v14, v9, [B

    move v9, v7

    :goto_1
    const/16 v10, 0x100

    if-ge v9, v8, :cond_6

    int-to-long v11, v9

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v0, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    if-eqz v11, :cond_5

    array-length v12, v11

    if-eq v12, v10, :cond_4

    goto :goto_2

    :cond_4
    invoke-static {v11, v7, v15, v9, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit16 v9, v9, 0x100

    goto :goto_1

    :cond_5
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->unavailable()Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    move-result-object v0

    return-object v0

    :cond_6
    const/16 v8, 0x6000

    :goto_3
    const v9, 0x8000

    if-ge v8, v9, :cond_9

    int-to-long v11, v8

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    if-eqz v9, :cond_8

    array-length v11, v9

    if-eq v11, v10, :cond_7

    goto :goto_4

    :cond_7
    add-int/lit16 v11, v8, -0x6000

    invoke-static {v9, v7, v14, v11, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit16 v8, v8, 0x100

    goto :goto_3

    :cond_8
    :goto_4
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->unavailable()Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    move-result-object v0

    return-object v0

    :cond_9
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->read:Ljava/lang/reflect/Method;

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->client:Ljava/lang/Object;

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->guards:Ljava/util/List;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v9, v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v8, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const/16 v20, 0xa29

    const/16 v21, 0x4

    const-wide/16 v17, 0x6a29

    move-object/from16 v16, v0

    move-object/from16 v19, v14

    invoke-static/range {v16 .. v21}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->guard(Ljava/util/Map;J[BII)Z

    move-result v5

    if-eqz v5, :cond_d

    const/16 v13, 0x607

    const/4 v5, 0x2

    const-wide/16 v10, 0x607

    move-object v9, v0

    move-object v12, v15

    move-object v6, v14

    move v14, v5

    invoke-static/range {v9 .. v14}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->guard(Ljava/util/Map;J[BII)Z

    move-result v5

    if-eqz v5, :cond_d

    const/16 v13, 0x5f2

    const/4 v14, 0x1

    const-wide/16 v10, 0x5f2

    move-object v9, v0

    move-object v12, v15

    invoke-static/range {v9 .. v14}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->guard(Ljava/util/Map;J[BII)Z

    move-result v0

    if-nez v0, :cond_a

    goto :goto_7

    :cond_a
    invoke-static {v15, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->decode([B[B)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    move-result-object v0

    if-eqz v0, :cond_b

    goto :goto_5

    :cond_b
    move v4, v7

    :goto_5
    iput-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->sceneReady:Z

    if-nez v0, :cond_c

    goto :goto_6

    :cond_c
    const-string v3, "Live"

    :goto_6
    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->status:Ljava/lang/String;

    return-object v0

    :cond_d
    :goto_7
    iput-boolean v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->sceneReady:Z

    const-string v0, "Entering area"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->status:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v2

    :catch_0
    move-exception v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->unavailable()Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    move-result-object v0

    return-object v0
.end method

.method unavailable()Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;
    .locals 1

    .line 24
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->sceneReady:Z

    const-string v0, "Connection interrupted"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->status:Ljava/lang/String;

    const/4 v0, 0x0

    return-object v0
.end method
