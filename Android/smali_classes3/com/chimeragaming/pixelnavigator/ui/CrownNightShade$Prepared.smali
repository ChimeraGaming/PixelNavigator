.class final Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;
.super Ljava/lang/Object;
.source "CrownNightShade.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Prepared"
.end annotation


# instance fields
.field image:Landroid/graphics/Bitmap;

.field previous:Landroid/graphics/Bitmap;

.field final revision:I


# direct methods
.method constructor <init>(ILandroid/graphics/Bitmap;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;->revision:I

    .line 53
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Prepared;->previous:Landroid/graphics/Bitmap;

    .line 54
    return-void
.end method
