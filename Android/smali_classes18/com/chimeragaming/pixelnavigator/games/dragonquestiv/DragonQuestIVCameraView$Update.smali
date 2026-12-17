.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;
.super Ljava/lang/Object;
.source "DragonQuestIVCameraView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Update"
.end annotation


# instance fields
.field final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;",
            ">;"
        }
    .end annotation
.end field

.field final scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

.field final state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;",
            ">;)V"
        }
    .end annotation

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->actors:Ljava/util/List;

    return-void
.end method
