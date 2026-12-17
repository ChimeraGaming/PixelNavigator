.class public final Lcom/chimeragaming/pixelnavigator/ui/UpdateBuildIdentity;
.super Ljava/lang/Object;
.source "UpdateBuildIdentity.java"


# static fields
.field private static volatile installedCode:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 10
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/chimeragaming/pixelnavigator/ui/UpdateBuildIdentity;->installedCode:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compare(Lorg/json/JSONObject;I)I
    .locals 2

    .line 18
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const-string v0, "body"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    sget-wide v0, Lcom/chimeragaming/pixelnavigator/ui/UpdateBuildIdentity;->installedCode:J

    invoke-static {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy;->compare(Ljava/lang/String;JI)I

    move-result p0

    return p0
.end method

.method public static configure(Landroid/content/Context;)V
    .locals 2

    .line 13
    nop

    .line 14
    if-eqz p0, :cond_1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    int-to-long v0, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 15
    :cond_1
    const-wide/16 v0, -0x1

    :goto_0
    sput-wide v0, Lcom/chimeragaming/pixelnavigator/ui/UpdateBuildIdentity;->installedCode:J

    .line 16
    return-void
.end method

.method public static installedCode()J
    .locals 2

    .line 17
    sget-wide v0, Lcom/chimeragaming/pixelnavigator/ui/UpdateBuildIdentity;->installedCode:J

    return-wide v0
.end method

.method public static usesBuildCode(Lorg/json/JSONObject;)Z
    .locals 4

    .line 19
    sget-wide v0, Lcom/chimeragaming/pixelnavigator/ui/UpdateBuildIdentity;->installedCode:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    if-eqz p0, :cond_0

    const-string v0, "body"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy;->parse(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static versionName(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 20
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const-string v0, "body"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy;->versionName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
