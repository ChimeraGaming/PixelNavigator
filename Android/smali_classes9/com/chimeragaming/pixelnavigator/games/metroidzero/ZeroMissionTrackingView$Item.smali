.class final Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Item;
.super Ljava/lang/Object;
.source "ZeroMissionTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Item"
.end annotation


# instance fields
.field final type:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(III)V
    .locals 0

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Item;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Item;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Item;->type:I

    return-void
.end method
