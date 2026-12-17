.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface;
.super Ljava/lang/Object;
.source "PrecursorWorldSurface.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static layer(Landroid/content/res/AssetManager;Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 15
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 16
    const/4 v1, 0x0

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 17
    iput p2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 18
    if-eqz p3, :cond_0

    const/4 v1, 0x1

    :cond_0
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    .line 20
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 21
    const/4 p2, 0x0

    :try_start_0
    invoke-static {p0, p2, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 23
    :cond_1
    if-eqz p2, :cond_3

    .line 24
    if-eqz p3, :cond_2

    .line 27
    new-instance p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;

    invoke-direct {p0, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;-><init>(Landroid/graphics/Bitmap;I)V

    .line 28
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->clearBorder()V

    .line 29
    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface$OceanMask;->writeTo(Landroid/graphics/Bitmap;)V

    .line 31
    :cond_2
    return-object p2

    .line 23
    :cond_3
    new-instance p0, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Could not decode "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 20
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_4

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_0
    throw p1
.end method
