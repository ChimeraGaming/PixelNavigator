.class public final Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;
.super Ljava/lang/Object;
.source "DsvObjects.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Pose"
.end annotation


# instance fields
.field public final clipped:Z

.field public final frame:I

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(FFIZ)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;->x:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;->y:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;->frame:I

    iput-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;->clipped:Z

    .line 34
    return-void
.end method
