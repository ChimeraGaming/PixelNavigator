.class final Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Portal;
.super Ljava/lang/Object;
.source "OracleSeasonsTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Portal"
.end annotation


# instance fields
.field final room:I

.field final visibleSpot:Z

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIIZ)V
    .locals 0

    .line 1572
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1573
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Portal;->room:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Portal;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Portal;->y:I

    iput-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Portal;->visibleSpot:Z

    return-void
.end method
