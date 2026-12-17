.class public final Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;
.super Ljava/lang/Object;
.source "GitHubUpdateChecker.kt"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "UpdateAvailable"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003J=\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u00d6\u0003J\t\u0010\u001c\u001a\u00020\u001dH\u00d6\u0001J\t\u0010\u001e\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000cR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;",
        "Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;",
        "version",
        "",
        "name",
        "bodyMarkdown",
        "releaseUrl",
        "apk",
        "Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;)V",
        "getVersion",
        "()Ljava/lang/String;",
        "getName",
        "getBodyMarkdown",
        "getReleaseUrl",
        "getApk",
        "()Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "",
        "toString",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private availableApks:Ljava/util/List;

.field private final apk:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;

.field private final bodyMarkdown:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final releaseUrl:Ljava/lang/String;

.field private final version:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;)V
    .locals 1
    .param p1, "version"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "bodyMarkdown"    # Ljava/lang/String;
    .param p4, "releaseUrl"    # Ljava/lang/String;
    .param p5, "apk"    # Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;

    const-string v0, "version"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bodyMarkdown"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "releaseUrl"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->version:Ljava/lang/String;

    .line 25
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->name:Ljava/lang/String;

    .line 26
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->bodyMarkdown:Ljava/lang/String;

    .line 27
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->releaseUrl:Ljava/lang/String;

    .line 28
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->apk:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;

    .line 23
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->version:Ljava/lang/String;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->name:Ljava/lang/String;

    :cond_1
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->bodyMarkdown:Ljava/lang/String;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->releaseUrl:Ljava/lang/String;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->apk:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;

    :cond_4
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;)Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->version:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->bodyMarkdown:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->releaseUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->apk:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;)Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;
    .locals 7

    const-string v0, "version"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bodyMarkdown"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "releaseUrl"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->version:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->version:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->name:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->name:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->bodyMarkdown:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->bodyMarkdown:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->releaseUrl:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->releaseUrl:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->apk:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->apk:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getApk()Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->apk:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;

    return-object v0
.end method

.method public final getBodyMarkdown()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->bodyMarkdown:Ljava/lang/String;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getReleaseUrl()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->releaseUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getVersion()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->version:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->version:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->bodyMarkdown:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->releaseUrl:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->apk:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->apk:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->version:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->bodyMarkdown:Ljava/lang/String;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->releaseUrl:Ljava/lang/String;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->apk:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "UpdateAvailable(version="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", name="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bodyMarkdown="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", releaseUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", apk="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getAvailableApks()Ljava/util/List;
    .locals 1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->availableApks:Ljava/util/List;
    return-object v0
.end method

.method public final setAvailableApks(Ljava/util/List;)V
    .locals 0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;->availableApks:Ljava/util/List;
    return-void
.end method
