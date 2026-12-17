.class final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;
.super Ljava/lang/Object;
.source "GoldenSunTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DrawActor"
.end annotation


# instance fields
.field final actor:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

.field final image:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 436
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;->image:Landroid/graphics/Bitmap;

    return-void
.end method
