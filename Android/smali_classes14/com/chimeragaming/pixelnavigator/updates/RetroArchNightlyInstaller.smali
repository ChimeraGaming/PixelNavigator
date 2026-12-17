.class public final Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller;
.super Ljava/lang/Object;
.source "RetroArchNightlyInstaller.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRetroArchNightlyInstaller.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RetroArchNightlyInstaller.kt\ncom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,88:1\n1#2:89\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u0016B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003JP\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0018\u0010\u000b\u001a\u0014\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e0\u000c2\u0012\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u000e0\u00102\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000e0\u0010J\u0016\u0010\u0013\u001a\u00020\u00142\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0015\u001a\u00020\u0011R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller;",
        "",
        "<init>",
        "()V",
        "DOWNLOAD_URL",
        "",
        "DOWNLOAD_PAGE",
        "download",
        "Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;",
        "context",
        "Landroid/content/Context;",
        "progress",
        "Lkotlin/Function2;",
        "",
        "",
        "complete",
        "Lkotlin/Function1;",
        "Ljava/io/File;",
        "failed",
        "installIntent",
        "Landroid/content/Intent;",
        "apk",
        "DownloadTask",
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


# static fields
.field public static final DOWNLOAD_PAGE:Ljava/lang/String; = "https://buildbot.libretro.com/nightly/android/"

.field public static final DOWNLOAD_URL:Ljava/lang/String; = "https://buildbot.libretro.com/nightly/android/RetroArch.apk"

.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller;


# direct methods
.method public static synthetic $r8$lambda$cOgi_K0kx7lSM7G1pLtwJF4yvh8(Landroid/content/Context;Landroid/os/Handler;Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller;->download$lambda$8(Landroid/content/Context;Landroid/os/Handler;Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static synthetic $r8$lambda$htQ6M2w8Xba0Rr4UOjMVjtDa3yQ(Lkotlin/jvm/functions/Function1;Ljava/io/File;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller;->download$lambda$8$lambda$6(Lkotlin/jvm/functions/Function1;Ljava/io/File;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jJrNqqP0X-_kojiePduafYAUJsk(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/internal/Ref$LongRef;J)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller;->download$lambda$8$lambda$4$lambda$3$lambda$2(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/internal/Ref$LongRef;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$m9vT4uZ9RrFkrwoJY4P7NGNzRMw(Lkotlin/jvm/functions/Function1;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller;->download$lambda$8$lambda$7(Lkotlin/jvm/functions/Function1;Ljava/lang/Throwable;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller;->INSTANCE:Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final download$lambda$8(Landroid/content/Context;Landroid/os/Handler;Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 21
    .param p0, "$context"    # Landroid/content/Context;
    .param p1, "$main"    # Landroid/os/Handler;
    .param p2, "$task"    # Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .param p3, "$progress"    # Lkotlin/jvm/functions/Function2;
    .param p4, "$complete"    # Lkotlin/jvm/functions/Function1;
    .param p5, "$failed"    # Lkotlin/jvm/functions/Function1;

    .line 32
    move-object/from16 v1, p1

    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "updates"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v2, v0

    .line 89
    .local v2, "$this$download_u24lambda_u248_u24lambda_u240":Ljava/io/File;
    const/4 v3, 0x0

    .line 32
    .local v3, "$i$a$-apply-RetroArchNightlyInstaller$download$1$folder$1":I
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 33
    .end local v3    # "$i$a$-apply-RetroArchNightlyInstaller$download$1$folder$1":I
    .local v2, "folder":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    const-string v3, "RetroArch-nightly.apk.part"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v3, v0

    .line 34
    .local v3, "partial":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    const-string v4, "RetroArch-nightly.apk"

    invoke-direct {v0, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v4, v0

    .line 35
    .local v4, "destination":Ljava/io/File;
    const/4 v5, 0x0

    .line 36
    .local v5, "connection":Ljava/net/HttpURLConnection;
    nop

    .line 37
    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 38
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 39
    new-instance v0, Ljava/net/URL;

    const-string v6, "https://buildbot.libretro.com/nightly/android/RetroArch.apk"

    invoke-direct {v0, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    const-string v6, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/net/HttpURLConnection;

    move-object v6, v0

    .local v6, "$this$download_u24lambda_u248_u24lambda_u241":Ljava/net/HttpURLConnection;
    const/4 v7, 0x0

    .line 40
    .local v7, "$i$a$-apply-RetroArchNightlyInstaller$download$1$1":I
    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 41
    const/16 v9, 0x3a98

    invoke-virtual {v6, v9}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 42
    const v9, 0xea60

    invoke-virtual {v6, v9}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 43
    const-string v9, "Accept"

    const-string v10, "application/vnd.android.package-archive"

    invoke-virtual {v6, v9, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    const-string v9, "User-Agent"

    const-string v10, "PixelNavigator-Android"

    invoke-virtual {v6, v9, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    nop

    .line 39
    .end local v6    # "$this$download_u24lambda_u248_u24lambda_u241":Ljava/net/HttpURLConnection;
    .end local v7    # "$i$a$-apply-RetroArchNightlyInstaller$download$1$1":I
    move-object v5, v0

    .line 46
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v6, 0xc8

    if-gt v6, v0, :cond_0

    const/16 v6, 0x12c

    if-ge v0, v6, :cond_0

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    :goto_0
    if-eqz v8, :cond_6

    .line 47
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v8

    .line 48
    .local v8, "total":J
    new-instance v0, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    move-object v6, v0

    .line 49
    .local v6, "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_c

    :try_start_1
    move-object v0, v10

    check-cast v0, Ljava/io/InputStream;

    move-object v11, v0

    .local v11, "input":Ljava/io/InputStream;
    const/4 v12, 0x0

    .line 50
    .local v12, "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v13, v0

    check-cast v13, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_9

    :try_start_2
    move-object v0, v13

    check-cast v0, Ljava/io/FileOutputStream;

    .local v0, "output":Ljava/io/FileOutputStream;
    const/4 v14, 0x0

    .line 51
    .local v14, "$i$a$-use-RetroArchNightlyInstaller$download$1$2$1":I
    const/high16 v15, 0x10000

    new-array v15, v15, [B

    .line 52
    .local v15, "buffer":[B
    :goto_1
    nop

    .line 53
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;->getCancelled$app_debug()Z

    move-result v16

    if-nez v16, :cond_5

    .line 54
    invoke-virtual {v11, v15}, Ljava/io/InputStream;->read([B)I

    move-result v16
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    move/from16 v17, v16

    .line 55
    .local v17, "count":I
    move/from16 v7, v17

    .end local v17    # "count":I
    .local v7, "count":I
    if-ltz v7, :cond_1

    .line 56
    move-object/from16 v17, v2

    const/4 v2, 0x0

    .end local v2    # "folder":Ljava/io/File;
    .local v17, "folder":Ljava/io/File;
    :try_start_3
    invoke-virtual {v0, v15, v2, v7}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 57
    move-object v2, v11

    move/from16 v18, v12

    .end local v11    # "input":Ljava/io/InputStream;
    .end local v12    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .local v2, "input":Ljava/io/InputStream;
    .local v18, "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    :try_start_4
    iget-wide v11, v6, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    move/from16 v19, v14

    move-object/from16 v20, v15

    .end local v14    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2$1":I
    .end local v15    # "buffer":[B
    .local v19, "$i$a$-use-RetroArchNightlyInstaller$download$1$2$1":I
    .local v20, "buffer":[B
    int-to-long v14, v7

    add-long/2addr v11, v14

    iput-wide v11, v6, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 58
    new-instance v11, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$$ExternalSyntheticLambda1;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object/from16 v12, p3

    :try_start_5
    invoke-direct {v11, v12, v6, v8, v9}, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$$ExternalSyntheticLambda1;-><init>(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/internal/Ref$LongRef;J)V

    invoke-virtual {v1, v11}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-object v11, v2

    move-object/from16 v2, v17

    move/from16 v12, v18

    move/from16 v14, v19

    move-object/from16 v15, v20

    goto :goto_1

    .line 50
    .end local v0    # "output":Ljava/io/FileOutputStream;
    .end local v7    # "count":I
    .end local v19    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2$1":I
    .end local v20    # "buffer":[B
    :catchall_0
    move-exception v0

    move-object/from16 v12, p3

    goto/16 :goto_2

    .end local v2    # "input":Ljava/io/InputStream;
    .end local v18    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .restart local v11    # "input":Ljava/io/InputStream;
    .restart local v12    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    :catchall_1
    move-exception v0

    move-object v2, v11

    move/from16 v18, v12

    move-object/from16 v12, p3

    move-object/from16 v7, p4

    move-object v11, v0

    .end local v11    # "input":Ljava/io/InputStream;
    .end local v12    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .restart local v2    # "input":Ljava/io/InputStream;
    .restart local v18    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    goto/16 :goto_4

    .line 55
    .end local v17    # "folder":Ljava/io/File;
    .end local v18    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .restart local v0    # "output":Ljava/io/FileOutputStream;
    .local v2, "folder":Ljava/io/File;
    .restart local v7    # "count":I
    .restart local v11    # "input":Ljava/io/InputStream;
    .restart local v12    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .restart local v14    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2$1":I
    .restart local v15    # "buffer":[B
    :cond_1
    move-object/from16 v17, v2

    move-object v2, v11

    move/from16 v18, v12

    move/from16 v19, v14

    move-object/from16 v20, v15

    move-object/from16 v12, p3

    .line 60
    .end local v7    # "count":I
    .end local v11    # "input":Ljava/io/InputStream;
    .end local v12    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .end local v14    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2$1":I
    .end local v15    # "buffer":[B
    .local v2, "input":Ljava/io/InputStream;
    .restart local v17    # "folder":Ljava/io/File;
    .restart local v18    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .restart local v19    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2$1":I
    .restart local v20    # "buffer":[B
    nop

    .end local v0    # "output":Ljava/io/FileOutputStream;
    .end local v19    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2$1":I
    .end local v20    # "buffer":[B
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 50
    const/4 v0, 0x0

    :try_start_6
    invoke-static {v13, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 61
    nop

    .end local v2    # "input":Ljava/io/InputStream;
    .end local v18    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 49
    :try_start_7
    invoke-static {v10, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 62
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x0

    invoke-virtual {v0, v2, v7}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 64
    .local v0, "info":Landroid/content/pm/PackageInfo;
    iget-object v2, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const-string v7, "com.retroarch"

    invoke-static {v2, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 65
    invoke-virtual {v3, v4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 66
    new-instance v2, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$$ExternalSyntheticLambda2;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    move-object/from16 v7, p4

    :try_start_8
    invoke-direct {v2, v7, v4}, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$$ExternalSyntheticLambda2;-><init>(Lkotlin/jvm/functions/Function1;Ljava/io/File;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_b

    .line 72
    .end local v0    # "info":Landroid/content/pm/PackageInfo;
    .end local v6    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v8    # "total":J
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 73
    move-object/from16 v6, p5

    goto/16 :goto_9

    .line 65
    .restart local v0    # "info":Landroid/content/pm/PackageInfo;
    .restart local v6    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v8    # "total":J
    :cond_2
    move-object/from16 v7, p4

    :try_start_9
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v10, "Could not finalize the RetroArch download"

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v2, v10}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v3    # "partial":Ljava/io/File;
    .end local v4    # "destination":Ljava/io/File;
    .end local v5    # "connection":Ljava/net/HttpURLConnection;
    .end local v17    # "folder":Ljava/io/File;
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .end local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    throw v2

    .line 89
    .restart local v3    # "partial":Ljava/io/File;
    .restart local v4    # "destination":Ljava/io/File;
    .restart local v5    # "connection":Ljava/net/HttpURLConnection;
    .restart local v17    # "folder":Ljava/io/File;
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .restart local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    :cond_3
    move-object/from16 v7, p4

    const/4 v2, 0x0

    .line 64
    .local v2, "$i$a$-require-RetroArchNightlyInstaller$download$1$3":I
    const-string v10, "The downloaded APK is not official RetroArch"

    .end local v2    # "$i$a$-require-RetroArchNightlyInstaller$download$1$3":I
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v2, v10}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v3    # "partial":Ljava/io/File;
    .end local v4    # "destination":Ljava/io/File;
    .end local v5    # "connection":Ljava/net/HttpURLConnection;
    .end local v17    # "folder":Ljava/io/File;
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .end local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    throw v2

    .line 62
    .end local v0    # "info":Landroid/content/pm/PackageInfo;
    .restart local v3    # "partial":Ljava/io/File;
    .restart local v4    # "destination":Ljava/io/File;
    .restart local v5    # "connection":Ljava/net/HttpURLConnection;
    .restart local v17    # "folder":Ljava/io/File;
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .restart local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    :cond_4
    move-object/from16 v7, p4

    new-instance v0, Ljava/lang/IllegalStateException;

    .line 63
    const-string v2, "The download is not a valid Android APK"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v3    # "partial":Ljava/io/File;
    .end local v4    # "destination":Ljava/io/File;
    .end local v5    # "connection":Ljava/net/HttpURLConnection;
    .end local v17    # "folder":Ljava/io/File;
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .end local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_b

    .line 67
    .end local v6    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v8    # "total":J
    .restart local v3    # "partial":Ljava/io/File;
    .restart local v4    # "destination":Ljava/io/File;
    .restart local v5    # "connection":Ljava/net/HttpURLConnection;
    .restart local v17    # "folder":Ljava/io/File;
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .restart local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    :catchall_2
    move-exception v0

    move-object/from16 v7, p4

    goto/16 :goto_7

    .line 49
    .restart local v6    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v8    # "total":J
    :catchall_3
    move-exception v0

    move-object/from16 v7, p4

    goto :goto_5

    .line 50
    .local v2, "input":Ljava/io/InputStream;
    .restart local v18    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    :catchall_4
    move-exception v0

    :goto_2
    move-object/from16 v7, p4

    goto :goto_3

    .line 53
    .end local v17    # "folder":Ljava/io/File;
    .end local v18    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .local v0, "output":Ljava/io/FileOutputStream;
    .local v2, "folder":Ljava/io/File;
    .restart local v11    # "input":Ljava/io/InputStream;
    .restart local v12    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .restart local v14    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2$1":I
    .restart local v15    # "buffer":[B
    :cond_5
    move-object/from16 v7, p4

    move-object/from16 v17, v2

    move-object v2, v11

    move/from16 v18, v12

    move/from16 v19, v14

    move-object/from16 v20, v15

    move-object/from16 v12, p3

    .end local v11    # "input":Ljava/io/InputStream;
    .end local v12    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .end local v14    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2$1":I
    .end local v15    # "buffer":[B
    .local v2, "input":Ljava/io/InputStream;
    .restart local v17    # "folder":Ljava/io/File;
    .restart local v18    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .restart local v19    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2$1":I
    .restart local v20    # "buffer":[B
    :try_start_a
    new-instance v11, Ljava/util/concurrent/CancellationException;

    invoke-direct {v11}, Ljava/util/concurrent/CancellationException;-><init>()V

    .end local v2    # "input":Ljava/io/InputStream;
    .end local v3    # "partial":Ljava/io/File;
    .end local v4    # "destination":Ljava/io/File;
    .end local v5    # "connection":Ljava/net/HttpURLConnection;
    .end local v6    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v8    # "total":J
    .end local v17    # "folder":Ljava/io/File;
    .end local v18    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .end local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    throw v11
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 50
    .end local v0    # "output":Ljava/io/FileOutputStream;
    .end local v19    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2$1":I
    .end local v20    # "buffer":[B
    .restart local v2    # "input":Ljava/io/InputStream;
    .restart local v3    # "partial":Ljava/io/File;
    .restart local v4    # "destination":Ljava/io/File;
    .restart local v5    # "connection":Ljava/net/HttpURLConnection;
    .restart local v6    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v8    # "total":J
    .restart local v17    # "folder":Ljava/io/File;
    .restart local v18    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .restart local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    :catchall_5
    move-exception v0

    :goto_3
    move-object v11, v0

    goto :goto_4

    .end local v17    # "folder":Ljava/io/File;
    .end local v18    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .local v2, "folder":Ljava/io/File;
    .restart local v11    # "input":Ljava/io/InputStream;
    .restart local v12    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    :catchall_6
    move-exception v0

    move-object/from16 v7, p4

    move-object/from16 v17, v2

    move-object v2, v11

    move/from16 v18, v12

    move-object/from16 v12, p3

    move-object v11, v0

    .end local v2    # "folder":Ljava/io/File;
    .end local v3    # "partial":Ljava/io/File;
    .end local v4    # "destination":Ljava/io/File;
    .end local v5    # "connection":Ljava/net/HttpURLConnection;
    .end local v6    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v8    # "total":J
    .end local v11    # "input":Ljava/io/InputStream;
    .end local v12    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .end local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    :goto_4
    :try_start_b
    throw v11
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    .local v2, "input":Ljava/io/InputStream;
    .restart local v3    # "partial":Ljava/io/File;
    .restart local v4    # "destination":Ljava/io/File;
    .restart local v5    # "connection":Ljava/net/HttpURLConnection;
    .restart local v6    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v8    # "total":J
    .restart local v17    # "folder":Ljava/io/File;
    .restart local v18    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .restart local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    :catchall_7
    move-exception v0

    move-object v14, v0

    :try_start_c
    invoke-static {v13, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v3    # "partial":Ljava/io/File;
    .end local v4    # "destination":Ljava/io/File;
    .end local v5    # "connection":Ljava/net/HttpURLConnection;
    .end local v6    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v8    # "total":J
    .end local v17    # "folder":Ljava/io/File;
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .end local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    throw v14
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    .line 49
    .end local v2    # "input":Ljava/io/InputStream;
    .end local v18    # "$i$a$-use-RetroArchNightlyInstaller$download$1$2":I
    .restart local v3    # "partial":Ljava/io/File;
    .restart local v4    # "destination":Ljava/io/File;
    .restart local v5    # "connection":Ljava/net/HttpURLConnection;
    .restart local v6    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v8    # "total":J
    .restart local v17    # "folder":Ljava/io/File;
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .restart local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    :catchall_8
    move-exception v0

    :goto_5
    move-object v2, v0

    goto :goto_6

    .end local v17    # "folder":Ljava/io/File;
    .local v2, "folder":Ljava/io/File;
    :catchall_9
    move-exception v0

    move-object/from16 v12, p3

    move-object/from16 v7, p4

    move-object/from16 v17, v2

    move-object v2, v0

    .end local v2    # "folder":Ljava/io/File;
    .end local v3    # "partial":Ljava/io/File;
    .end local v4    # "destination":Ljava/io/File;
    .end local v5    # "connection":Ljava/net/HttpURLConnection;
    .end local v6    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v8    # "total":J
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .end local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    :goto_6
    :try_start_d
    throw v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    .restart local v3    # "partial":Ljava/io/File;
    .restart local v4    # "destination":Ljava/io/File;
    .restart local v5    # "connection":Ljava/net/HttpURLConnection;
    .restart local v6    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v8    # "total":J
    .restart local v17    # "folder":Ljava/io/File;
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .restart local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    :catchall_a
    move-exception v0

    move-object v11, v0

    :try_start_e
    invoke-static {v10, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v3    # "partial":Ljava/io/File;
    .end local v4    # "destination":Ljava/io/File;
    .end local v5    # "connection":Ljava/net/HttpURLConnection;
    .end local v17    # "folder":Ljava/io/File;
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .end local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    throw v11

    .line 46
    .end local v6    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v8    # "total":J
    .restart local v2    # "folder":Ljava/io/File;
    .restart local v3    # "partial":Ljava/io/File;
    .restart local v4    # "destination":Ljava/io/File;
    .restart local v5    # "connection":Ljava/net/HttpURLConnection;
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .restart local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    :cond_6
    move-object/from16 v12, p3

    move-object/from16 v7, p4

    move-object/from16 v17, v2

    .end local v2    # "folder":Ljava/io/File;
    .restart local v17    # "folder":Ljava/io/File;
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Download returned HTTP "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v3    # "partial":Ljava/io/File;
    .end local v4    # "destination":Ljava/io/File;
    .end local v5    # "connection":Ljava/net/HttpURLConnection;
    .end local v17    # "folder":Ljava/io/File;
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .end local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_b

    .line 67
    .restart local v3    # "partial":Ljava/io/File;
    .restart local v4    # "destination":Ljava/io/File;
    .restart local v5    # "connection":Ljava/net/HttpURLConnection;
    .restart local v17    # "folder":Ljava/io/File;
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .restart local p3    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p4    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$failed":Lkotlin/jvm/functions/Function1;
    :catchall_b
    move-exception v0

    goto :goto_7

    .end local v17    # "folder":Ljava/io/File;
    .restart local v2    # "folder":Ljava/io/File;
    :catchall_c
    move-exception v0

    move-object/from16 v12, p3

    move-object/from16 v7, p4

    move-object/from16 v17, v2

    .line 68
    .end local v2    # "folder":Ljava/io/File;
    .local v0, "error":Ljava/lang/Throwable;
    .restart local v17    # "folder":Ljava/io/File;
    :goto_7
    :try_start_f
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 69
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 70
    instance-of v2, v0, Ljava/util/concurrent/CancellationException;

    if-nez v2, :cond_7

    new-instance v2, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$$ExternalSyntheticLambda3;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_e

    move-object/from16 v6, p5

    :try_start_10
    invoke-direct {v2, v6, v0}, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$$ExternalSyntheticLambda3;-><init>(Lkotlin/jvm/functions/Function1;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_d

    goto :goto_8

    .line 72
    .end local v0    # "error":Ljava/lang/Throwable;
    :catchall_d
    move-exception v0

    goto :goto_a

    .line 70
    .restart local v0    # "error":Ljava/lang/Throwable;
    :cond_7
    move-object/from16 v6, p5

    .line 72
    .end local v0    # "error":Ljava/lang/Throwable;
    :goto_8
    if-eqz v5, :cond_8

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 73
    :cond_8
    nop

    .line 74
    :goto_9
    return-void

    .line 72
    :catchall_e
    move-exception v0

    move-object/from16 v6, p5

    :goto_a
    if-eqz v5, :cond_9

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_9
    throw v0
.end method

.method private static final download$lambda$8$lambda$4$lambda$3$lambda$2(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/internal/Ref$LongRef;J)V
    .locals 2
    .param p0, "$progress"    # Lkotlin/jvm/functions/Function2;
    .param p1, "$downloaded"    # Lkotlin/jvm/internal/Ref$LongRef;
    .param p2, "$total"    # J

    .line 58
    iget-wide v0, p1, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final download$lambda$8$lambda$6(Lkotlin/jvm/functions/Function1;Ljava/io/File;)V
    .locals 0
    .param p0, "$complete"    # Lkotlin/jvm/functions/Function1;
    .param p1, "$destination"    # Ljava/io/File;

    .line 66
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final download$lambda$8$lambda$7(Lkotlin/jvm/functions/Function1;Ljava/lang/Throwable;)V
    .locals 1
    .param p0, "$failed"    # Lkotlin/jvm/functions/Function1;
    .param p1, "$error"    # Ljava/lang/Throwable;

    .line 70
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "Download failed"

    :cond_0
    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final download(Landroid/content/Context;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "progress"    # Lkotlin/jvm/functions/Function2;
    .param p3, "complete"    # Lkotlin/jvm/functions/Function1;
    .param p4, "failed"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Long;",
            "-",
            "Ljava/lang/Long;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/io/File;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "progress"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "complete"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "failed"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    new-instance v0, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;-><init>()V

    .line 30
    .local v0, "task":Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v3, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 31
    .local v3, "main":Landroid/os/Handler;
    new-instance v8, Ljava/lang/Thread;

    .line 74
    new-instance v9, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$$ExternalSyntheticLambda0;

    move-object v1, v9

    move-object v2, p1

    move-object v4, v0

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    .line 31
    invoke-direct {v8, v9}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 74
    move-object v1, v8

    .line 89
    .local v1, "$this$download_u24lambda_u249":Ljava/lang/Thread;
    const/4 v2, 0x0

    .line 74
    .local v2, "$i$a$-apply-RetroArchNightlyInstaller$download$2":I
    const-string v4, "retroarch-nightly-download"

    invoke-virtual {v1, v4}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 75
    .end local v1    # "$this$download_u24lambda_u249":Ljava/lang/Thread;
    .end local v2    # "$i$a$-apply-RetroArchNightlyInstaller$download$2":I
    return-object v0
.end method

.method public final installIntent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "apk"    # Ljava/io/File;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "apk"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".updates"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, p2}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 80
    .local v0, "uri":Landroid/net/Uri;
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.INSTALL_PACKAGE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v2, v1

    .local v2, "$this$installIntent_u24lambda_u2410":Landroid/content/Intent;
    const/4 v3, 0x0

    .line 81
    .local v3, "$i$a$-apply-RetroArchNightlyInstaller$installIntent$1":I
    invoke-virtual {v2, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 82
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 83
    const-string v5, "android.intent.extra.NOT_UNKNOWN_SOURCE"

    invoke-virtual {v2, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 84
    const-string v5, "android.intent.extra.RETURN_RESULT"

    invoke-virtual {v2, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 85
    nop

    .line 80
    .end local v2    # "$this$installIntent_u24lambda_u2410":Landroid/content/Intent;
    .end local v3    # "$i$a$-apply-RetroArchNightlyInstaller$installIntent$1":I
    return-object v1
.end method
