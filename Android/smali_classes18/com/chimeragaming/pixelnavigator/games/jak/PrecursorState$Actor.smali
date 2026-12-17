.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;
.super Ljava/lang/Object;
.source "PrecursorState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Actor"
.end annotation


# instance fields
.field final id:I

.field final x:F

.field final y:F

.field final z:F


# direct methods
.method constructor <init>(IFFF)V
    .locals 0

    .line 603
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 604
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->id:I

    .line 605
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->x:F

    .line 606
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->y:F

    .line 607
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->z:F

    .line 608
    return-void
.end method
