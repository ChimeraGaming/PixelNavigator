.class final Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Update;
.super Ljava/lang/Object;
.source "Legacy2TrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Update"
.end annotation


# instance fields
.field final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;",
            ">;"
        }
    .end annotation
.end field

.field final area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

.field final map:Landroid/graphics/Bitmap;

.field final state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;Landroid/graphics/Bitmap;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;",
            "Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;",
            ">;)V"
        }
    .end annotation

    .line 309
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 310
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Update;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Update;->map:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Update;->actors:Ljava/util/List;

    .line 311
    return-void
.end method
