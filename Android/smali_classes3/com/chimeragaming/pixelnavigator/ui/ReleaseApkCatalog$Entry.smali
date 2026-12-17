.class public final Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;
.super Ljava/lang/Object;
.source "ReleaseApkCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Entry"
.end annotation


# instance fields
.field public final bytes:J

.field public final name:Ljava/lang/String;

.field public final sha256:Ljava/lang/String;

.field public final url:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;->name:Ljava/lang/String;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;->url:Ljava/lang/String;

    const-wide/16 p1, 0x0

    invoke-static {p1, p2, p3, p4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;->bytes:J

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;->sha256:Ljava/lang/String;

    .line 16
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$1;)V
    .locals 0

    .line 11
    invoke-direct/range {p0 .. p5}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public available()Z
    .locals 4

    .line 19
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URI;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;->url:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 20
    const-string v2, "https"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 21
    :catch_0
    move-exception v1

    return v0
.end method

.method public detail()Ljava/lang/String;
    .locals 5

    .line 24
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;->available()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Download unavailable"

    return-object v0

    .line 25
    :cond_0
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;->bytes:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    const-string v0, "Size unavailable"

    goto :goto_0

    :cond_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;->bytes:J

    long-to-double v1, v1

    const-wide/high16 v3, 0x4130000000000000L    # 1048576.0

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.1f MB"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method
