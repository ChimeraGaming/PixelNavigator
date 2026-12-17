.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$FieldListener;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda7;->f$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda7;->f$1:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;

    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda7;->f$2:J

    return-void
.end method


# virtual methods
.method public final onField(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda7;->f$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda7;->f$1:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda7;->f$2:J

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->lambda$poll$2$com-chimeragaming-pixelnavigator-games-dragonquestv-DragonQuestVTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;JLcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;)V

    return-void
.end method
