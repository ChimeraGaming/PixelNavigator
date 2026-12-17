.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;

.field public final synthetic f$2:Landroid/graphics/Bitmap;

.field public final synthetic f$3:I

.field public final synthetic f$4:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;Landroid/graphics/Bitmap;ILcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda4;->f$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda4;->f$1:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda4;->f$2:Landroid/graphics/Bitmap;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda4;->f$3:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda4;->f$4:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda4;->f$0:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda4;->f$1:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda4;->f$2:Landroid/graphics/Bitmap;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda4;->f$3:I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$$ExternalSyntheticLambda4;->f$4:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;->lambda$poll$4$com-chimeragaming-pixelnavigator-games-dragonwarrior-DragonWarriorTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;Landroid/graphics/Bitmap;ILcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;)V

    return-void
.end method
