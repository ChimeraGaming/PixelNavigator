.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$ActorFrame;
.super Ljava/lang/Object;
.source "FinalFantasyIVTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ActorFrame"
.end annotation


# instance fields
.field final bounds:Landroid/graphics/Rect;

.field final bucket:I

.field final frame:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;

.field final index:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IILcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;II)V
    .locals 2

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$ActorFrame;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$ActorFrame;->y:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$ActorFrame;->frame:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$ActorFrame;->bucket:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$ActorFrame;->index:I

    new-instance p4, Landroid/graphics/Rect;

    iget p5, p3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;->x:I

    add-int/2addr p5, p1

    iget v0, p3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;->y:I

    add-int/2addr v0, p2

    iget v1, p3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;->x:I

    add-int/2addr p1, v1

    iget-object v1, p3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    add-int/2addr p1, v1

    iget v1, p3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;->y:I

    add-int/2addr p2, v1

    iget-object p3, p3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Frame;->image:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    add-int/2addr p2, p3

    invoke-direct {p4, p5, v0, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVTrackingView$ActorFrame;->bounds:Landroid/graphics/Rect;

    return-void
.end method
