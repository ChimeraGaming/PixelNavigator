.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$PriorityOverride;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$$ExternalSyntheticLambda0;->f$1:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final apply(ZIII[B)I
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$$ExternalSyntheticLambda0;->f$1:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$$ExternalSyntheticLambda0;->f$2:I

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->lambda$augment$0$com-chimeragaming-pixelnavigator-games-finalfantasyv-FinalFantasyVActorGraphics(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;IZIII[B)I

    move-result p1

    return p1
.end method
