.class public final Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck;
.super Ljava/lang/Object;
.source "PrereleaseUpdateCheck.java"


# static fields
.field private static final API:Ljava/lang/String; = "https://api.github.com/repos/ChimeraGaming/PixelNavigator/releases?per_page=100"

.field private static final RELEASES:Ljava/lang/String; = "https://github.com/ChimeraGaming/PixelNavigator/releases"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static callback(Ljava/lang/Class;Ljava/lang/Runnable;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Runnable;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 101
    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Class;

    move-result-object p0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Runnable;)V

    invoke-static {v0, p0, v1}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static fetch()Lorg/json/JSONArray;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    new-instance v0, Ljava/net/URL;

    const-string v1, "https://api.github.com/repos/ChimeraGaming/PixelNavigator/releases?per_page=100"

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 60
    const/16 v1, 0x2710

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 61
    const-string v1, "Accept"

    const-string v2, "application/vnd.github+json"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    const-string v1, "X-GitHub-Api-Version"

    const-string v2, "2022-11-28"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    const-string v1, "User-Agent"

    const-string v2, "PixelNavigator-Android"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    :try_start_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_3

    .line 66
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 67
    const/16 v3, 0x2000

    :try_start_2
    new-array v3, v3, [B

    .line 68
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 69
    :cond_0
    new-instance v3, Lorg/json/JSONArray;

    const-string v4, "UTF-8"

    invoke-virtual {v2, v4}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 70
    :try_start_3
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v1, :cond_1

    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 71
    :cond_1
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 69
    return-object v3

    .line 66
    :catchall_0
    move-exception v3

    :try_start_5
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_6
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v2

    if-eqz v1, :cond_2

    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v1

    :try_start_8
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw v2

    .line 65
    :cond_3
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "GitHub releases unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 71
    :catchall_4
    move-exception v1

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v1
.end method

.method static synthetic lambda$callback$5(Ljava/lang/Runnable;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 102
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "invoke"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    const-string p0, "kotlin.Unit"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string p1, "INSTANCE"

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 105
    :cond_0
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "hashCode"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 106
    :cond_1
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    const-string p2, "equals"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x0

    aget-object p2, p3, p0

    if-ne p1, p2, :cond_2

    const/4 p0, 0x1

    :cond_2
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 107
    :cond_3
    const-string p0, "UpdateAction"

    return-object p0
.end method

.method static synthetic lambda$showRelease$3(Landroid/app/Activity;Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 2

    .line 88
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "prepareUpdate"

    filled-new-array {p1}, [Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 89
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 90
    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "Could not start update"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    :goto_0
    return-void
.end method

.method static synthetic lambda$showRelease$4(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    .line 93
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic lambda$start$0(Landroid/app/Activity;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 51
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck;->showRelease(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;)V

    return-void
.end method

.method static synthetic lambda$start$1(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;Ljava/util/List;)V
    .locals 1

    .line 41
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 42
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 43
    if-eqz p2, :cond_1

    const-string p1, "Could not check updates"

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 44
    :cond_1
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 45
    const-string p1, "Up to date"

    const-string p2, "No new updates or prereleases available."

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 46
    :cond_2
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck;->showRelease(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;)V

    goto :goto_0

    .line 48
    :cond_3
    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->label()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->label()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/String;

    move-result-object p1

    .line 49
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 50
    const-string v0, "Choose an update"

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Ljava/util/List;)V

    .line 51
    invoke-virtual {p2, p1, v0}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 52
    const-string p1, "Cancel"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 53
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 55
    :goto_0
    return-void

    .line 41
    :cond_4
    :goto_1
    return-void
.end method

.method static synthetic lambda$start$2(Ljava/lang/String;JLandroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 3

    .line 34
    nop

    .line 35
    nop

    .line 36
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck;->fetch()Lorg/json/JSONArray;

    move-result-object v1

    invoke-static {v1, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;->newer(Lorg/json/JSONArray;Ljava/lang/String;J)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 37
    move-object v2, v0

    move-object v0, p0

    move-object p0, v2

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 38
    :goto_0
    nop

    .line 39
    nop

    .line 40
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda1;

    invoke-direct {p1, p3, p4, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {p3, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 56
    return-void
.end method

.method private static message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 111
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 112
    const-string p1, "OK"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 113
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 114
    return-void
.end method

.method private static showRelease(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;)V
    .locals 10

    .line 75
    const-string v0, ""

    const-string v1, "https://github.com/ChimeraGaming/PixelNavigator/releases"

    :try_start_0
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->release:Lorg/json/JSONObject;

    .line 76
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->versionName()Ljava/lang/String;

    move-result-object p1

    const-string v3, "name"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 77
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PixelNavigator "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 78
    :cond_0
    const-string v4, "html_url"

    invoke-virtual {v2, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 79
    invoke-virtual {v4, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v4

    .line 80
    :goto_0
    const-string v4, "com.chimeragaming.pixelnavigator.updates.GitHubUpdateChecker$Result$UpdateAvailable"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 81
    const-string v5, "com.chimeragaming.pixelnavigator.updates.GitHubUpdateChecker$ApkAsset"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 82
    const-class v6, Ljava/lang/String;

    const-class v7, Ljava/lang/String;

    const-class v8, Ljava/lang/String;

    const-class v9, Ljava/lang/String;

    filled-new-array {v6, v7, v8, v9, v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    const-string v6, "body"

    .line 83
    invoke-virtual {v2, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy;->bodyText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x0

    filled-new-array {p1, v3, v0, v1, v6}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 84
    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkBridge;->record(Ljava/lang/Object;Lorg/json/JSONObject;)V

    .line 85
    const-string v0, "kotlin.jvm.functions.Function0"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 86
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v4, p1}, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck;->callback(Ljava/lang/Class;Ljava/lang/Runnable;)Ljava/lang/Object;

    move-result-object v2

    .line 92
    nop

    .line 93
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck;->callback(Ljava/lang/Class;Ljava/lang/Runnable;)Ljava/lang/Object;

    move-result-object v1

    .line 94
    const-string v3, "com.chimeragaming.pixelnavigator.updates.ReleaseChangelogDialog"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 95
    const-class v5, Landroid/content/Context;

    filled-new-array {v5, v4, v0, v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    filled-new-array {p0, p1, v2, v1}, [Ljava/lang/Object;

    move-result-object p1

    .line 96
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Dialog;

    .line 97
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 98
    goto :goto_1

    :catch_0
    move-exception p1

    const-string v0, "Could not open update"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    :goto_1
    return-void
.end method

.method public static start(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 8

    .line 26
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/UpdateBuildIdentity;->configure(Landroid/content/Context;)V

    .line 27
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/UpdateBuildIdentity;->installedCode()J

    move-result-wide v2

    .line 28
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 29
    const-string v1, "Checking updates"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 30
    const-string v1, "Checking latest releases and prereleases..."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 31
    const-string v1, "Cancel"

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v5

    .line 32
    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 33
    new-instance v6, Ljava/lang/Thread;

    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda0;

    move-object v0, v7

    move-object v1, p1

    move-object v4, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/PrereleaseUpdateCheck$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;JLandroid/app/Activity;Landroid/app/AlertDialog;)V

    const-string p0, "PrereleaseUpdateCheck"

    invoke-direct {v6, v7, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 56
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 57
    return-void
.end method
