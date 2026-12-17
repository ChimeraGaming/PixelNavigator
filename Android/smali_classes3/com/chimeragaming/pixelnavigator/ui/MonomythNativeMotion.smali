.class public final Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;
.super Ljava/lang/Object;
.source "MonomythNativeMotion.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;,
        Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;,
        Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;
    }
.end annotation


# static fields
.field private static final BATTLE:J = 0x2020601L

.field private static final FIELD:J = 0x2038210L

.field private static final GAMES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final PALETTES:J = 0x5000200L

.field private static final SAVE1:J = 0x3001240L

.field private static final SPRITES:J = 0x20214d0L

.field private static final STATES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->GAMES:Ljava/util/WeakHashMap;

    .line 20
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->STATES:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(J)Z
    .locals 0

    .line 16
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->save(J)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100([BI)J
    .locals 0

    .line 16
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->word([BI)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$200([BI)I
    .locals 0

    .line 16
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->signed([BI)I

    move-result p0

    return p0
.end method

.method static synthetic access$300([BI)I
    .locals 0

    .line 16
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->half([BI)I

    move-result p0

    return p0
.end method

.method static synthetic access$400([BI)I
    .locals 0

    .line 16
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->signedWord([BI)I

    move-result p0

    return p0
.end method

.method public static diagnostics(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 70
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->STATES:Ljava/util/WeakHashMap;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_0

    const-string p0, "No motion samples"

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->diagnostics()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static frame(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 4

    .line 52
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->isGame(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    if-nez p2, :cond_0

    goto/16 :goto_4

    .line 53
    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->STATES:Ljava/util/WeakHashMap;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_1

    return-object p3

    .line 54
    :cond_1
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->sample:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;

    .line 56
    if-eqz p0, :cond_7

    :try_start_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;->capturedNanos:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x2cb41780

    cmp-long v0, v0, v2

    if-gtz v0, :cond_7

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;->group:I

    const-string v1, "getMapGroup"

    invoke-static {p2, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :cond_7

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;->map:I

    const-string v1, "getMapNumber"

    invoke-static {p2, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p2

    if-eq v0, p2, :cond_2

    goto :goto_3

    .line 57
    :cond_2
    if-nez p1, :cond_3

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;->playerKey:I

    goto :goto_0

    :cond_3
    const-string p2, "getLocalId"

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p2

    :goto_0
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;->actors:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;

    .line 58
    if-eqz p0, :cond_6

    if-eqz p1, :cond_4

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->graphics:I

    const-string v0, "getGraphicsId"

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p1

    if-eq p2, p1, :cond_4

    goto :goto_2

    .line 59
    :cond_4
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->bitmap:Landroid/graphics/Bitmap;

    if-nez p1, :cond_5

    goto :goto_1

    :cond_5
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->bitmap:Landroid/graphics/Bitmap;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :goto_1
    return-object p3

    .line 58
    :cond_6
    :goto_2
    return-object p3

    .line 60
    :catch_0
    move-exception p0

    return-object p3

    .line 56
    :cond_7
    :goto_3
    return-object p3

    .line 53
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    .line 52
    :cond_8
    :goto_4
    return-object p3
.end method

.method private static half([BI)I
    .locals 1

    .line 73
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method public static isGame(Ljava/lang/Object;)Z
    .locals 7

    .line 24
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->GAMES:Ljava/util/WeakHashMap;

    monitor-enter v0

    .line 25
    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->GAMES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 26
    :cond_0
    nop

    .line 27
    const/4 v1, 0x0

    :try_start_1
    const-string v2, "config"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "pokemon_monomyth"

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getGameId"

    new-array v6, v1, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 28
    :goto_0
    :try_start_2
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->GAMES:Ljava/util/WeakHashMap;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return v1

    .line 29
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method private static number(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 72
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

.method public static position(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/graphics/PointF;
    .locals 6

    .line 40
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->isGame(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    if-nez p2, :cond_0

    goto/16 :goto_3

    .line 41
    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->STATES:Ljava/util/WeakHashMap;

    monitor-enter v0

    :try_start_0
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_1

    return-object v1

    .line 42
    :cond_1
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->sample:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;

    .line 44
    if-eqz p0, :cond_7

    :try_start_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;->capturedNanos:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x2cb41780

    cmp-long v0, v2, v4

    if-gtz v0, :cond_7

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;->group:I

    const-string v2, "getMapGroup"

    invoke-static {p2, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    if-ne v0, v2, :cond_7

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;->map:I

    const-string v2, "getMapNumber"

    invoke-static {p2, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p2

    if-eq v0, p2, :cond_2

    goto :goto_2

    .line 45
    :cond_2
    if-nez p1, :cond_3

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;->playerKey:I

    goto :goto_0

    :cond_3
    const-string p2, "getLocalId"

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p2

    :goto_0
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;->actors:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;

    .line 46
    if-eqz p0, :cond_6

    if-eqz p1, :cond_4

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->graphics:I

    const-string v0, "getGraphicsId"

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v0

    if-eq p2, v0, :cond_4

    goto :goto_1

    .line 47
    :cond_4
    if-eqz p1, :cond_5

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->priority:I

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorAssets;->priority(Ljava/lang/Object;I)V

    .line 48
    :cond_5
    new-instance p1, Landroid/graphics/PointF;

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->x:F

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->y:F

    invoke-direct {p1, p2, p0}, Landroid/graphics/PointF;-><init>(FF)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p1

    .line 46
    :cond_6
    :goto_1
    return-object v1

    .line 49
    :catch_0
    move-exception p0

    return-object v1

    .line 44
    :cond_7
    :goto_2
    return-object v1

    .line 41
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    .line 40
    :cond_8
    :goto_3
    return-object v1
.end method

.method public static readLocation(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 36
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->isGame(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 37
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->state(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->read(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    return-object v1
.end method

.method public static redraw(Ljava/lang/Object;)V
    .locals 6

    .line 63
    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 64
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->isGame(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void

    .line 65
    :cond_1
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->STATES:Ljava/util/WeakHashMap;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_2

    return-void

    .line 66
    :cond_2
    monitor-enter v1

    :try_start_1
    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->drawRevision:J

    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->revision:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_3

    monitor-exit v1

    return-void

    :cond_3
    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->revision:J

    iput-wide v2, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->drawRevision:J

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 67
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    .line 68
    return-void

    .line 66
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    .line 65
    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method private static save(J)Z
    .locals 2

    .line 77
    const-wide/32 v0, 0x2000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    const-wide/16 v0, 0x38

    add-long/2addr p0, v0

    const-wide/32 v0, 0x2040000

    cmp-long p0, p0, v0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static signed([BI)I
    .locals 0

    .line 74
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->half([BI)I

    move-result p0

    int-to-short p0, p0

    return p0
.end method

.method private static signedWord([BI)I
    .locals 0

    .line 76
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->word([BI)J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method private static state(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 32
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->STATES:Ljava/util/WeakHashMap;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;

    if-nez v1, :cond_0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;-><init>(Ljava/lang/Object;)V

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static word([BI)J
    .locals 4

    .line 75
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->half([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->half([BI)I

    move-result p0

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method
