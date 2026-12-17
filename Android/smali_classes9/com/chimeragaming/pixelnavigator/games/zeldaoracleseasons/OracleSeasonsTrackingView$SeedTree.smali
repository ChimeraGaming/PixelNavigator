.class final Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;
.super Ljava/lang/Object;
.source "OracleSeasonsTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SeedTree"
.end annotation


# instance fields
.field final icon:Landroid/graphics/Bitmap;

.field final name:Ljava/lang/String;

.field final season:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IILjava/lang/String;ILandroid/graphics/Bitmap;)V
    .locals 0

    .line 1529
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1530
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->y:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->name:Ljava/lang/String;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->season:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->icon:Landroid/graphics/Bitmap;

    return-void
.end method
