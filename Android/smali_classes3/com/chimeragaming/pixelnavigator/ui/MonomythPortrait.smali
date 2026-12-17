.class public final Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;
.super Ljava/lang/Object;
.source "MonomythPortrait.java"


# static fields
.field private static final CACHE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final SETTINGS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static rules:[B


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 15
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x30

    invoke-direct {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait$1;-><init>(IFZ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->CACHE:Ljava/util/Map;

    .line 16
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->SETTINGS:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adjust(IIII)I
    .locals 12

    .line 19
    and-int/lit8 v0, p0, 0x1f

    shl-int/lit8 v0, v0, 0x3

    ushr-int/lit8 v1, p0, 0x5

    and-int/lit8 v1, v1, 0x1f

    shl-int/lit8 v1, v1, 0x3

    ushr-int/lit8 p0, p0, 0xa

    and-int/lit8 p0, p0, 0x1f

    shl-int/lit8 p0, p0, 0x3

    .line 20
    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int v4, v2, v3

    ushr-int/lit8 v5, v4, 0x1

    .line 21
    const/16 v6, 0x80

    const/16 v7, 0xff

    const/4 v8, 0x0

    if-eq v2, v3, :cond_3

    sub-int v9, v2, v3

    shl-int/lit8 v10, v9, 0x8

    add-int/lit8 v10, v10, -0x1

    if-ge v5, v6, :cond_0

    goto :goto_0

    :cond_0
    rsub-int v3, v3, 0x1fe

    sub-int v4, v3, v2

    :goto_0
    div-int/2addr v10, v4

    invoke-static {v7, v10}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 22
    if-ne v0, v2, :cond_1

    sub-int/2addr v1, p0

    mul-int/lit8 v1, v1, 0x2b

    div-int/2addr v1, v9

    goto :goto_1

    :cond_1
    if-ne v1, v2, :cond_2

    sub-int/2addr p0, v0

    mul-int/lit8 p0, p0, 0x2b

    div-int/2addr p0, v9

    add-int/lit8 v1, p0, 0x55

    goto :goto_1

    :cond_2
    sub-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x2b

    div-int/2addr v0, v9

    add-int/lit8 v1, v0, -0x55

    goto :goto_1

    .line 21
    :cond_3
    move v1, v8

    move v3, v1

    .line 23
    :goto_1
    add-int/2addr v1, p1

    and-int/lit16 p0, v1, 0xff

    add-int/2addr v3, p2

    int-to-short p1, v3

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->clamp(I)I

    move-result p1

    add-int/2addr v5, p3

    int-to-short p2, v5

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->clamp(I)I

    move-result p2

    .line 24
    add-int/lit8 p3, p2, 0x1

    mul-int/lit8 p3, p3, 0x2

    if-ge p2, v6, :cond_4

    goto :goto_2

    :cond_4
    rsub-int p3, p3, 0x200

    :goto_2
    mul-int/2addr p3, p1

    ushr-int/lit8 p1, p3, 0x8

    .line 25
    mul-int/lit8 p0, p0, 0x6

    and-int/lit16 p3, p0, 0xff

    add-int/lit8 p3, p3, 0x1

    and-int/lit16 v0, p0, 0x100

    if-nez v0, :cond_5

    goto :goto_3

    :cond_5
    rsub-int p3, p3, 0x100

    :goto_3
    mul-int/2addr p3, p1

    ushr-int/lit8 p3, p3, 0x8

    .line 26
    ushr-int/lit8 v0, p1, 0x1

    sub-int/2addr p2, v0

    ushr-int/lit8 p0, p0, 0x8

    packed-switch p0, :pswitch_data_0

    .line 29
    move v11, v8

    move v8, p1

    move p1, v11

    goto :goto_5

    :pswitch_0
    move v11, p3

    move p3, p1

    move p1, v8

    move v8, v11

    goto :goto_5

    .line 28
    :pswitch_1
    move v11, p3

    move p3, p1

    move p1, v11

    goto :goto_5

    :pswitch_2
    goto :goto_5

    .line 27
    :pswitch_3
    move v11, v8

    move v8, p3

    goto :goto_4

    :pswitch_4
    move v11, v8

    move v8, p1

    move p1, p3

    :goto_4
    move p3, v11

    .line 30
    :goto_5
    add-int/2addr v8, p2

    and-int/lit16 p0, v8, 0xff

    add-int/2addr p1, p2

    and-int/2addr p1, v7

    add-int/2addr p3, p2

    and-int/lit16 p2, p3, 0xff

    ushr-int/lit8 p0, p0, 0x3

    ushr-int/lit8 p1, p1, 0x3

    shl-int/lit8 p1, p1, 0x5

    or-int/2addr p0, p1

    ushr-int/lit8 p1, p2, 0x3

    shl-int/lit8 p1, p1, 0xa

    or-int/2addr p0, p1

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static attachOpponent(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 7

    .line 64
    :try_start_0
    const-string v0, "pokemon_monomyth"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "gameId"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    if-ltz p2, :cond_4

    const/4 v0, 0x3

    if-gt p2, v0, :cond_4

    and-int/lit8 v0, p2, 0x1

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 65
    :cond_0
    const-string v0, "client"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Object;)V

    .line 66
    int-to-long v1, p2

    const-wide/16 v3, 0x2

    mul-long/2addr v3, v1

    const-wide/32 v5, 0x2025400

    add-long/2addr v3, v5

    const/4 p0, 0x2

    invoke-interface {v0, v3, v4, p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;->read(JI)[B

    move-result-object p0

    const/4 p2, 0x0

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->half([BI)I

    move-result p0

    const/4 p2, 0x5

    if-le p0, p2, :cond_1

    return-void

    .line 67
    :cond_1
    int-to-long v3, p0

    const-wide/16 v5, 0x64

    mul-long/2addr v3, v5

    const-wide/32 v5, 0x2025b60

    add-long/2addr v3, v5

    const/16 p0, 0x64

    invoke-interface {v0, v3, v4, p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;->read(JI)[B

    move-result-object p0

    const-wide/16 v3, 0x58

    mul-long/2addr v1, v3

    const-wide/32 v3, 0x202541c

    add-long/2addr v1, v3

    const/16 p2, 0x58

    invoke-interface {v0, v1, v2, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;->read(JI)[B

    move-result-object p2

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->decode([B)Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;

    move-result-object v0

    .line 68
    if-eqz v0, :cond_3

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->species:I

    const/16 v2, 0xc

    invoke-static {p2, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->half([BI)I

    move-result v2

    if-ne v1, v2, :cond_3

    iget-wide v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->personality:J

    const/16 v3, 0x40

    invoke-static {p2, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->word([BI)J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_3

    iget-wide v0, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->otId:J

    const/16 v2, 0x38

    invoke-static {p2, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->word([BI)J

    move-result-wide v2

    cmp-long p2, v0, v2

    if-eqz p2, :cond_2

    goto :goto_0

    .line 69
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-string v0, "nativeRecord"

    invoke-virtual {p2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p2, p1, p0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 68
    :cond_3
    :goto_0
    return-void

    .line 64
    :cond_4
    :goto_1
    return-void

    .line 70
    :catch_0
    move-exception p0

    :goto_2
    nop

    .line 71
    return-void
.end method

.method private static clamp(I)I
    .locals 1

    .line 32
    const/16 v0, 0xff

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static enabled(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;)Z
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    const-wide/32 v0, 0x3001240

    const/16 v2, 0x8

    invoke-interface {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;->read(JI)[B

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->word([BI)J

    move-result-wide v5

    const/4 v7, 0x4

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->word([BI)J

    move-result-wide v7

    .line 46
    const-wide/32 v9, 0x2000000

    cmp-long v11, v5, v9

    if-ltz v11, :cond_2

    const-wide/16 v11, 0x19ea

    add-long/2addr v11, v5

    const-wide/32 v13, 0x2040000

    cmp-long v11, v11, v13

    if-gtz v11, :cond_2

    cmp-long v9, v7, v9

    if-ltz v9, :cond_2

    const-wide/16 v9, 0x16

    add-long/2addr v9, v7

    cmp-long v9, v9, v13

    if-gtz v9, :cond_2

    .line 47
    const-wide/16 v9, 0x15

    add-long/2addr v7, v9

    const/4 v9, 0x1

    invoke-interface {p0, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;->read(JI)[B

    move-result-object v7

    aget-byte v7, v7, v4

    and-int/lit8 v7, v7, 0x10

    if-eqz v7, :cond_0

    const-wide/16 v7, 0x19e9

    add-long/2addr v5, v7

    invoke-interface {p0, v5, v6, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;->read(JI)[B

    move-result-object v5

    aget-byte v5, v5, v4

    and-int/lit16 v5, v5, 0x80

    if-nez v5, :cond_0

    move v4, v9

    .line 48
    :cond_0
    invoke-interface {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;->read(JI)[B

    move-result-object p0

    invoke-static {v3, p0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_1

    return v4

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Native palette settings changed"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 46
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Waiting for native palette settings"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static half([BI)I
    .locals 1

    .line 83
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method static synthetic lambda$attachOpponent$1(Ljava/lang/Object;JI)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 65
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

    return-object p0
.end method

.method static synthetic lambda$refresh$0(Ljava/lang/Object;JI)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 53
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

    return-object p0
.end method

.method public static opponent(Ljava/lang/Object;Ljava/lang/Object;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 72
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->party(Ljava/lang/Object;Ljava/lang/Object;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static party(Ljava/lang/Object;Ljava/lang/Object;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 12

    .line 57
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "config"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "pokemon_monomyth"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getGameId"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object p2

    .line 58
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-string v1, "nativeRecord"

    invoke-virtual {p2, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->decode([B)Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;

    move-result-object p1

    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->SETTINGS:Ljava/util/WeakHashMap;

    monitor-enter p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->SETTINGS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_3

    if-nez v1, :cond_1

    goto :goto_0

    .line 59
    :cond_1
    :try_start_2
    iget-boolean p2, p1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->egg:Z

    if-eqz p2, :cond_2

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->species:I

    const/4 p2, 0x1

    invoke-static {p0, p1, v5, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->icon(Landroid/content/Context;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 60
    :cond_2
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->species:I

    iget-wide v4, p1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->otId:J

    iget-wide v6, p1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->personality:J

    iget v8, p1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->coat:I

    iget v9, p1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->extra:I

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->render(Landroid/content/Context;IJJIIZZ)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object p0

    .line 58
    :cond_3
    :goto_0
    return-object v0

    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 61
    :catch_0
    move-exception p0

    return-object v0
.end method

.method private static read(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 82
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v0, 0x1000

    :try_start_1
    new-array v0, v0, [B

    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_1
    return-object v0

    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p1
.end method

.method public static refresh(Ljava/lang/Object;)V
    .locals 6

    .line 52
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

    .line 53
    :cond_0
    const-string v0, "client"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Object;)V

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->enabled(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;)Z

    move-result v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->remember(Ljava/lang/Object;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 54
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 55
    return-void
.end method

.method public static remember(Ljava/lang/Object;Z)V
    .locals 2

    .line 50
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->SETTINGS:Ljava/util/WeakHashMap;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->SETTINGS:Ljava/util/WeakHashMap;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static declared-synchronized render(Landroid/content/Context;IJJIIZZ)Landroid/graphics/Bitmap;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v7, p1

    move/from16 v8, p9

    const-class v10, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;

    monitor-enter v10

    .line 74
    move-wide/from16 v1, p2

    move-wide/from16 v3, p4

    move/from16 v5, p1

    move/from16 v6, p6

    :try_start_0
    invoke-static/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->isShiny(JJII)Z

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-wide/from16 v3, p2

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ":"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-wide/from16 v5, p4

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, ":"

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v9, p6

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v11, ":"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v11, p7

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v12, ":"

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v12, p8

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v13, ":"

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->CACHE:Ljava/util/Map;

    invoke-interface {v2, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    monitor-exit v10

    return-object v2

    .line 75
    :cond_0
    :try_start_1
    const-string v2, "games/pokemon_monomyth/native/creatures/"

    sget-object v14, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->rules:[B

    if-nez v14, :cond_1

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "coats.bin"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->read(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v14

    sput-object v14, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->rules:[B

    .line 76
    :cond_1
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    if-eqz v8, :cond_2

    const-string v8, "-back.bin"

    goto :goto_0

    :cond_2
    const-string v8, "-front.bin"

    :goto_0
    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->read(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v14

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v1, :cond_3

    const-string v1, "-shiny.pal"

    goto :goto_1

    :cond_3
    const-string v1, "-normal.pal"

    :goto_1
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->read(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    .line 77
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->rules:[B

    move/from16 v2, p1

    move-wide/from16 v3, p2

    move-wide/from16 v5, p4

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-static/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->transform([B[BIJJIIZ)[B

    move-result-object v0

    array-length v1, v14

    const/16 v2, 0x800

    if-lt v1, v2, :cond_7

    .line 78
    const/16 v1, 0x10

    new-array v2, v1, [I

    const/16 v3, 0x1000

    new-array v3, v3, [I

    const/4 v4, 0x1

    move v5, v4

    :goto_2
    if-ge v5, v1, :cond_4

    mul-int/lit8 v6, v5, 0x2

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->half([BI)I

    move-result v6

    and-int/lit8 v7, v6, 0x1f

    mul-int/lit16 v7, v7, 0xff

    div-int/lit8 v7, v7, 0x1f

    shl-int/2addr v7, v1

    const/high16 v8, -0x1000000

    or-int/2addr v7, v8

    ushr-int/lit8 v8, v6, 0x5

    and-int/lit8 v8, v8, 0x1f

    mul-int/lit16 v8, v8, 0xff

    div-int/lit8 v8, v8, 0x1f

    shl-int/lit8 v8, v8, 0x8

    or-int/2addr v7, v8

    ushr-int/lit8 v6, v6, 0xa

    and-int/lit8 v6, v6, 0x1f

    mul-int/lit16 v6, v6, 0xff

    div-int/lit8 v6, v6, 0x1f

    or-int/2addr v6, v7

    aput v6, v2, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 79
    :cond_4
    const/4 v0, 0x0

    move v1, v0

    :goto_3
    const/16 v5, 0x40

    if-ge v1, v5, :cond_6

    move v6, v0

    :goto_4
    if-ge v6, v5, :cond_5

    ushr-int/lit8 v7, v1, 0x3

    mul-int/lit8 v7, v7, 0x8

    ushr-int/lit8 v8, v6, 0x3

    add-int/2addr v7, v8

    mul-int/lit8 v7, v7, 0x20

    and-int/lit8 v8, v1, 0x7

    mul-int/lit8 v8, v8, 0x4

    add-int/2addr v7, v8

    and-int/lit8 v8, v6, 0x7

    ushr-int/2addr v8, v4

    add-int/2addr v7, v8

    aget-byte v7, v14, v7

    and-int/lit8 v8, v6, 0x1

    mul-int/lit8 v8, v8, 0x4

    ushr-int/2addr v7, v8

    and-int/lit8 v7, v7, 0xf

    mul-int/lit8 v8, v1, 0x40

    add-int/2addr v8, v6

    aget v7, v2, v7

    aput v7, v3, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 80
    :cond_6
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v5, v5, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->CACHE:Ljava/util/Map;

    invoke-interface {v1, v13, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v10

    return-object v0

    .line 77
    :cond_7
    :try_start_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Incomplete native creature frame"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 73
    :catchall_0
    move-exception v0

    monitor-exit v10

    throw v0
.end method

.method public static transform([B[BIJJIIZ)[B
    .locals 6

    .line 34
    if-eqz p0, :cond_7

    array-length v0, p0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_7

    if-eqz p1, :cond_7

    array-length v0, p1

    const v1, 0x109c8

    if-ne v0, v1, :cond_7

    if-ltz p2, :cond_7

    const/16 v0, 0x194

    if-gt p2, v0, :cond_7

    .line 35
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    if-eqz p9, :cond_6

    if-nez p8, :cond_6

    move-wide v0, p3

    move-wide v2, p5

    move v4, p2

    move v5, p7

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->isShiny(JJII)Z

    move-result p3

    if-eqz p3, :cond_0

    goto/16 :goto_4

    .line 36
    :cond_0
    const/4 p3, 0x0

    move p4, p3

    :goto_0
    const/4 p7, 0x4

    if-ge p4, p7, :cond_5

    mul-int/lit16 p8, p2, 0xa8

    mul-int/lit8 p9, p4, 0x2a

    add-int/2addr p8, p9

    invoke-static {p1, p8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->half([BI)I

    move-result p9

    if-nez p9, :cond_1

    goto :goto_3

    .line 37
    :cond_1
    mul-int/lit8 v0, p4, 0x6

    add-int/lit8 v1, v0, 0x8

    ushr-long v1, p5, v1

    long-to-int v1, v1

    and-int/lit8 v1, v1, 0x7

    add-int/lit8 v0, v0, 0xb

    ushr-long v2, p5, v0

    long-to-int v0, v2

    and-int/lit8 v0, v0, 0x7

    const/4 v2, 0x1

    add-int/2addr v0, v2

    .line 38
    move v3, p3

    :goto_1
    if-ge v3, p7, :cond_4

    add-int/lit8 v4, p8, 0x2

    mul-int/lit8 v5, v3, 0xa

    add-int/2addr v4, v5

    aget-byte v5, p1, v4

    and-int/lit16 v5, v5, 0xff

    if-lt v1, v5, :cond_2

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 39
    :cond_2
    add-int/lit8 p7, v4, 0x4

    invoke-static {p1, p7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->half([BI)I

    move-result p7

    add-int/lit8 p8, v4, 0x1

    aget-byte p8, p1, p8

    mul-int/2addr p8, v0

    add-int/2addr p7, p8

    int-to-short p7, p7

    add-int/lit8 p8, v4, 0x6

    invoke-static {p1, p8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->half([BI)I

    move-result p8

    add-int/lit8 v1, v4, 0x2

    aget-byte v1, p1, v1

    mul-int/2addr v1, v0

    add-int/2addr p8, v1

    int-to-short p8, p8

    add-int/lit8 v1, v4, 0x8

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->half([BI)I

    move-result v1

    add-int/lit8 v4, v4, 0x3

    aget-byte v3, p1, v4

    mul-int/2addr v3, v0

    add-int/2addr v1, v3

    int-to-short v0, v1

    .line 40
    move v1, v2

    :goto_2
    const/16 v3, 0x10

    if-ge v1, v3, :cond_4

    shl-int v3, v2, v1

    and-int/2addr v3, p9

    if-eqz v3, :cond_3

    mul-int/lit8 v3, v1, 0x2

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->half([BI)I

    move-result v4

    invoke-static {v4, p7, p8, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->adjust(IIII)I

    move-result v4

    int-to-byte v5, v4

    aput-byte v5, p0, v3

    add-int/2addr v3, v2

    ushr-int/lit8 v4, v4, 0x8

    int-to-byte v4, v4

    aput-byte v4, p0, v3

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 36
    :cond_4
    :goto_3
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 42
    :cond_5
    return-object p0

    .line 35
    :cond_6
    :goto_4
    return-object p0

    .line 34
    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Native portrait data"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static word([BI)J
    .locals 4

    .line 84
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->half([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->half([BI)I

    move-result p0

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method
