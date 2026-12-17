.class final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;
.super Ljava/lang/Object;
.source "MetroidFusionRoomRenderer.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u0008\u0082\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\nJ\u000e\u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\nR\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;",
        "",
        "<init>",
        "()V",
        "CURRENT_AREA_ROOM",
        "",
        "TILEMAP_POINTER",
        "PALETTE",
        "VRAM",
        "CHUNK",
        "",
        "ROM_START",
        "ROM_END",
        "COMMON_TILEMAP_ASSET",
        "",
        "MAX_PIXELS",
        "layerMap",
        "index",
        "layerControl",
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

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final layerControl(I)J
    .locals 4
    .param p1, "index"    # I

    .line 146
    int-to-long v0, p1

    const-wide/16 v2, 0x2

    mul-long/2addr v0, v2

    const-wide/32 v2, 0x4000008

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public final layerMap(I)J
    .locals 2
    .param p1, "index"    # I

    .line 140
    packed-switch p1, :pswitch_data_0

    .line 143
    const-wide/32 v0, 0x202f000

    goto :goto_0

    .line 142
    :pswitch_0
    const-wide/32 v0, 0x202c000

    goto :goto_0

    .line 141
    :pswitch_1
    const-wide/32 v0, 0x2029000

    .line 144
    :goto_0
    return-wide v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
