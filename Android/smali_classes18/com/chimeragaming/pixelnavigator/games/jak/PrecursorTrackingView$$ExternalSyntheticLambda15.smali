.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Ljava/lang/String;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda15;->f$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda15;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda15;->f$2:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda15;->f$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda15;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda15;->f$2:Z

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->lambda$showPoint$18$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Ljava/lang/String;ZLandroid/content/DialogInterface;I)V

    return-void
.end method
