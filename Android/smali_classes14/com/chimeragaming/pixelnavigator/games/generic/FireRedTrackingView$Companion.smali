.class final Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$Companion;
.super Ljava/lang/Object;
.source "FireRedTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0011\n\u0002\u0010\u0015\n\u0002\u0008\u0004\n\u0002\u0010\u0012\n\u0002\u0008\u0003\u0008\u0082\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0019\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u0012\u00a2\u0006\n\n\u0002\u0010\u0016\u001a\u0004\u0008\u0014\u0010\u0015R\u0011\u0010\u0017\u001a\u00020\u0018\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u001a\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$Companion;",
        "",
        "<init>",
        "()V",
        "MAP_TILE_SIZE",
        "",
        "GBA_BG_PALETTE_ADDRESS",
        "",
        "GBA_BG_PALETTE_BYTES",
        "MAX_MAP_ZOOM",
        "",
        "BATTLE_VISUAL_MISS_LIMIT",
        "BATTLE_STATE_AUTHORITATIVE_GAMES",
        "",
        "",
        "getBATTLE_STATE_AUTHORITATIVE_GAMES",
        "()Ljava/util/Set;",
        "LAZARUS_SUBSTRUCTURE_ORDERS",
        "",
        "",
        "getLAZARUS_SUBSTRUCTURE_ORDERS",
        "()[[I",
        "[[I",
        "LAZARUS_FROAKIE_NAME",
        "",
        "getLAZARUS_FROAKIE_NAME",
        "()[B",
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

    .line 1814
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getBATTLE_STATE_AUTHORITATIVE_GAMES()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1820
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->access$getBATTLE_STATE_AUTHORITATIVE_GAMES$cp()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public final getLAZARUS_FROAKIE_NAME()[B
    .locals 1

    .line 1833
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->access$getLAZARUS_FROAKIE_NAME$cp()[B

    move-result-object v0

    return-object v0
.end method

.method public final getLAZARUS_SUBSTRUCTURE_ORDERS()[[I
    .locals 1

    .line 1825
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->access$getLAZARUS_SUBSTRUCTURE_ORDERS$cp()[[I

    move-result-object v0

    return-object v0
.end method
