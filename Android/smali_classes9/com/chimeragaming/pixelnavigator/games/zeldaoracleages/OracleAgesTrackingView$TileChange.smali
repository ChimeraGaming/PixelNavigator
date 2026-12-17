.class final Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;
.super Ljava/lang/Object;
.source "OracleAgesTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TileChange"
.end annotation


# instance fields
.field sheet:Landroid/graphics/Bitmap;

.field final tile:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(III)V
    .locals 0

    .line 1454
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;->tile:I

    return-void
.end method
