.class final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;
.super Ljava/lang/Object;
.source "MetroidFusionTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;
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
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;",
            ">;"
        }
    .end annotation
.end field

.field final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Item;",
            ">;"
        }
    .end annotation
.end field

.field final map:Landroid/graphics/Bitmap;

.field final state:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Item;",
            ">;)V"
        }
    .end annotation

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->map:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->drawings:Ljava/util/List;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->items:Ljava/util/List;

    return-void
.end method
