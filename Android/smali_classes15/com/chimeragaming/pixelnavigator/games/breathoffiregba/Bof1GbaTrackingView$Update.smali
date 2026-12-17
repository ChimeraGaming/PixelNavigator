.class final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;
.super Ljava/lang/Object;
.source "Bof1GbaTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Update"
.end annotation


# instance fields
.field final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;",
            ">;"
        }
    .end annotation
.end field

.field detail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

.field final dex:[Lorg/json/JSONObject;

.field entrances:Lorg/json/JSONArray;

.field final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Pickup;",
            ">;"
        }
    .end annotation
.end field

.field final message:Ljava/lang/String;

.field final scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

.field final state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;Ljava/util/List;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Pickup;",
            ">;)V"
        }
    .end annotation

    .line 399
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->dex:[Lorg/json/JSONObject;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->actors:Ljava/util/List;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->items:Ljava/util/List;

    const-string p1, "Live"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->message:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;Ljava/util/List;[Lorg/json/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;",
            ">;[",
            "Lorg/json/JSONObject;",
            ")V"
        }
    .end annotation

    .line 400
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->actors:Ljava/util/List;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->dex:[Lorg/json/JSONObject;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->items:Ljava/util/List;

    const-string p1, "Battle"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->message:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 398
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->dex:[Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->actors:Ljava/util/List;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->items:Ljava/util/List;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->message:Ljava/lang/String;

    return-void
.end method
