.class final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameResult;
.super Ljava/lang/Object;
.source "TreJohtoNativeMotion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FrameResult"
.end annotation


# instance fields
.field final bitmap:Landroid/graphics/Bitmap;

.field final signature:I


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;I)V
    .locals 0

    .line 652
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 653
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameResult;->bitmap:Landroid/graphics/Bitmap;

    .line 654
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameResult;->signature:I

    .line 655
    return-void
.end method
