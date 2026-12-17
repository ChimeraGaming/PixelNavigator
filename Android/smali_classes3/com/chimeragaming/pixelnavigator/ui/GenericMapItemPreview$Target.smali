.class final Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;
.super Ljava/lang/Object;
.source "GenericMapItemPreview.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Target"
.end annotation


# instance fields
.field final itemId:I

.field final name:Ljava/lang/String;

.field final radius:F

.field final x:F

.field final y:F


# direct methods
.method constructor <init>(FFFLjava/lang/String;I)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->x:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->y:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->radius:F

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->name:Ljava/lang/String;

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->itemId:I

    .line 30
    return-void
.end method
