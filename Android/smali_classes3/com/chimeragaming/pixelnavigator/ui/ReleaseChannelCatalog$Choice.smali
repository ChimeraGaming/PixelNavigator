.class public final Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;
.super Ljava/lang/Object;
.source "ReleaseChannelCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Choice"
.end annotation


# instance fields
.field private final build:Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

.field public final prerelease:Z

.field public final release:Lorg/json/JSONObject;

.field public final tag:Ljava/lang/String;

.field private final version:Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;


# direct methods
.method private constructor <init>(Lorg/json/JSONObject;Ljava/lang/String;ZLcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->release:Lorg/json/JSONObject;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->tag:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->prerelease:Z

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->version:Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->build:Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

    .line 23
    return-void
.end method

.method synthetic constructor <init>(Lorg/json/JSONObject;Ljava/lang/String;ZLcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$1;)V
    .locals 0

    .line 15
    invoke-direct/range {p0 .. p5}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;-><init>(Lorg/json/JSONObject;Ljava/lang/String;ZLcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;)V

    return-void
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->build:Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->version:Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;

    return-object p0
.end method


# virtual methods
.method public label()Ljava/lang/String;
    .locals 4

    .line 24
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->build:Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->tag:Ljava/lang/String;

    goto :goto_2

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->tag:Ljava/lang/String;

    const-string v2, "v"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->tag:Ljava/lang/String;

    const-string v2, "V"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, ""

    goto :goto_1

    :cond_2
    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->tag:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->build:Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->prerelease:Z

    if-eqz v2, :cond_3

    const-string v2, "Prerelease: "

    goto :goto_3

    :cond_3
    const-string v2, "Latest release: "

    :goto_3
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public versionName()Ljava/lang/String;
    .locals 2

    .line 25
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->build:Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->tag:Ljava/lang/String;

    const-string v1, "v"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->tag:Ljava/lang/String;

    const-string v1, "V"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->tag:Ljava/lang/String;

    goto :goto_1

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->tag:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->build:Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;->versionName:Ljava/lang/String;

    :goto_1
    return-object v0
.end method
