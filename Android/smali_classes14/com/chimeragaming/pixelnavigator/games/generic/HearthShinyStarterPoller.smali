.class public final Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function1;
.source "HearthShinyStarterPoller.java"

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :done

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;->poll()V

    :done
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private poll()V
    .locals 14

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x30051f4

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v4

    if-eqz v4, :done

    array-length v5, v4

    if-ne v5, v3, :done

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u32([BI)J

    move-result-wide v6

    const-wide/32 v8, 0x2000000

    cmp-long v8, v6, v8

    if-ltz v8, :done

    const-wide/32 v8, 0x203fd00

    cmp-long v8, v6, v8

    if-gez v8, :done

    const-wide/16 v8, 0x234

    add-long/2addr v8, v6

    const-wide/16 v10, 0x238

    add-long/2addr v10, v6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v1, 0x1

    invoke-virtual {v0, v8, v9, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    if-eqz v2, :done

    array-length v3, v2

    if-ne v3, v1, :done

    aget-byte v3, v2, v5

    if-ne v3, v1, :done

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v1, 0x64

    invoke-virtual {v0, v10, v11, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v12

    if-eqz v12, :done

    array-length v2, v12

    if-ne v2, v1, :done

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    move-wide v2, v8

    move-wide v4, v10

    const/16 v6, 0x64

    const/16 v7, 0xf

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJII)V

    invoke-virtual {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->transform$app_debug([B)[B

    move-result-object v13

    if-eqz v13, :done

    invoke-direct {p0, v12}, Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;->syncActive([B)V

    const/16 v0, 0x1f

    aget-byte v1, v13, v0

    and-int/lit16 v1, v1, 0xbf

    int-to-byte v1, v1

    aput-byte v1, v13, v0

    invoke-static {v12, v13}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :done

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x30051f4

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v4

    if-eqz v4, :done

    array-length v0, v4

    if-ne v0, v3, :done

    const/4 v0, 0x0

    invoke-static {v4, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->access$u32([BI)J

    move-result-wide v0

    const-wide/16 v2, 0x234

    add-long/2addr v0, v2

    cmp-long v0, v0, v8

    if-nez v0, :done

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v1, 0x64

    invoke-virtual {v0, v10, v11, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    invoke-static {v12, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :done

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0, v10, v11, v13}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->write(J[B)Z

    :done
    return-void
.end method

.method private syncActive([B)V
    .locals 10

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x203076c

    const/16 v3, 0x64

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v8

    if-eqz v8, :done

    array-length v0, v8

    if-ne v0, v3, :done

    const/4 v0, 0x4

    :compare_identity
    const/16 v1, 0x12

    if-ge v0, v1, :identity_matched

    aget-byte v1, v8, v0

    aget-byte v2, p1, v0

    if-ne v1, v2, :done

    add-int/lit8 v0, v0, 0x1

    goto :compare_identity

    :identity_matched
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v2, 0x203076c

    const-wide/32 v4, 0x203076c

    const/16 v6, 0x64

    const/16 v7, 0xf

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJII)V

    invoke-virtual {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->transform$app_debug([B)[B

    move-result-object v9

    if-eqz v9, :done

    const/16 v0, 0x1f

    aget-byte v1, v9, v0

    and-int/lit16 v1, v1, 0xbf

    int-to-byte v1, v1

    aput-byte v1, v9, v0

    invoke-static {v8, v9}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :done

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x203076c

    const/16 v3, 0x64

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v4

    invoke-static {v8, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :done

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/HearthShinyStarterPoller;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0, v1, v2, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->write(J[B)Z

    :done
    return-void
.end method
