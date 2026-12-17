.class final Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;
.super Ljava/lang/Object;
.source "OracleAgesTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Placement"
.end annotation


# instance fields
.field final id:I

.field final kind:I

.field final subId:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIIII)V
    .locals 0

    .line 1364
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1365
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;->kind:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;->id:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;->subId:I

    return-void
.end method
