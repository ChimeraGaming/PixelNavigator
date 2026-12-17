.class final Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;
.super Ljava/lang/Object;
.source "MapItemTapLabels.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Target"
.end annotation


# instance fields
.field item:I

.field name:Ljava/lang/String;

.field radius:F

.field x:F

.field y:F


# direct methods
.method constructor <init>(FFFILjava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;->x:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;->y:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;->radius:F

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;->item:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;->name:Ljava/lang/String;

    return-void
.end method
