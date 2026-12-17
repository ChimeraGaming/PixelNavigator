.class final Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DoorImage;
.super Ljava/lang/Object;
.source "Legacy2TrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DoorImage"
.end annotation


# instance fields
.field final graphics:[B

.field final image:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>([BLandroid/graphics/Bitmap;)V
    .locals 0

    .line 305
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DoorImage;->graphics:[B

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DoorImage;->image:Landroid/graphics/Bitmap;

    return-void
.end method
