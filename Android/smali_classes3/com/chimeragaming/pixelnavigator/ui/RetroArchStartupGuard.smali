.class public final Lcom/chimeragaming/pixelnavigator/ui/RetroArchStartupGuard;
.super Ljava/lang/Object;
.source "RetroArchStartupGuard.java"


# static fields
.field public static final ATTACH:I = 0x1

.field public static final DIFFERENT_GAME:I = 0x2

.field public static final LAUNCH:I = 0x0

.field private static final PORT:I = 0xd83b

.field private static final TIMEOUT_MS:I = 0xb4


# direct methods
.method public static synthetic $r8$lambda$Gi5sqlxouT3_tFPpWHhHPwY7foo()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchStartupGuard;->status()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static actionForStatus(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    .line 49
    const/4 v0, 0x1

    if-eqz p1, :cond_8

    const-string v1, "GET_STATUS "

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_3

    .line 50
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 51
    const-string v1, "MENU"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "STOPPED"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    .line 52
    :cond_1
    const-string v1, "PLAYING "

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "PAUSED "

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    .line 53
    :cond_2
    const/16 v1, 0x20

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 54
    const/16 v1, 0x2c

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 55
    if-gez v1, :cond_3

    return v0

    .line 56
    :cond_3
    add-int/2addr v1, v0

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 57
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchStartupGuard;->romTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 58
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_1

    .line 59
    :cond_4
    invoke-virtual {p1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v0, 0x2

    :goto_0
    return v0

    .line 58
    :cond_6
    :goto_1
    return v0

    .line 51
    :cond_7
    :goto_2
    const/4 p0, 0x0

    return p0

    .line 49
    :cond_8
    :goto_3
    return v0
.end method

.method public static automaticLaunchAction(Landroid/app/Activity;Ljava/lang/String;)I
    .locals 5

    .line 31
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchStartupGuard$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchStartupGuard$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v0, v1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 32
    new-instance v1, Ljava/lang/Thread;

    const-string v2, "RetroArch startup status"

    invoke-direct {v1, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 33
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 34
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 37
    :try_start_0
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x104

    invoke-virtual {v0, v3, v4, v1}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 41
    goto :goto_0

    .line 38
    :catch_0
    move-exception v1

    .line 39
    invoke-virtual {v0, v2}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    .line 40
    const/4 v1, 0x0

    .line 42
    :goto_0
    if-eqz v1, :cond_0

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchStartupGuard;->actionForStatus(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    .line 44
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchStartupGuard;->hasRunningRetroArchTask(Landroid/app/Activity;)Z

    move-result p0

    return p0
.end method

.method private static hasRunningRetroArchTask(Landroid/app/Activity;)Z
    .locals 5

    .line 70
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 71
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 73
    :cond_0
    const/16 v1, 0x1e

    const/4 v2, 0x1

    :try_start_0
    invoke-virtual {p0, v1}, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;

    move-result-object v1

    .line 74
    if-eqz v1, :cond_6

    .line 75
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager$RunningTaskInfo;

    .line 76
    iget-boolean v4, v3, Landroid/app/ActivityManager$RunningTaskInfo;->isRunning:Z

    if-eqz v4, :cond_1

    iget v4, v3, Landroid/app/ActivityManager$RunningTaskInfo;->numRunning:I

    if-ge v4, v2, :cond_2

    goto :goto_0

    .line 77
    :cond_2
    iget-object v4, v3, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    .line 78
    iget-object v3, v3, Landroid/app/ActivityManager$RunningTaskInfo;->baseActivity:Landroid/content/ComponentName;

    .line 79
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchStartupGuard;->isRetroArch(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    :cond_3
    if-eqz v3, :cond_5

    .line 80
    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchStartupGuard;->isRetroArch(Ljava/lang/String;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_5

    :cond_4
    return v2

    .line 81
    :cond_5
    goto :goto_0

    .line 83
    :catch_0
    move-exception v1

    :cond_6
    nop

    .line 85
    :try_start_1
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object p0

    .line 86
    if-eqz p0, :cond_8

    .line 87
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 88
    iget-object v1, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchStartupGuard;->isRetroArch(Ljava/lang/String;)Z

    move-result v1
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    if-eqz v1, :cond_7

    return v2

    .line 89
    :cond_7
    goto :goto_1

    .line 91
    :catch_1
    move-exception p0

    :cond_8
    nop

    .line 92
    return v0
.end method

.method private static isRetroArch(Ljava/lang/String;)Z
    .locals 1

    .line 96
    const-string v0, "com.retroarch"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 97
    const-string v0, "com.retroarch.aarch64"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 98
    const-string v0, "com.retroarch.ra32"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 96
    :goto_1
    return p0
.end method

.method private static romTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 63
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 64
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    .line 65
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 66
    if-lez v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0

    .line 63
    :cond_2
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method private static status()Ljava/lang/String;
    .locals 6

    .line 102
    :try_start_0
    new-instance v0, Ljava/net/DatagramSocket;

    invoke-direct {v0}, Ljava/net/DatagramSocket;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 103
    const/16 v1, 0xb4

    :try_start_1
    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    .line 104
    const-string v1, "GET_STATUS"

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 105
    new-instance v2, Ljava/net/DatagramPacket;

    array-length v3, v1

    const-string v4, "127.0.0.1"

    .line 106
    invoke-static {v4}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v4

    const v5, 0xd83b

    invoke-direct {v2, v1, v3, v4, v5}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    .line 105
    invoke-virtual {v0, v2}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    .line 107
    const/16 v1, 0x200

    new-array v2, v1, [B

    .line 108
    new-instance v3, Ljava/net/DatagramPacket;

    invoke-direct {v3, v2, v1}, Ljava/net/DatagramPacket;-><init>([BI)V

    .line 109
    invoke-virtual {v0, v3}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    .line 110
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v2

    invoke-virtual {v3}, Ljava/net/DatagramPacket;->getOffset()I

    move-result v4

    invoke-virtual {v3}, Ljava/net/DatagramPacket;->getLength()I

    move-result v3

    sget-object v5, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v4, v3, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 111
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 112
    :try_start_2
    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 110
    return-object v1

    .line 102
    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 112
    :catch_0
    move-exception v0

    .line 113
    const/4 v0, 0x0

    return-object v0
.end method
