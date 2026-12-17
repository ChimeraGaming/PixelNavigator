.class public final Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog;
.super Ljava/lang/Object;
.source "ReleaseApkCatalog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 30
    if-eqz p1, :cond_3

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".apk"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 31
    :cond_0
    nop

    .line 32
    if-eqz p5, :cond_1

    const-string v0, "(?i)sha256:[a-f0-9]{64}"

    invoke-virtual {p5, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x7

    invoke-virtual {p5, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p5

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p5, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p5

    move-object v5, p5

    goto :goto_0

    .line 33
    :cond_1
    const/4 p5, 0x0

    move-object v5, p5

    :goto_0
    new-instance p5, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;

    if-nez p2, :cond_2

    const-string p2, ""

    :cond_2
    move-object v2, p2

    const/4 v6, 0x0

    move-object v0, p5

    move-object v1, p1

    move-wide v3, p3

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$1;)V

    invoke-interface {p0, p5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 34
    return-void

    .line 30
    :cond_3
    :goto_1
    return-void
.end method

.method public static requiresChoice(Ljava/util/List;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;",
            ">;)Z"
        }
    .end annotation

    .line 38
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    const/4 v0, 0x1

    if-le p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static select(Ljava/util/List;I)Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;",
            ">;I)",
            "Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;"
        }
    .end annotation

    .line 40
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;

    .line 41
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;->available()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 42
    return-object p0

    .line 41
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "This APK has no usable download link: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;->name:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static snapshot(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;",
            ">;"
        }
    .end annotation

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
