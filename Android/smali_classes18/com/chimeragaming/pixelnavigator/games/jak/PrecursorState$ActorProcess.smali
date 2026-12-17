.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;
.super Ljava/lang/Object;
.source "PrecursorState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ActorProcess"
.end annotation


# instance fields
.field final entity:I

.field final id:I

.field final process:I


# direct methods
.method constructor <init>(III)V
    .locals 0

    .line 613
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 614
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;->id:I

    .line 615
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;->entity:I

    .line 616
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;->process:I

    .line 617
    return-void
.end method
