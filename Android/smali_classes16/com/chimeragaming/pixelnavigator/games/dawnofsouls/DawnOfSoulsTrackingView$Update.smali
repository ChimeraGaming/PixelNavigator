.class final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Update;
.super Ljava/lang/Object;
.source "DawnOfSoulsTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Update"
.end annotation


# instance fields
.field final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;",
            ">;"
        }
    .end annotation
.end field

.field final foregroundOverlays:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;",
            ">;"
        }
    .end annotation
.end field

.field final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$MarkedItem;",
            ">;"
        }
    .end annotation
.end field

.field final map:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;

.field final state:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

.field final terrainOverlays:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;",
            ">;)V"
        }
    .end annotation

    .line 262
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;Ljava/util/List;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$MarkedItem;",
            ">;)V"
        }
    .end annotation

    .line 263
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$MarkedItem;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;",
            ">;)V"
        }
    .end annotation

    .line 264
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$MarkedItem;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;",
            ">;)V"
        }
    .end annotation

    .line 265
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Update;->actors:Ljava/util/List;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Update;->items:Ljava/util/List;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Update;->terrainOverlays:Ljava/util/List;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Update;->foregroundOverlays:Ljava/util/List;

    return-void
.end method
