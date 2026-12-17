.class public final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState$Snapshot;
.super Ljava/lang/Object;
.source "GoldenSunWorldState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(FF)V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState$Snapshot;->x:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState$Snapshot;->y:F

    return-void
.end method
