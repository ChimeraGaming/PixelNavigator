.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Session;

.field public final synthetic f$2:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$$ExternalSyntheticLambda4;->f$0:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$$ExternalSyntheticLambda4;->f$1:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Session;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$$ExternalSyntheticLambda4;->f$2:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$$ExternalSyntheticLambda4;->f$0:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$$ExternalSyntheticLambda4;->f$1:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Session;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$$ExternalSyntheticLambda4;->f$2:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView;->lambda$poll$5$com-chimeragaming-pixelnavigator-games-dawnofsouls-DawnOfSoulsTrackingView(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;)V

    return-void
.end method
