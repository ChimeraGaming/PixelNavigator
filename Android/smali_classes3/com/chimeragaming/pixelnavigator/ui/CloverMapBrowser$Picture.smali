.class final Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$Picture;
.super Ljava/lang/Object;
.source "CloverMapBrowser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Picture"
.end annotation


# instance fields
.field final map:Landroid/graphics/Bitmap;

.field final objectLeft:I

.field final objectTop:I

.field final objects:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;II)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$Picture;->map:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$Picture;->objects:Landroid/graphics/Bitmap;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$Picture;->objectLeft:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$Picture;->objectTop:I

    return-void
.end method
