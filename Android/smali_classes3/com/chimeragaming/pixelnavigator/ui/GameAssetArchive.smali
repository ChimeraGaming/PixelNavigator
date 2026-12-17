.class public final Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;
.super Ljava/io/InputStream;
.source "GameAssetArchive.java"


# instance fields
.field private bundled:Ljava/util/zip/ZipInputStream;

.field private closed:Z

.field private current:Ljava/io/InputStream;

.field private final pending:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private root:Ljava/io/File;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 15
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->pending:Ljava/util/ArrayDeque;

    .line 21
    :try_start_0
    new-instance v0, Ljava/util/zip/ZipInputStream;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->bundled:Ljava/util/zip/ZipInputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    return-void

    .line 23
    :catch_0
    move-exception v0

    .line 24
    const-string v1, "games/"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, ".zip"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 25
    const/16 v1, 0x2f

    const/4 v2, 0x6

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 26
    if-ltz v1, :cond_2

    .line 27
    invoke-virtual {p2, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 28
    sget-object v1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;

    invoke-virtual {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    move-result-object p2

    .line 29
    if-eqz p2, :cond_1

    sget-object v1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    invoke-virtual {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->isInstalled(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 30
    sget-object v1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    invoke-virtual {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->installDirectory(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->root:Ljava/io/File;

    .line 31
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->root:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 32
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->pending:Ljava/util/ArrayDeque;

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->root:Ljava/io/File;

    invoke-virtual {p1, p2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 34
    return-void

    .line 31
    :cond_0
    throw v0

    .line 29
    :cond_1
    throw v0

    .line 26
    :cond_2
    throw v0

    .line 24
    :cond_3
    throw v0
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->closed:Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->pending:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 69
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->current:Ljava/io/InputStream;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->current:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 70
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->bundled:Ljava/util/zip/ZipInputStream;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->bundled:Ljava/util/zip/ZipInputStream;

    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V

    .line 71
    :cond_1
    return-void

    .line 70
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->bundled:Ljava/util/zip/ZipInputStream;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->bundled:Ljava/util/zip/ZipInputStream;

    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->close()V

    :cond_2
    throw v0
.end method

.method public getNextEntry()Ljava/util/zip/ZipEntry;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->closed:Z

    if-nez v0, :cond_9

    .line 38
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->bundled:Ljava/util/zip/ZipInputStream;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->bundled:Ljava/util/zip/ZipInputStream;

    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v0

    return-object v0

    .line 39
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->current:Ljava/io/InputStream;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->current:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->current:Ljava/io/InputStream;

    .line 40
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->pending:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    .line 41
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->pending:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 42
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->root:Ljava/io/File;

    invoke-virtual {v0, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->root:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    .line 43
    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Unsafe installed game asset"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 44
    :cond_3
    :goto_1
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_0

    .line 45
    :cond_4
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 46
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 47
    if-eqz v0, :cond_6

    .line 48
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v2}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 49
    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    :goto_2
    if-ltz v2, :cond_5

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->pending:Ljava/util/ArrayDeque;

    aget-object v4, v0, v2

    invoke-virtual {v3, v4}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, -0x1

    goto :goto_2

    .line 50
    :cond_5
    goto :goto_0

    .line 47
    :cond_6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cannot read installed game assets"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 52
    :cond_7
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->root:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/nio/file/Path;->relativize(Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-interface {v1}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object v1

    sget-char v2, Ljava/io/File;->separatorChar:C

    const/16 v3, 0x2f

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    .line 53
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->current:Ljava/io/InputStream;

    .line 54
    new-instance v2, Ljava/util/zip/ZipEntry;

    invoke-direct {v2, v1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Ljava/util/zip/ZipEntry;->setSize(J)V

    return-object v2

    .line 56
    :cond_8
    return-object v1

    .line 37
    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Game archive is closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public read()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->closed:Z

    if-nez v0, :cond_2

    .line 61
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->bundled:Ljava/util/zip/ZipInputStream;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->bundled:Ljava/util/zip/ZipInputStream;

    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->read()I

    move-result v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->current:Ljava/io/InputStream;

    if-nez v0, :cond_1

    const/4 v0, -0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->current:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    :goto_0
    return v0

    .line 60
    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Game archive is closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public read([BII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->closed:Z

    if-nez v0, :cond_2

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->bundled:Ljava/util/zip/ZipInputStream;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->bundled:Ljava/util/zip/ZipInputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/zip/ZipInputStream;->read([BII)I

    move-result p1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->current:Ljava/io/InputStream;

    if-nez v0, :cond_1

    const/4 p1, -0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->current:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    :goto_0
    return p1

    .line 64
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Game archive is closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
