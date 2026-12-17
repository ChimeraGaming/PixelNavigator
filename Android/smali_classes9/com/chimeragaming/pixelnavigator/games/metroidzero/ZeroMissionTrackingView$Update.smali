.class final Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;
.super Ljava/lang/Object;
.source "ZeroMissionTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Update"
.end annotation


# instance fields
.field final drawings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;",
            ">;"
        }
    .end annotation
.end field

.field final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Item;",
            ">;"
        }
    .end annotation
.end field

.field final map:Landroid/graphics/Bitmap;

.field final state:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Item;",
            ">;)V"
        }
    .end annotation

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->map:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->drawings:Ljava/util/List;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->items:Ljava/util/List;

    return-void
.end method
