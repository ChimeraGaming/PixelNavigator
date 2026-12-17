.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/FrameLayout;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/FrameLayout;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda5;->f$0:Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda5;->f$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda5;->f$0:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell$$ExternalSyntheticLambda5;->f$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameMapShell;->lambda$install$5(Landroid/widget/FrameLayout;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    return-void
.end method
