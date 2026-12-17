.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;
.super Ljava/lang/Object;
.source "PrecursorState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pose"
.end annotation


# instance fields
.field final frame:I

.field final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 291
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 292
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;->name:Ljava/lang/String;

    .line 293
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;->frame:I

    .line 294
    return-void
.end method


# virtual methods
.method same(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;)Z
    .locals 2

    .line 297
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;->name:Ljava/lang/String;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;->frame:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;->frame:I

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
