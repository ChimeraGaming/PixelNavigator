.class final Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;
.super Ljava/lang/Object;
.source "OracleAgesTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ProjectedActor"
.end annotation


# instance fields
.field final frames:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;",
            ">;>;"
        }
    .end annotation
.end field

.field final icon:Landroid/graphics/Bitmap;

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IILjava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/ArrayList<",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;",
            ">;>;)V"
        }
    .end annotation

    .line 1391
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;-><init>(IILjava/util/ArrayList;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method constructor <init>(IILjava/util/ArrayList;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/ArrayList<",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;",
            ">;>;",
            "Landroid/graphics/Bitmap;",
            ")V"
        }
    .end annotation

    .line 1392
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1393
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;->y:I

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;->frames:Ljava/util/ArrayList;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;->icon:Landroid/graphics/Bitmap;

    return-void
.end method
