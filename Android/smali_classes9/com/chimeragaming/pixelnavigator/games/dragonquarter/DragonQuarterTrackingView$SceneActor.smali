.class final Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;
.super Ljava/lang/Object;
.source "DragonQuarterTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SceneActor"
.end annotation


# instance fields
.field final elevation:F

.field final pointer:I

.field final type:I

.field final x:F

.field final y:F


# direct methods
.method constructor <init>(FFFII)V
    .locals 0

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 144
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;->x:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;->elevation:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;->y:F

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;->pointer:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$SceneActor;->type:I

    .line 145
    return-void
.end method
