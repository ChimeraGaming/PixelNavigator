.class final Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;
.super Ljava/lang/Object;
.source "DragonWarriorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Drawing"
.end annotation


# instance fields
.field final image:Landroid/graphics/Bitmap;

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IILandroid/graphics/Bitmap;)V
    .locals 0

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;->y:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;->image:Landroid/graphics/Bitmap;

    return-void
.end method
