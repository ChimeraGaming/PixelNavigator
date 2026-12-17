.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

.field public final synthetic f$2:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Ljava/lang/Exception;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda6;->f$0:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda6;->f$1:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda6;->f$2:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda6;->f$0:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda6;->f$1:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda6;->f$2:Ljava/lang/Exception;

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-poolradiance-PoolRadianceTrackingView(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Ljava/lang/Exception;)V

    return-void
.end method
