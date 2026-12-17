.class final Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;
.super Ljava/lang/Object;
.source "OracleAgesTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SeedTree"
.end annotation


# instance fields
.field final icon:Landroid/graphics/Bitmap;

.field final name:Ljava/lang/String;

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IILjava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 1402
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1403
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;->y:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;->name:Ljava/lang/String;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;->icon:Landroid/graphics/Bitmap;

    return-void
.end method
