.class final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;
.super Ljava/lang/Object;
.source "GoldenSunTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Update"
.end annotation


# instance fields
.field final battle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

.field final location:Ljava/lang/String;

.field final scene:Landroid/graphics/Bitmap;

.field final state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

.field final world:Landroid/graphics/Bitmap;

.field final worldX:F

.field final worldY:F


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;FF)V
    .locals 0

    .line 437
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->world:Landroid/graphics/Bitmap;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->worldX:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->worldY:F

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->scene:Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->battle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    const-string p1, "World Map"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->location:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;)V
    .locals 0

    .line 437
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->battle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->scene:Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->world:Landroid/graphics/Bitmap;

    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->worldY:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->worldX:F

    const-string p1, "BattleDex"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->location:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 0

    .line 437
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->scene:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->location:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->battle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->world:Landroid/graphics/Bitmap;

    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->worldY:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->worldX:F

    return-void
.end method
