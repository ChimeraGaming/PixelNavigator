.class final Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;
.super Ljava/lang/Object;
.source "DragonWarriorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;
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
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;",
            ">;"
        }
    .end annotation
.end field

.field final map:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;

.field final state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Drawing;",
            ">;)V"
        }
    .end annotation

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;->actors:Ljava/util/List;

    return-void
.end method
