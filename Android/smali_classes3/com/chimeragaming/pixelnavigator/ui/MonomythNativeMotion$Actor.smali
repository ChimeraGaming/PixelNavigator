.class final Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;
.super Ljava/lang/Object;
.source "MonomythNativeMotion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Actor"
.end annotation


# instance fields
.field final bitmap:Landroid/graphics/Bitmap;

.field final graphics:I

.field final priority:I

.field final x:F

.field final y:F


# direct methods
.method constructor <init>(IFFILandroid/graphics/Bitmap;)V
    .locals 0

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->graphics:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->x:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->y:F

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->priority:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->bitmap:Landroid/graphics/Bitmap;

    return-void
.end method
