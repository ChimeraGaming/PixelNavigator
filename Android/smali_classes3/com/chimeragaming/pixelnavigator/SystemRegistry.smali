.class public final Lcom/chimeragaming/pixelnavigator/SystemRegistry;
.super Ljava/lang/Object;
.source "SystemRegistry.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005H\u0002R\u0017\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/SystemRegistry;",
        "",
        "<init>",
        "()V",
        "gameStatus",
        "",
        "systemId",
        "systems",
        "",
        "Lcom/chimeragaming/pixelnavigator/SystemProfile;",
        "getSystems",
        "()Ljava/util/List;",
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


# static fields
.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/SystemRegistry;

.field private static final systems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/SystemProfile;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/chimeragaming/pixelnavigator/SystemRegistry;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/SystemRegistry;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/SystemRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/SystemRegistry;

    .line 9
    nop

    .line 10
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/SystemProfile;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/SystemProfile;

    .line 11
    nop

    .line 12
    nop

    .line 13
    nop

    .line 14
    nop

    .line 15
    sget-object v1, Lcom/chimeragaming/pixelnavigator/SystemRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/SystemRegistry;

    const-string v2, "playstation"

    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/SystemRegistry;->gameStatus(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 16
    sget v7, Lcom/chimeragaming/pixelnavigator/R$drawable;->system_ps1:I

    .line 10
    const-string v2, "playstation"

    const-string v3, "PlayStation"

    const-string v4, "RetroArch (SwanStation)"

    const-string v5, "PS1"

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/SystemProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v1, 0x0

    aput-object v8, v0, v1

    .line 18
    new-instance v1, Lcom/chimeragaming/pixelnavigator/SystemProfile;

    .line 19
    nop

    .line 20
    nop

    .line 21
    nop

    .line 22
    nop

    .line 23
    sget-object v2, Lcom/chimeragaming/pixelnavigator/SystemRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/SystemRegistry;

    const-string v3, "playstation_2"

    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/SystemRegistry;->gameStatus(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 24
    sget v15, Lcom/chimeragaming/pixelnavigator/R$drawable;->system_ps2:I

    .line 18
    const-string v10, "playstation_2"

    const-string v11, "PlayStation 2"

    const-string v12, "Not configured"

    const-string v13, "PS2"

    move-object v9, v1

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/SystemProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 10
    nop

    .line 26
    new-instance v1, Lcom/chimeragaming/pixelnavigator/SystemProfile;

    .line 27
    nop

    .line 28
    nop

    .line 29
    nop

    .line 30
    nop

    .line 31
    sget-object v2, Lcom/chimeragaming/pixelnavigator/SystemRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/SystemRegistry;

    const-string v3, "game_boy"

    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/SystemRegistry;->gameStatus(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 32
    sget v9, Lcom/chimeragaming/pixelnavigator/R$drawable;->system_game_boy:I

    .line 26
    const-string v4, "game_boy"

    const-string v5, "Game Boy / Game Boy Color"

    const-string v6, "RetroArch (Gambatte)"

    const-string v7, "GB + GBC"

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/SystemProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 10
    nop

    .line 34
    new-instance v1, Lcom/chimeragaming/pixelnavigator/SystemProfile;

    .line 35
    nop

    .line 36
    nop

    .line 37
    nop

    .line 38
    nop

    .line 39
    sget-object v2, Lcom/chimeragaming/pixelnavigator/SystemRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/SystemRegistry;

    const-string v3, "game_boy_advance"

    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/SystemRegistry;->gameStatus(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 40
    sget v9, Lcom/chimeragaming/pixelnavigator/R$drawable;->system_gba:I

    .line 34
    const-string v4, "game_boy_advance"

    const-string v5, "Game Boy Advance"

    const-string v6, "RetroArch (mGBA)"

    const-string v7, "GBA"

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/SystemProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 10
    nop

    new-instance v1, Lcom/chimeragaming/pixelnavigator/SystemProfile;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/SystemRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/SystemRegistry;

    const-string v3, "nes"

    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/SystemRegistry;->gameStatus(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sget v9, Lcom/chimeragaming/pixelnavigator/R$drawable;->system_nes:I

    const-string v4, "nes"

    const-string v5, "Nintendo Entertainment System"

    const-string v6, "RetroArch (Mesen)"

    const-string v7, "NES"

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/SystemProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 9
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/SystemRegistry;->systems:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final gameStatus(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "systemId"    # Ljava/lang/String;

    .line 5
    sget-object v0, Lcom/chimeragaming/pixelnavigator/GameRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRegistry;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/GameRegistry;->forSystem(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 6
    .local v0, "count":I
    if-nez v0, :cond_0

    const-string v1, "No games"

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const-string v1, "game"

    goto :goto_0

    :cond_1
    const-string v1, "games"

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    return-object v1
.end method


# virtual methods
.method public final getSystems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/SystemProfile;",
            ">;"
        }
    .end annotation

    .line 9
    sget-object v0, Lcom/chimeragaming/pixelnavigator/SystemRegistry;->systems:Ljava/util/List;

    return-object v0
.end method
