.class final Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;
.super Ljava/lang/Object;
.source "AlttpTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Hit"
.end annotation


# instance fields
.field final actor:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;

.field final size:F

.field final x:F

.field final y:F


# direct methods
.method constructor <init>(FFLcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;F)V
    .locals 0

    .line 344
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->x:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->y:F

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->actor:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->size:F

    return-void
.end method
