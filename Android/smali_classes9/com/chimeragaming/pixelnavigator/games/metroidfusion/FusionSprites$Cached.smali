.class final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Cached;
.super Ljava/lang/Object;
.source "FusionSprites.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Cached"
.end annotation


# instance fields
.field final image:Landroid/graphics/Bitmap;

.field final pixels:[I


# direct methods
.method constructor <init>([ILandroid/graphics/Bitmap;)V
    .locals 0

    .line 149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Cached;->pixels:[I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Cached;->image:Landroid/graphics/Bitmap;

    return-void
.end method
