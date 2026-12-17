.class public final Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;
.super Ljava/lang/Object;
.source "GameAssetOpener.java"


# static fields
.field private static volatile context:Landroid/content/Context;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static initialize(Landroid/content/Context;)V
    .locals 1

    .line 18
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 19
    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    sput-object p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->context:Landroid/content/Context;

    .line 20
    return-void
.end method

.method public static open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 25
    :catch_0
    move-exception p0

    .line 26
    const-string v0, "games/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 27
    const/16 v0, 0x2f

    const/4 v1, 0x6

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    .line 28
    if-ltz v0, :cond_3

    .line 29
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->context:Landroid/content/Context;

    .line 30
    if-eqz v2, :cond_2

    .line 31
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 32
    sget-object v3, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;

    invoke-virtual {v3, v2, v1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    move-result-object v1

    .line 33
    if-eqz v1, :cond_1

    .line 34
    sget-object v3, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    add-int/lit8 v0, v0, 0x1

    .line 35
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 34
    const/4 v0, 0x0

    invoke-virtual {v3, v2, v1, p1, v0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 36
    if-eqz p1, :cond_0

    .line 37
    return-object p1

    .line 36
    :cond_0
    throw p0

    .line 33
    :cond_1
    throw p0

    .line 30
    :cond_2
    throw p0

    .line 28
    :cond_3
    throw p0

    .line 26
    :cond_4
    throw p0
.end method
