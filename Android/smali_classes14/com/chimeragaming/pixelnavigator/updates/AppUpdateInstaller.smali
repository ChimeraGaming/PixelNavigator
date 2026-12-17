.class public final Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;
.super Ljava/lang/Object;
.source "AppUpdateInstaller.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAppUpdateInstaller.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AppUpdateInstaller.kt\ncom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,138:1\n3829#2:139\n4344#2,2:140\n1863#3,2:142\n1#4:144\n*S KotlinDebug\n*F\n+ 1 AppUpdateInstaller.kt\ncom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller\n*L\n29#1:139\n29#1:140,2\n30#1:142,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000T\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001!B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tJ\u0010\u0010\n\u001a\u00020\u00072\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cJ~\u0010\r\u001a\u00020\u000e2\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u001126\u0010\u0012\u001a2\u0012\u0013\u0012\u00110\u0014\u00a2\u0006\u000c\u0008\u0015\u0012\u0008\u0008\u0016\u0012\u0004\u0008\u0008(\u0017\u0012\u0013\u0012\u00110\u0014\u00a2\u0006\u000c\u0008\u0015\u0012\u0008\u0008\u0016\u0012\u0004\u0008\u0008(\u0018\u0012\u0004\u0012\u00020\u00070\u00132\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u00070\u001a2\u0012\u0010\u001b\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00070\u001aJ\u0016\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u001e\u001a\u00020\u000cJ\u0018\u0010\u001f\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u001e\u001a\u00020\u000cH\u0002J\u0010\u0010 \u001a\u00020\u000c2\u0006\u0010\u0008\u001a\u00020\tH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;",
        "",
        "<init>",
        "()V",
        "UPDATE_FOLDER",
        "",
        "cleanup",
        "",
        "context",
        "Landroid/content/Context;",
        "delete",
        "file",
        "Ljava/io/File;",
        "download",
        "Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;",
        "version",
        "asset",
        "Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;",
        "progress",
        "Lkotlin/Function2;",
        "",
        "Lkotlin/ParameterName;",
        "name",
        "downloaded",
        "total",
        "complete",
        "Lkotlin/Function1;",
        "failed",
        "installIntent",
        "Landroid/content/Intent;",
        "apk",
        "validatePackage",
        "updateDirectory",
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
.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;

.field private static final UPDATE_FOLDER:Ljava/lang/String; = "updates"


# direct methods
.method public static synthetic $r8$lambda$FPQwahDZPiNP6E54AKMwoNvVJBg(Lkotlin/jvm/functions/Function1;Ljava/io/File;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;->download$lambda$10$lambda$8(Lkotlin/jvm/functions/Function1;Ljava/io/File;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_G6BfMnIJJfzHdQQoF0CcVNN6n8(B)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;->download$lambda$10$lambda$7(B)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hYOvqGxsjaoS4nK8ma7w7Urk5Pc(Lkotlin/jvm/functions/Function1;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;->download$lambda$10$lambda$9(Lkotlin/jvm/functions/Function1;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jFuonFpBIqaHr2Vm3VL_HBgXhb8(Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;Landroid/os/Handler;Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;->download$lambda$10(Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;Landroid/os/Handler;Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mqJUIk_-swuGBIJqqeJi9Z4172o(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/internal/Ref$LongRef;J)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;->download$lambda$10$lambda$6$lambda$5$lambda$4(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/internal/Ref$LongRef;J)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;->INSTANCE:Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final download$lambda$10(Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;Landroid/os/Handler;Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 29
    .param p0, "$context"    # Landroid/content/Context;
    .param p1, "$version"    # Ljava/lang/String;
    .param p2, "$asset"    # Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .param p3, "$main"    # Landroid/os/Handler;
    .param p4, "$task"    # Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .param p5, "$progress"    # Lkotlin/jvm/functions/Function2;
    .param p6, "$complete"    # Lkotlin/jvm/functions/Function1;
    .param p7, "$failed"    # Lkotlin/jvm/functions/Function1;

    .line 48
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    sget-object v0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;->INSTANCE:Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;->updateDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    move-object v4, v0

    .line 144
    .local v4, "$this$download_u24lambda_u2410_u24lambda_u241":Ljava/io/File;
    const/4 v5, 0x0

    .line 48
    .local v5, "$i$a$-apply-AppUpdateInstaller$download$1$folder$1":I
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 49
    .end local v5    # "$i$a$-apply-AppUpdateInstaller$download$1$folder$1":I
    .local v4, "folder":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "PixelNavigator-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ".apk.part"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v5, v0

    .line 50
    .local v5, "partial":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".apk"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v6, v0

    .line 51
    .local v6, "destination":Ljava/io/File;
    const/4 v7, 0x0

    .line 52
    .local v7, "connection":Ljava/net/HttpURLConnection;
    nop

    .line 53
    :try_start_0
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 54
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 55
    new-instance v0, Ljava/net/URL;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;->getDownloadUrl()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    const-string v8, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/net/HttpURLConnection;

    move-object v8, v0

    .local v8, "$this$download_u24lambda_u2410_u24lambda_u242":Ljava/net/HttpURLConnection;
    const/4 v9, 0x0

    .line 56
    .local v9, "$i$a$-apply-AppUpdateInstaller$download$1$1":I
    const/4 v10, 0x1

    invoke-virtual {v8, v10}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 57
    const/16 v11, 0x3a98

    invoke-virtual {v8, v11}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 58
    const v11, 0xafc8

    invoke-virtual {v8, v11}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 59
    const-string v11, "Accept"

    const-string v12, "application/octet-stream"

    invoke-virtual {v8, v11, v12}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    const-string v11, "User-Agent"

    const-string v12, "PixelNavigator-Android"

    invoke-virtual {v8, v11, v12}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    nop

    .line 55
    .end local v8    # "$this$download_u24lambda_u2410_u24lambda_u242":Ljava/net/HttpURLConnection;
    .end local v9    # "$i$a$-apply-AppUpdateInstaller$download$1$1":I
    move-object v7, v0

    .line 62
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v8, 0xc8

    const/4 v9, 0x0

    if-gt v8, v0, :cond_0

    const/16 v8, 0x12c

    if-ge v0, v8, :cond_0

    move v0, v10

    goto :goto_0

    :cond_0
    move v0, v9

    :goto_0
    if-eqz v0, :cond_b

    .line 65
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    .line 144
    .local v11, "it":J
    const/4 v8, 0x0

    .line 65
    .local v8, "$i$a$-takeIf-AppUpdateInstaller$download$1$reportedLength$1":I
    const-wide/16 v13, 0x0

    cmp-long v15, v11, v13

    if-lez v15, :cond_1

    move v8, v10

    goto :goto_1

    :cond_1
    move v8, v9

    .end local v8    # "$i$a$-takeIf-AppUpdateInstaller$download$1$reportedLength$1":I
    .end local v11    # "it":J
    :goto_1
    if-eqz v8, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    goto :goto_3

    :cond_3
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;->getBytes()J

    move-result-wide v15

    :goto_3
    move-wide/from16 v17, v15

    .line 66
    .local v17, "reportedLength":J
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    move-object v8, v0

    .line 67
    .local v8, "digest":Ljava/security/MessageDigest;
    new-instance v0, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    move-object v12, v0

    .line 68
    .local v12, "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_e

    :try_start_1
    move-object v0, v15

    check-cast v0, Ljava/io/InputStream;

    move-object/from16 v16, v0

    .local v16, "input":Ljava/io/InputStream;
    const/16 v19, 0x0

    .line 69
    .local v19, "$i$a$-use-AppUpdateInstaller$download$1$2":I
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v10, v0

    check-cast v10, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_b

    :try_start_2
    move-object v0, v10

    check-cast v0, Ljava/io/FileOutputStream;

    .local v0, "output":Ljava/io/FileOutputStream;
    const/16 v20, 0x0

    .line 70
    .local v20, "$i$a$-use-AppUpdateInstaller$download$1$2$1":I
    const/high16 v13, 0x10000

    new-array v13, v13, [B

    .line 71
    .local v13, "buffer":[B
    :goto_4
    nop

    .line 72
    invoke-virtual/range {p4 .. p4}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;->getCancelled$app_debug()Z

    move-result v14
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_8

    if-nez v14, :cond_a

    .line 73
    move-object/from16 v14, v16

    .end local v16    # "input":Ljava/io/InputStream;
    .local v14, "input":Ljava/io/InputStream;
    :try_start_3
    invoke-virtual {v14, v13}, Ljava/io/InputStream;->read([B)I

    move-result v16
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    move/from16 v23, v16

    .line 74
    .local v23, "count":I
    move/from16 v11, v23

    .end local v23    # "count":I
    .local v11, "count":I
    if-ltz v11, :cond_4

    .line 75
    :try_start_4
    invoke-virtual {v0, v13, v9, v11}, Ljava/io/FileOutputStream;->write([BII)V

    .line 76
    invoke-virtual {v8, v13, v9, v11}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 77
    move-object/from16 v24, v10

    :try_start_5
    iget-wide v9, v12, Lkotlin/jvm/internal/Ref$LongRef;->element:J
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    move-object/from16 v25, v13

    move-object/from16 v26, v14

    .end local v13    # "buffer":[B
    .end local v14    # "input":Ljava/io/InputStream;
    .local v25, "buffer":[B
    .local v26, "input":Ljava/io/InputStream;
    int-to-long v13, v11

    add-long/2addr v9, v13

    :try_start_6
    iput-wide v9, v12, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 78
    new-instance v9, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda0;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    move-object/from16 v10, p5

    move-wide/from16 v13, v17

    .end local v17    # "reportedLength":J
    .local v13, "reportedLength":J
    :try_start_7
    invoke-direct {v9, v10, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/internal/Ref$LongRef;J)V

    invoke-virtual {v3, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    move-wide/from16 v17, v13

    move-object/from16 v10, v24

    move-object/from16 v13, v25

    move-object/from16 v16, v26

    const/4 v9, 0x0

    goto :goto_4

    .line 69
    .end local v0    # "output":Ljava/io/FileOutputStream;
    .end local v11    # "count":I
    .end local v20    # "$i$a$-use-AppUpdateInstaller$download$1$2$1":I
    .end local v25    # "buffer":[B
    :catchall_0
    move-exception v0

    move-object/from16 v10, p6

    move-object v11, v0

    move-object/from16 v9, v24

    goto/16 :goto_a

    .end local v13    # "reportedLength":J
    .restart local v17    # "reportedLength":J
    :catchall_1
    move-exception v0

    move-object/from16 v10, p5

    move-wide/from16 v13, v17

    move-object/from16 v10, p6

    move-object v11, v0

    move-object/from16 v9, v24

    .end local v17    # "reportedLength":J
    .restart local v13    # "reportedLength":J
    goto/16 :goto_a

    .end local v13    # "reportedLength":J
    .end local v26    # "input":Ljava/io/InputStream;
    .restart local v14    # "input":Ljava/io/InputStream;
    .restart local v17    # "reportedLength":J
    :catchall_2
    move-exception v0

    move-object/from16 v10, p5

    move-object/from16 v26, v14

    move-wide/from16 v13, v17

    goto :goto_5

    :catchall_3
    move-exception v0

    move-object/from16 v24, v10

    move-object/from16 v26, v14

    move-wide/from16 v13, v17

    move-object/from16 v10, p5

    :goto_5
    move-object/from16 v10, p6

    move-object v11, v0

    move-object/from16 v9, v24

    goto/16 :goto_8

    .line 74
    .restart local v0    # "output":Ljava/io/FileOutputStream;
    .restart local v11    # "count":I
    .local v13, "buffer":[B
    .restart local v20    # "$i$a$-use-AppUpdateInstaller$download$1$2$1":I
    :cond_4
    move-object/from16 v24, v10

    move-object/from16 v25, v13

    move-object/from16 v26, v14

    move-wide/from16 v13, v17

    move-object/from16 v10, p5

    .line 80
    .end local v11    # "count":I
    .end local v14    # "input":Ljava/io/InputStream;
    .end local v17    # "reportedLength":J
    .local v13, "reportedLength":J
    .restart local v25    # "buffer":[B
    .restart local v26    # "input":Ljava/io/InputStream;
    nop

    .end local v0    # "output":Ljava/io/FileOutputStream;
    .end local v20    # "$i$a$-use-AppUpdateInstaller$download$1$2$1":I
    .end local v25    # "buffer":[B
    :try_start_8
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 69
    move-object/from16 v9, v24

    const/4 v0, 0x0

    :try_start_9
    invoke-static {v9, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 81
    nop

    .end local v19    # "$i$a$-use-AppUpdateInstaller$download$1$2":I
    .end local v26    # "input":Ljava/io/InputStream;
    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 68
    :try_start_a
    invoke-static {v15, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 82
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;->getBytes()J

    move-result-wide v15

    const-wide/16 v17, 0x0

    cmp-long v0, v15, v17

    if-lez v0, :cond_6

    iget-wide v9, v12, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;->getBytes()J

    move-result-wide v15

    cmp-long v0, v9, v15

    if-nez v0, :cond_5

    goto :goto_6

    .line 83
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v9, "Downloaded size did not match the GitHub release"

    invoke-direct {v0, v9}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v4    # "folder":Ljava/io/File;
    .end local v5    # "partial":Ljava/io/File;
    .end local v6    # "destination":Ljava/io/File;
    .end local v7    # "connection":Ljava/net/HttpURLConnection;
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$version":Ljava/lang/String;
    .end local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .end local p3    # "$main":Landroid/os/Handler;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    throw v0

    .line 85
    .restart local v4    # "folder":Ljava/io/File;
    .restart local v5    # "partial":Ljava/io/File;
    .restart local v6    # "destination":Ljava/io/File;
    .restart local v7    # "connection":Ljava/net/HttpURLConnection;
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$version":Ljava/lang/String;
    .restart local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .restart local p3    # "$main":Landroid/os/Handler;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    :cond_6
    :goto_6
    invoke-virtual {v8}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    const-string v9, "digest(...)"

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, ""

    move-object/from16 v21, v9

    check-cast v21, Ljava/lang/CharSequence;

    new-instance v26, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda1;

    invoke-direct/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda1;-><init>()V

    const/16 v27, 0x1e

    const/16 v28, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v20, v0

    invoke-static/range {v20 .. v28}, Lkotlin/collections/ArraysKt;->joinToString$default([BLjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 86
    .local v0, "actualDigest":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;->getSha256()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_8

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;->getSha256()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    invoke-static {v0, v9, v10}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_7

    goto :goto_7

    .line 87
    :cond_7
    new-instance v9, Ljava/lang/IllegalStateException;

    const-string v10, "Downloaded APK failed SHA-256 verification"

    invoke-direct {v9, v10}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v4    # "folder":Ljava/io/File;
    .end local v5    # "partial":Ljava/io/File;
    .end local v6    # "destination":Ljava/io/File;
    .end local v7    # "connection":Ljava/net/HttpURLConnection;
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$version":Ljava/lang/String;
    .end local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .end local p3    # "$main":Landroid/os/Handler;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    throw v9

    .line 89
    .restart local v4    # "folder":Ljava/io/File;
    .restart local v5    # "partial":Ljava/io/File;
    .restart local v6    # "destination":Ljava/io/File;
    .restart local v7    # "connection":Ljava/net/HttpURLConnection;
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$version":Ljava/lang/String;
    .restart local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .restart local p3    # "$main":Landroid/os/Handler;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    :cond_8
    :goto_7
    invoke-virtual {v5, v6}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 92
    sget-object v9, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;->INSTANCE:Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;

    invoke-direct {v9, v1, v6}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;->validatePackage(Landroid/content/Context;Ljava/io/File;)V

    .line 93
    new-instance v9, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda2;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_e

    move-object/from16 v10, p6

    :try_start_b
    invoke-direct {v9, v10, v6}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda2;-><init>(Lkotlin/jvm/functions/Function1;Ljava/io/File;)V

    invoke-virtual {v3, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_d

    .line 101
    .end local v0    # "actualDigest":Ljava/lang/String;
    .end local v8    # "digest":Ljava/security/MessageDigest;
    .end local v12    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v13    # "reportedLength":J
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 102
    move-object/from16 v9, p7

    goto/16 :goto_f

    .line 90
    .restart local v0    # "actualDigest":Ljava/lang/String;
    .restart local v8    # "digest":Ljava/security/MessageDigest;
    .restart local v12    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v13    # "reportedLength":J
    :cond_9
    move-object/from16 v10, p6

    :try_start_c
    new-instance v9, Ljava/lang/IllegalStateException;

    const-string v11, "Could not finalize the downloaded APK"

    invoke-direct {v9, v11}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v4    # "folder":Ljava/io/File;
    .end local v5    # "partial":Ljava/io/File;
    .end local v6    # "destination":Ljava/io/File;
    .end local v7    # "connection":Ljava/net/HttpURLConnection;
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$version":Ljava/lang/String;
    .end local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .end local p3    # "$main":Landroid/os/Handler;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    throw v9
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_d

    .line 68
    .end local v0    # "actualDigest":Ljava/lang/String;
    .restart local v4    # "folder":Ljava/io/File;
    .restart local v5    # "partial":Ljava/io/File;
    .restart local v6    # "destination":Ljava/io/File;
    .restart local v7    # "connection":Ljava/net/HttpURLConnection;
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$version":Ljava/lang/String;
    .restart local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .restart local p3    # "$main":Landroid/os/Handler;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    :catchall_4
    move-exception v0

    move-object/from16 v10, p6

    goto :goto_b

    .line 69
    .restart local v19    # "$i$a$-use-AppUpdateInstaller$download$1$2":I
    .restart local v26    # "input":Ljava/io/InputStream;
    :catchall_5
    move-exception v0

    move-object/from16 v10, p6

    move-object/from16 v9, v24

    goto :goto_9

    .end local v13    # "reportedLength":J
    .end local v26    # "input":Ljava/io/InputStream;
    .restart local v14    # "input":Ljava/io/InputStream;
    .restart local v17    # "reportedLength":J
    :catchall_6
    move-exception v0

    move-object v9, v10

    move-object/from16 v26, v14

    move-wide/from16 v13, v17

    move-object/from16 v10, p6

    move-object v11, v0

    .end local v14    # "input":Ljava/io/InputStream;
    .end local v17    # "reportedLength":J
    .restart local v13    # "reportedLength":J
    .restart local v26    # "input":Ljava/io/InputStream;
    :goto_8
    goto :goto_a

    .line 72
    .end local v26    # "input":Ljava/io/InputStream;
    .local v0, "output":Ljava/io/FileOutputStream;
    .local v13, "buffer":[B
    .restart local v16    # "input":Ljava/io/InputStream;
    .restart local v17    # "reportedLength":J
    .restart local v20    # "$i$a$-use-AppUpdateInstaller$download$1$2$1":I
    :cond_a
    move-object v9, v10

    move-object/from16 v25, v13

    move-object/from16 v26, v16

    move-wide/from16 v13, v17

    move-object/from16 v10, p6

    .end local v16    # "input":Ljava/io/InputStream;
    .end local v17    # "reportedLength":J
    .local v13, "reportedLength":J
    .restart local v25    # "buffer":[B
    .restart local v26    # "input":Ljava/io/InputStream;
    :try_start_d
    new-instance v11, Ljava/util/concurrent/CancellationException;

    move-object/from16 v16, v0

    .end local v0    # "output":Ljava/io/FileOutputStream;
    .local v16, "output":Ljava/io/FileOutputStream;
    const-string v0, "Update cancelled"

    invoke-direct {v11, v0}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    .end local v4    # "folder":Ljava/io/File;
    .end local v5    # "partial":Ljava/io/File;
    .end local v6    # "destination":Ljava/io/File;
    .end local v7    # "connection":Ljava/net/HttpURLConnection;
    .end local v8    # "digest":Ljava/security/MessageDigest;
    .end local v12    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v13    # "reportedLength":J
    .end local v19    # "$i$a$-use-AppUpdateInstaller$download$1$2":I
    .end local v26    # "input":Ljava/io/InputStream;
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$version":Ljava/lang/String;
    .end local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .end local p3    # "$main":Landroid/os/Handler;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    throw v11
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 69
    .end local v16    # "output":Ljava/io/FileOutputStream;
    .end local v20    # "$i$a$-use-AppUpdateInstaller$download$1$2$1":I
    .end local v25    # "buffer":[B
    .restart local v4    # "folder":Ljava/io/File;
    .restart local v5    # "partial":Ljava/io/File;
    .restart local v6    # "destination":Ljava/io/File;
    .restart local v7    # "connection":Ljava/net/HttpURLConnection;
    .restart local v8    # "digest":Ljava/security/MessageDigest;
    .restart local v12    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v13    # "reportedLength":J
    .restart local v19    # "$i$a$-use-AppUpdateInstaller$download$1$2":I
    .restart local v26    # "input":Ljava/io/InputStream;
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$version":Ljava/lang/String;
    .restart local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .restart local p3    # "$main":Landroid/os/Handler;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    :catchall_7
    move-exception v0

    :goto_9
    move-object v11, v0

    goto :goto_a

    .end local v13    # "reportedLength":J
    .end local v26    # "input":Ljava/io/InputStream;
    .local v16, "input":Ljava/io/InputStream;
    .restart local v17    # "reportedLength":J
    :catchall_8
    move-exception v0

    move-object v9, v10

    move-object/from16 v26, v16

    move-wide/from16 v13, v17

    move-object/from16 v10, p6

    move-object v11, v0

    .end local v4    # "folder":Ljava/io/File;
    .end local v5    # "partial":Ljava/io/File;
    .end local v6    # "destination":Ljava/io/File;
    .end local v7    # "connection":Ljava/net/HttpURLConnection;
    .end local v8    # "digest":Ljava/security/MessageDigest;
    .end local v12    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v16    # "input":Ljava/io/InputStream;
    .end local v17    # "reportedLength":J
    .end local v19    # "$i$a$-use-AppUpdateInstaller$download$1$2":I
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$version":Ljava/lang/String;
    .end local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .end local p3    # "$main":Landroid/os/Handler;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    :goto_a
    :try_start_e
    throw v11
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    .restart local v4    # "folder":Ljava/io/File;
    .restart local v5    # "partial":Ljava/io/File;
    .restart local v6    # "destination":Ljava/io/File;
    .restart local v7    # "connection":Ljava/net/HttpURLConnection;
    .restart local v8    # "digest":Ljava/security/MessageDigest;
    .restart local v12    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v13    # "reportedLength":J
    .restart local v19    # "$i$a$-use-AppUpdateInstaller$download$1$2":I
    .restart local v26    # "input":Ljava/io/InputStream;
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$version":Ljava/lang/String;
    .restart local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .restart local p3    # "$main":Landroid/os/Handler;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    :catchall_9
    move-exception v0

    move-object/from16 v16, v0

    :try_start_f
    invoke-static {v9, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v4    # "folder":Ljava/io/File;
    .end local v5    # "partial":Ljava/io/File;
    .end local v6    # "destination":Ljava/io/File;
    .end local v7    # "connection":Ljava/net/HttpURLConnection;
    .end local v8    # "digest":Ljava/security/MessageDigest;
    .end local v12    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v13    # "reportedLength":J
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$version":Ljava/lang/String;
    .end local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .end local p3    # "$main":Landroid/os/Handler;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    throw v16
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    .line 68
    .end local v19    # "$i$a$-use-AppUpdateInstaller$download$1$2":I
    .end local v26    # "input":Ljava/io/InputStream;
    .restart local v4    # "folder":Ljava/io/File;
    .restart local v5    # "partial":Ljava/io/File;
    .restart local v6    # "destination":Ljava/io/File;
    .restart local v7    # "connection":Ljava/net/HttpURLConnection;
    .restart local v8    # "digest":Ljava/security/MessageDigest;
    .restart local v12    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v13    # "reportedLength":J
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$version":Ljava/lang/String;
    .restart local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .restart local p3    # "$main":Landroid/os/Handler;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    :catchall_a
    move-exception v0

    :goto_b
    move-object v9, v0

    goto :goto_c

    .end local v13    # "reportedLength":J
    .restart local v17    # "reportedLength":J
    :catchall_b
    move-exception v0

    move-object/from16 v10, p6

    move-wide/from16 v13, v17

    move-object v9, v0

    .end local v4    # "folder":Ljava/io/File;
    .end local v5    # "partial":Ljava/io/File;
    .end local v6    # "destination":Ljava/io/File;
    .end local v7    # "connection":Ljava/net/HttpURLConnection;
    .end local v8    # "digest":Ljava/security/MessageDigest;
    .end local v12    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v17    # "reportedLength":J
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$version":Ljava/lang/String;
    .end local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .end local p3    # "$main":Landroid/os/Handler;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    :goto_c
    :try_start_10
    throw v9
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_c

    .restart local v4    # "folder":Ljava/io/File;
    .restart local v5    # "partial":Ljava/io/File;
    .restart local v6    # "destination":Ljava/io/File;
    .restart local v7    # "connection":Ljava/net/HttpURLConnection;
    .restart local v8    # "digest":Ljava/security/MessageDigest;
    .restart local v12    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v13    # "reportedLength":J
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$version":Ljava/lang/String;
    .restart local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .restart local p3    # "$main":Landroid/os/Handler;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    :catchall_c
    move-exception v0

    move-object v11, v0

    :try_start_11
    invoke-static {v15, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v4    # "folder":Ljava/io/File;
    .end local v5    # "partial":Ljava/io/File;
    .end local v6    # "destination":Ljava/io/File;
    .end local v7    # "connection":Ljava/net/HttpURLConnection;
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$version":Ljava/lang/String;
    .end local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .end local p3    # "$main":Landroid/os/Handler;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    throw v11

    .line 63
    .end local v8    # "digest":Ljava/security/MessageDigest;
    .end local v12    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v13    # "reportedLength":J
    .restart local v4    # "folder":Ljava/io/File;
    .restart local v5    # "partial":Ljava/io/File;
    .restart local v6    # "destination":Ljava/io/File;
    .restart local v7    # "connection":Ljava/net/HttpURLConnection;
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$version":Ljava/lang/String;
    .restart local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .restart local p3    # "$main":Landroid/os/Handler;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    :cond_b
    move-object/from16 v10, p6

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Download returned HTTP "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v4    # "folder":Ljava/io/File;
    .end local v5    # "partial":Ljava/io/File;
    .end local v6    # "destination":Ljava/io/File;
    .end local v7    # "connection":Ljava/net/HttpURLConnection;
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$version":Ljava/lang/String;
    .end local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .end local p3    # "$main":Landroid/os/Handler;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_d

    .line 94
    .restart local v4    # "folder":Ljava/io/File;
    .restart local v5    # "partial":Ljava/io/File;
    .restart local v6    # "destination":Ljava/io/File;
    .restart local v7    # "connection":Ljava/net/HttpURLConnection;
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$version":Ljava/lang/String;
    .restart local p2    # "$asset":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .restart local p3    # "$main":Landroid/os/Handler;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p7    # "$failed":Lkotlin/jvm/functions/Function1;
    :catchall_d
    move-exception v0

    goto :goto_d

    :catchall_e
    move-exception v0

    move-object/from16 v10, p6

    .line 95
    .local v0, "error":Ljava/lang/Throwable;
    :goto_d
    :try_start_12
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 96
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 97
    instance-of v8, v0, Ljava/util/concurrent/CancellationException;

    if-nez v8, :cond_c

    .line 98
    new-instance v8, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda3;
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_10

    move-object/from16 v9, p7

    :try_start_13
    invoke-direct {v8, v9, v0}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda3;-><init>(Lkotlin/jvm/functions/Function1;Ljava/lang/Throwable;)V

    invoke-virtual {v3, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_f

    goto :goto_e

    .line 101
    .end local v0    # "error":Ljava/lang/Throwable;
    :catchall_f
    move-exception v0

    goto :goto_10

    .line 97
    .restart local v0    # "error":Ljava/lang/Throwable;
    :cond_c
    move-object/from16 v9, p7

    .line 101
    .end local v0    # "error":Ljava/lang/Throwable;
    :goto_e
    if-eqz v7, :cond_d

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 102
    :cond_d
    nop

    .line 103
    :goto_f
    return-void

    .line 101
    :catchall_10
    move-exception v0

    move-object/from16 v9, p7

    :goto_10
    if-eqz v7, :cond_e

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_e
    throw v0
.end method

.method private static final download$lambda$10$lambda$6$lambda$5$lambda$4(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/internal/Ref$LongRef;J)V
    .locals 2
    .param p0, "$progress"    # Lkotlin/jvm/functions/Function2;
    .param p1, "$downloaded"    # Lkotlin/jvm/internal/Ref$LongRef;
    .param p2, "$reportedLength"    # J

    .line 78
    iget-wide v0, p1, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final download$lambda$10$lambda$7(B)Ljava/lang/CharSequence;
    .locals 2
    .param p0, "it"    # B

    .line 85
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%02x"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "format(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method

.method private static final download$lambda$10$lambda$8(Lkotlin/jvm/functions/Function1;Ljava/io/File;)V
    .locals 0
    .param p0, "$complete"    # Lkotlin/jvm/functions/Function1;
    .param p1, "$destination"    # Ljava/io/File;

    .line 93
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final download$lambda$10$lambda$9(Lkotlin/jvm/functions/Function1;Ljava/lang/Throwable;)V
    .locals 1
    .param p0, "$failed"    # Lkotlin/jvm/functions/Function1;
    .param p1, "$error"    # Ljava/lang/Throwable;

    .line 98
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "Could not download the update"

    :cond_0
    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final updateDirectory(Landroid/content/Context;)Ljava/io/File;
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 136
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "updates"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private final validatePackage(Landroid/content/Context;Ljava/io/File;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "apk"    # Ljava/io/File;

    .line 121
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 123
    .local v0, "info":Landroid/content/pm/PackageInfo;
    iget-object v1, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 127
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v1, v3, :cond_0

    invoke-virtual {v0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v4

    goto :goto_0

    :cond_0
    iget v1, v0, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v4, v1

    .line 126
    :goto_0
    nop

    .line 128
    .local v4, "archiveCode":J
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 130
    .local v1, "installed":Landroid/content/pm/PackageInfo;
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v3, :cond_1

    invoke-virtual {v1}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v2

    goto :goto_1

    :cond_1
    iget v2, v1, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v2, v2

    .line 129
    :goto_1
    nop

    .line 131
    .local v2, "installedCode":J
    cmp-long v6, v4, v2

    if-gtz v6, :cond_5

    if-nez v6, :cond_2

    iget-object v6, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    iget-object v7, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 134
    :cond_5
    return-void

    .line 132
    :cond_2
    new-instance v6, Ljava/lang/IllegalStateException;

    const-string v7, "The downloaded APK is not newer than the installed app"

    invoke-direct {v6, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 124
    .end local v1    # "installed":Landroid/content/pm/PackageInfo;
    .end local v2    # "installedCode":J
    .end local v4    # "archiveCode":J
    :cond_3
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "The update belongs to a different Android app"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 122
    .end local v0    # "info":Landroid/content/pm/PackageInfo;
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The downloaded file is not a valid Android APK"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final cleanup(Landroid/content/Context;)V
    .locals 14
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    nop

    .line 30
    nop

    .line 28
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;->updateDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 29
    if-eqz v0, :cond_5

    .line 28
    nop

    .line 29
    nop

    .local v0, "$this$filter$iv":[Ljava/lang/Object;
    const/4 v1, 0x0

    .line 139
    .local v1, "$i$f$filter":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterTo$iv$iv":[Ljava/lang/Object;
    const/4 v4, 0x0

    .line 140
    .local v4, "$i$f$filterTo":I
    array-length v5, v3

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, v5, :cond_3

    aget-object v8, v3, v7

    .local v8, "element$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    .local v9, "it":Ljava/io/File;
    const/4 v10, 0x0

    .line 29
    .local v10, "$i$a$-filter-AppUpdateInstaller$cleanup$1":I
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v9}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "apk"

    const/4 v13, 0x1

    invoke-static {v11, v12, v13}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v11

    if-nez v11, :cond_0

    invoke-static {v9}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "part"

    invoke-static {v11, v12, v13}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_1

    :cond_0
    goto :goto_1

    :cond_1
    move v13, v6

    .line 140
    .end local v9    # "it":Ljava/io/File;
    .end local v10    # "$i$a$-filter-AppUpdateInstaller$cleanup$1":I
    :goto_1
    if-eqz v13, :cond_2

    invoke-interface {v2, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 141
    :cond_3
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterTo$iv$iv":[Ljava/lang/Object;
    .end local v4    # "$i$f$filterTo":I
    check-cast v2, Ljava/util/List;

    .line 139
    nop

    .line 29
    .end local v0    # "$this$filter$iv":[Ljava/lang/Object;
    .end local v1    # "$i$f$filter":I
    nop

    .line 30
    nop

    .line 28
    check-cast v2, Ljava/lang/Iterable;

    .line 30
    move-object v0, v2

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 142
    .local v1, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Ljava/io/File;

    .local v4, "p0":Ljava/io/File;
    const/4 v5, 0x0

    .line 30
    .local v5, "$i$a$-forEach-AppUpdateInstaller$cleanup$2":I
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 142
    .end local v4    # "p0":Ljava/io/File;
    .end local v5    # "$i$a$-forEach-AppUpdateInstaller$cleanup$2":I
    nop

    .end local v3    # "element$iv":Ljava/lang/Object;
    goto :goto_2

    .line 143
    :cond_4
    nop

    .line 31
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    :cond_5
    return-void
.end method

.method public final delete(Ljava/io/File;)V
    .locals 3
    .param p1, "file"    # Ljava/io/File;

    .line 34
    if-eqz p1, :cond_1

    move-object v0, p1

    .line 144
    .local v0, "p0":Ljava/io/File;
    const/4 v1, 0x0

    .local v1, "$i$f$delete$stub_for_inlining":I
    const/4 v2, 0x0

    .line 34
    .local v2, "$i$a$-takeIf-AppUpdateInstaller$delete$1":I
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    .end local v0    # "p0":Ljava/io/File;
    .end local v1    # "$i$f$delete$stub_for_inlining":I
    .end local v2    # "$i$a$-takeIf-AppUpdateInstaller$delete$1":I
    if-eqz v0, :cond_0

    move-object v0, p1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 35
    :cond_1
    return-void
.end method

.method public final download(Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    .locals 16
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "version"    # Ljava/lang/String;
    .param p3, "asset"    # Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    .param p4, "progress"    # Lkotlin/jvm/functions/Function2;
    .param p5, "complete"    # Lkotlin/jvm/functions/Function1;
    .param p6, "failed"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;",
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
            "Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;"
        }
    .end annotation

    const-string v0, "context"

    move-object/from16 v10, p1

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "version"

    move-object/from16 v11, p2

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "asset"

    move-object/from16 v12, p3

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "progress"

    move-object/from16 v13, p4

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "complete"

    move-object/from16 v14, p5

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "failed"

    move-object/from16 v15, p6

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    new-instance v0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;-><init>()V

    .line 46
    .local v0, "task":Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;
    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v5, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 47
    .local v5, "main":Landroid/os/Handler;
    new-instance v9, Ljava/lang/Thread;

    .line 103
    new-instance v8, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;

    move-object v1, v8

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v6, v0

    move-object/from16 v7, p4

    move-object v10, v8

    move-object/from16 v8, p5

    move-object v11, v9

    move-object/from16 v9, p6

    invoke-direct/range {v1 .. v9}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;Landroid/os/Handler;Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    .line 47
    invoke-direct {v11, v10}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 103
    move-object v1, v11

    .local v1, "$this$download_u24lambda_u2411":Ljava/lang/Thread;
    const/4 v2, 0x0

    .line 104
    .local v2, "$i$a$-apply-AppUpdateInstaller$download$2":I
    const-string v3, "pixelnavigator-update-download"

    invoke-virtual {v1, v3}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 105
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 106
    nop

    .line 103
    .end local v1    # "$this$download_u24lambda_u2411":Ljava/lang/Thread;
    .end local v2    # "$i$a$-apply-AppUpdateInstaller$download$2":I
    nop

    .line 107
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

    .line 111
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

    .line 112
    .local v0, "uri":Landroid/net/Uri;
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.INSTALL_PACKAGE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v2, v1

    .local v2, "$this$installIntent_u24lambda_u2412":Landroid/content/Intent;
    const/4 v3, 0x0

    .line 113
    .local v3, "$i$a$-apply-AppUpdateInstaller$installIntent$1":I
    invoke-virtual {v2, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 114
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 115
    const-string v5, "android.intent.extra.NOT_UNKNOWN_SOURCE"

    invoke-virtual {v2, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 116
    const-string v5, "android.intent.extra.RETURN_RESULT"

    invoke-virtual {v2, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 117
    nop

    .line 112
    .end local v2    # "$this$installIntent_u24lambda_u2412":Landroid/content/Intent;
    .end local v3    # "$i$a$-apply-AppUpdateInstaller$installIntent$1":I
    return-object v1
.end method
