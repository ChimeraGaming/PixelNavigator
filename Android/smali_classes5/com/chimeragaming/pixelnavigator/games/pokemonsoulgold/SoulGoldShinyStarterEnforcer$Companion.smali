.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Companion;
.super Ljava/lang/Object;
.source "SoulGoldShinyStarterEnforcer.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010\u0015\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0008\n\u0002\u0010\u0012\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0015\u0010\u0019\u001a\u00020\u00052\u0006\u0010\u001a\u001a\u00020\u001bH\u0000\u00a2\u0006\u0002\u0008\u001cR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0012X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0012X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0012X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Companion;",
        "",
        "<init>",
        "()V",
        "SHINY_MODIFIER_WORD_OFFSET",
        "",
        "SHINY_MODIFIER_MASK",
        "EV_OFFSET",
        "EV_COUNT",
        "LEVEL_OFFSET",
        "MAXIMUM_STARTER_LEVEL",
        "POKEMON_SIZE",
        "STARTER_COUNT",
        "STARTER_SPECIES",
        "",
        "SPECIES_OFFSET",
        "SPECIES_MASK",
        "EWRAM_START",
        "",
        "EWRAM_END",
        "STARTER_CASE_POINTER",
        "STARTER_MONS_OFFSET",
        "SCAN_CHUNK_SIZE",
        "SCAN_OVERLAP",
        "SCAN_CHUNKS_PER_POLL",
        "findStarterBlock",
        "memory",
        "",
        "findStarterBlock$app_debug",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final findStarterBlock$app_debug([B)I
    .locals 9
    .param p1, "memory"    # [B

    const-string v0, "memory"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 174
    const/16 v0, 0x322

    .line 175
    .local v0, "required":I
    array-length v1, p1

    const/4 v2, -0x1

    if-ge v1, v0, :cond_0

    return v2

    .line 176
    :cond_0
    array-length v1, p1

    sub-int/2addr v1, v0

    const/4 v3, 0x0

    .local v3, "start":I
    const/4 v4, 0x0

    const/4 v5, 0x4

    invoke-static {v4, v1, v5}, Lkotlin/internal/ProgressionUtilKt;->getProgressionLastElement(III)I

    move-result v1

    if-gt v3, v1, :cond_4

    .line 177
    :goto_0
    const/4 v4, 0x1

    .line 178
    .local v4, "matches":Z
    const/4 v5, 0x0

    .local v5, "index":I
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->access$getSTARTER_SPECIES$cp()[I

    move-result-object v6

    array-length v6, v6

    :goto_1
    if-ge v5, v6, :cond_2

    .line 179
    mul-int/lit8 v7, v5, 0x60

    add-int/2addr v7, v3

    add-int/lit8 v7, v7, 0x20

    invoke-static {p1, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcerKt;->access$u16([BI)I

    move-result v7

    and-int/lit16 v7, v7, 0x7ff

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->access$getSTARTER_SPECIES$cp()[I

    move-result-object v8

    aget v8, v8, v5

    if-eq v7, v8, :cond_1

    .line 180
    const/4 v4, 0x0

    .line 181
    goto :goto_2

    .line 178
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 184
    .end local v5    # "index":I
    :cond_2
    :goto_2
    if-eqz v4, :cond_3

    return v3

    .line 176
    .end local v4    # "matches":Z
    :cond_3
    if-eq v3, v1, :cond_4

    add-int/lit8 v3, v3, 0x4

    goto :goto_0

    .line 186
    .end local v3    # "start":I
    :cond_4
    return v2
.end method
