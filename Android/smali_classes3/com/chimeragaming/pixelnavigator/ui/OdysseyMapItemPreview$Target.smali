.class final Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;
.super Ljava/lang/Object;
.source "OdysseyMapItemPreview.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Target"
.end annotation


# instance fields
.field final id:I

.field final kind:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final radius:F

.field final x:F

.field final y:F


# direct methods
.method constructor <init>(FFFILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->x:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->y:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->radius:F

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->id:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->name:Ljava/lang/String;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;->kind:Ljava/lang/String;

    .line 34
    return-void
.end method
