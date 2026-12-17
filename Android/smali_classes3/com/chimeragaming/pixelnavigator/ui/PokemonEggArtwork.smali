.class public final Lcom/chimeragaming/pixelnavigator/ui/PokemonEggArtwork;
.super Ljava/lang/Object;
.source "PokemonEggArtwork.java"


# static fields
.field private static volatile mariomon:Landroid/graphics/Bitmap;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static load(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 4

    .line 15
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    const-string v1, "pokemon_monomyth"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 p1, 0x195

    const/4 v1, 0x1

    invoke-static {p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->icon(Landroid/content/Context;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 16
    :cond_0
    const/4 v1, 0x0

    if-eqz p0, :cond_6

    const-string v2, "mariomon"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    .line 17
    :cond_1
    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonEggArtwork;->mariomon:Landroid/graphics/Bitmap;

    .line 18
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_2

    return-object p1

    .line 19
    :cond_2
    const-class p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonEggArtwork;

    monitor-enter p1

    .line 20
    :try_start_0
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonEggArtwork;->mariomon:Landroid/graphics/Bitmap;

    .line 21
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_3

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    return-object v2

    .line 22
    :cond_3
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v2, "games/mariomon/hud/egg.png"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 23
    :try_start_2
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-boolean v0, v2, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 24
    invoke-static {p0, v1, v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonEggArtwork;->mariomon:Landroid/graphics/Bitmap;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 25
    if-eqz p0, :cond_4

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 26
    :cond_4
    :try_start_4
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonEggArtwork;->mariomon:Landroid/graphics/Bitmap;

    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    return-object p0

    .line 22
    :catchall_0
    move-exception v0

    if-eqz p0, :cond_5

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_6
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_0
    throw v0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 25
    :catch_0
    move-exception p0

    :try_start_7
    monitor-exit p1

    return-object v1

    .line 27
    :catchall_2
    move-exception p0

    monitor-exit p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    throw p0

    .line 16
    :cond_6
    :goto_1
    return-object v1
.end method
