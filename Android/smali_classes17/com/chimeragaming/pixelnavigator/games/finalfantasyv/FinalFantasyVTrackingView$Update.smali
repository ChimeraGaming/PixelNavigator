.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;
.super Ljava/lang/Object;
.source "FinalFantasyVTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;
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
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Drawing;",
            ">;"
        }
    .end annotation
.end field

.field final map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

.field final state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Drawing;",
            ">;)V"
        }
    .end annotation

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->actors:Ljava/util/List;

    return-void
.end method
