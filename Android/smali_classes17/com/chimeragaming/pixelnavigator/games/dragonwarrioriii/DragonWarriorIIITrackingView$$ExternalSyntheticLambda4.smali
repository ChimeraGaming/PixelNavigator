.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$Session;

.field public final synthetic f$2:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$$ExternalSyntheticLambda4;->f$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$$ExternalSyntheticLambda4;->f$1:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$Session;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$$ExternalSyntheticLambda4;->f$2:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$$ExternalSyntheticLambda4;->f$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$$ExternalSyntheticLambda4;->f$1:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$Session;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$$ExternalSyntheticLambda4;->f$2:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView;->lambda$poll$4$com-chimeragaming-pixelnavigator-games-dragonwarrioriii-DragonWarriorIIITrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIITrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)V

    return-void
.end method
