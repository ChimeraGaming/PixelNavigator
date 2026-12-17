.class public final Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function1;

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
.field private final partyCountAddress:J
.field private final partyAddress:J
.field private final partySlotSize:I
.field private final enforcer:Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJI)V
    .locals 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;->partyCountAddress:J
    iput-wide p4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;->partyAddress:J
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;->partySlotSize:I

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;
    move-object v1, p1
    move-wide v2, p2
    move-wide v4, p4
    move v6, p6
    const/4 v7, 0x5
    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJII)V
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;->enforcer:Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;
    return-void
.end method

.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Ljava/lang/Boolean;
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;->poll(Z)V
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object v0
.end method

.method public final poll(Z)V
    .locals 8

    if-eqz p1, :done

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;->partyCountAddress:J
    const/4 v3, 0x1
    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B
    move-result-object v0
    if-eqz v0, :done
    array-length v1, v0
    if-nez v1, :count_available
    goto :done

    :count_available
    const/4 v1, 0x0
    aget-byte v0, v0, v1
    and-int/lit16 v0, v0, 0xff
    if-lt v0, v3, :done
    const/4 v1, 0x2
    if-gt v0, v1, :done

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;->partyAddress:J
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;->partySlotSize:I
    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B
    move-result-object v0
    if-eqz v0, :done
    array-length v1, v0
    const/16 v2, 0x64
    if-lt v1, v2, :done
    const/16 v1, 0x54
    aget-byte v1, v0, v1
    const/4 v2, 0x5
    if-ne v1, v2, :done

    const/4 v1, 0x0
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$u32([BI)J
    move-result-wide v2
    const/4 v1, 0x4
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$u32([BI)J
    move-result-wide v4

    const-wide/16 v6, 0x18
    rem-long v6, v2, v6
    long-to-int v6, v6
    const/4 v7, 0x6
    if-lt v6, v7, :growth_first
    add-int/lit8 v6, v6, -0x6
    rem-int/lit8 v6, v6, 0x6
    const/4 v7, 0x1
    if-le v6, v7, :growth_second
    const/4 v7, 0x3
    if-eq v6, v7, :growth_fourth
    const/4 v7, 0x5
    if-eq v6, v7, :growth_fourth
    const/16 v6, 0x38
    goto :read_species

    :growth_first
    const/16 v6, 0x20
    goto :read_species

    :growth_second
    const/16 v6, 0x2c
    goto :read_species

    :growth_fourth
    const/16 v6, 0x44

    :read_species
    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcerKt;->access$u32([BI)J
    move-result-wide v6
    xor-long/2addr v6, v2
    xor-long/2addr v6, v4
    long-to-int v6, v6
    and-int/lit16 v6, v6, 0xffff
    const/4 v7, 0x1
    if-eq v6, v7, :apply
    const/4 v7, 0x4
    if-eq v6, v7, :apply
    const/4 v7, 0x7
    if-ne v6, v7, :done

    :apply
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;->enforcer:Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;
    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/StandardGen3ShinyStarterEnforcer;->transform$app_debug([B)[B
    move-result-object v1
    if-eqz v1, :done
    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z
    move-result v2
    if-nez v2, :done
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/WaterBlueShinyStarterPoller;->partyAddress:J
    invoke-virtual {v2, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->write(J[B)Z

    :done
    return-void
.end method
