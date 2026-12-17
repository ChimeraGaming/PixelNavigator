.class final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Item;
.super Ljava/lang/Object;
.source "MetroidFusionTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;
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

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Item;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Item;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Item;->type:I

    return-void
.end method
