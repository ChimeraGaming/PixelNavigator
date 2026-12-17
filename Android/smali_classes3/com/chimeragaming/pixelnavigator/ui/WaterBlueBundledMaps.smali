.class public final Lcom/chimeragaming/pixelnavigator/ui/WaterBlueBundledMaps;
.super Ljava/lang/Object;
.source "WaterBlueBundledMaps.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static available(Landroid/content/Context;)Z
    .locals 1

    .line 11
    const-string v0, "pokemon_water_blue"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/WaterBlueBundledMaps;->available(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static available(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    .line 27
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "/maps/map_0_0.png"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 29
    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    .line 30
    :goto_0
    if-eqz p0, :cond_1

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 29
    :cond_1
    return p1

    .line 27
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 30
    :catch_0
    move-exception p0

    .line 31
    return v0
.end method

.method public static availableEclat(Landroid/content/Context;)Z
    .locals 1

    .line 19
    const-string v0, "pokemon_eclat_pourpre"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/WaterBlueBundledMaps;->available(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static availableSunset(Landroid/content/Context;)Z
    .locals 1

    .line 15
    const-string v0, "pokemon_sunset_edition"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/WaterBlueBundledMaps;->available(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static availableTreJohto(Landroid/content/Context;)Z
    .locals 1

    .line 23
    const-string v0, "pokemon_team_rocket_edition_dragonsden"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/WaterBlueBundledMaps;->available(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
