.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;
.super Ljava/lang/Object;
.source "FinalFantasyVITrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Drawing"
.end annotation


# instance fields
.field final image:Landroid/graphics/Bitmap;

.field final priority:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IILandroid/graphics/Bitmap;I)V
    .locals 0

    .line 203
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;->y:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;->image:Landroid/graphics/Bitmap;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;->priority:I

    return-void
.end method
