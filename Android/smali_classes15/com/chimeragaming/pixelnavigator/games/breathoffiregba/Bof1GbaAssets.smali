.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaAssets;
.super Ljava/lang/Object;
.source "Bof1GbaAssets.java"


# static fields
.field private static available:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized hasBundled(Landroid/content/Context;)Z
    .locals 7

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaAssets;

    monitor-enter v0

    .line 11
    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaAssets;->available:Ljava/lang/Boolean;

    if-eqz v1, :cond_0

    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaAssets;->available:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    monitor-exit v0

    return p0

    .line 13
    :cond_0
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0xd

    if-ge v2, v3, :cond_9

    .line 14
    const/16 v3, 0x9

    if-ge v2, v3, :cond_1

    :try_start_1
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v4, "maps/bank_%02d.bin"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    .line 15
    :cond_1
    if-ne v2, v3, :cond_2

    const-string v3, "maps/catalog.json"

    goto :goto_1

    :cond_2
    const/16 v3, 0xa

    if-ne v2, v3, :cond_3

    const-string v3, "maps/sectors.bin"

    goto :goto_1

    :cond_3
    const/16 v3, 0xb

    if-ne v2, v3, :cond_4

    const-string v3, "sprites/templates.bin"

    goto :goto_1

    :cond_4
    const-string v3, "battle/enemies.json"

    .line 16
    :goto_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "games/breath_of_fire_gba/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 17
    :try_start_2
    invoke-virtual {v3}, Ljava/io/InputStream;->read()I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_6

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaAssets;->available:Ljava/lang/Boolean;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 18
    if-eqz v3, :cond_5

    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 17
    :cond_5
    monitor-exit v0

    return v1

    .line 18
    :cond_6
    if-eqz v3, :cond_7

    :try_start_4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 13
    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 16
    :catchall_0
    move-exception p0

    if-eqz v3, :cond_8

    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v2

    :try_start_6
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_2
    throw p0

    .line 20
    :cond_9
    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaAssets;->available:Ljava/lang/Boolean;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 21
    :goto_3
    goto :goto_4

    :catch_0
    move-exception p0

    :try_start_7
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaAssets;->available:Ljava/lang/Boolean;

    goto :goto_3

    .line 22
    :goto_4
    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaAssets;->available:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    monitor-exit v0

    return p0

    .line 10
    :catchall_2
    move-exception p0

    monitor-exit v0

    throw p0
.end method
