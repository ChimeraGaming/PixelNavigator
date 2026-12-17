.class public final Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;
.super Ljava/lang/Object;
.source "RetroArchCoreInstaller.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRetroArchCoreInstaller.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RetroArchCoreInstaller.kt\ncom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,106:1\n1#2:107\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u0017B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\u0005J\u001e\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\u0007J\u001e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\u0007JZ\u0010\u0011\u001a\u00020\u00102\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\u00072\u0012\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00100\u00132\u0012\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00100\u00132\u0012\u0010\u0016\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00100\u0013R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;",
        "",
        "<init>",
        "()V",
        "PREFS",
        "",
        "coreForSystem",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;",
        "systemId",
        "needsInstall",
        "",
        "context",
        "Landroid/content/Context;",
        "packageName",
        "core",
        "markInstalled",
        "",
        "downloadAndSideload",
        "progress",
        "Lkotlin/Function1;",
        "complete",
        "Landroid/content/Intent;",
        "failed",
        "Core",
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
.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;

.field private static final PREFS:Ljava/lang/String; = "retroarch_core_install"


# direct methods
.method public static synthetic $r8$lambda$PDtKLIlOYToGURJJDCrqGo-Fan0(Lkotlin/jvm/functions/Function1;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;->downloadAndSideload$lambda$8(Lkotlin/jvm/functions/Function1;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;->INSTANCE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final downloadAndSideload$lambda$8(Lkotlin/jvm/functions/Function1;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V
    .locals 20
    .param p0, "$progress"    # Lkotlin/jvm/functions/Function1;
    .param p1, "$core"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .param p2, "$context"    # Landroid/content/Context;
    .param p3, "$complete"    # Lkotlin/jvm/functions/Function1;
    .param p4, "$failed"    # Lkotlin/jvm/functions/Function1;
    .param p5, "$packageName"    # Ljava/lang/String;

    .line 51
    move-object/from16 v1, p0

    const-string v0, "Download/PixelNavigator/"

    const/4 v2, 0x0

    .line 52
    .local v2, "connection":Ljava/lang/Object;
    nop

    .line 53
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->getDisplayName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Downloading the "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " core\u2026"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->getFileName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "https://buildbot.libretro.com/nightly/android/latest/arm64-v8a/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".zip"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 55
    .local v3, "coreUrl":Ljava/lang/String;
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/net/HttpURLConnection;

    move-object v5, v4

    .local v5, "$this$downloadAndSideload_u24lambda_u248_u24lambda_u242":Ljava/net/HttpURLConnection;
    const/4 v6, 0x0

    .line 56
    .local v6, "$i$a$-apply-RetroArchCoreInstaller$downloadAndSideload$1$1":I
    const/16 v7, 0x3a98

    invoke-virtual {v5, v7}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 57
    const v7, 0xea60

    invoke-virtual {v5, v7}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 58
    const/4 v7, 0x1

    invoke-virtual {v5, v7}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 59
    const-string v8, "User-Agent"

    const-string v9, "PixelNavigator-Android"

    invoke-virtual {v5, v8, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    nop

    .line 55
    .end local v5    # "$this$downloadAndSideload_u24lambda_u248_u24lambda_u242":Ljava/net/HttpURLConnection;
    .end local v6    # "$i$a$-apply-RetroArchCoreInstaller$downloadAndSideload$1$1":I
    move-object v2, v4

    .line 61
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0xc8

    const/4 v6, 0x0

    if-gt v5, v4, :cond_0

    const/16 v5, 0x12c

    if-ge v4, v5, :cond_0

    move v4, v7

    goto :goto_0

    :cond_0
    move v4, v6

    :goto_0
    if-eqz v4, :cond_9

    .line 62
    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 63
    .local v4, "resolver":Landroid/content/ContentResolver;
    sget-object v5, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const-string v8, "EXTERNAL_CONTENT_URI"

    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    .local v5, "collection":Landroid/net/Uri;
    nop

    .line 65
    nop

    .line 66
    const-string v8, "_display_name=? AND relative_path=?"

    .line 67
    const/4 v9, 0x2

    new-array v10, v9, [Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->getFileName()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v6

    aput-object v0, v10, v7

    .line 64
    invoke-virtual {v4, v5, v8, v10}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 69
    new-instance v8, Landroid/content/ContentValues;

    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    move-object v10, v8

    .local v10, "$this$downloadAndSideload_u24lambda_u248_u24lambda_u243":Landroid/content/ContentValues;
    const/4 v11, 0x0

    .line 70
    .local v11, "$i$a$-apply-RetroArchCoreInstaller$downloadAndSideload$1$values$1":I
    const-string v12, "_display_name"

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->getFileName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v12, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    const-string v12, "mime_type"

    const-string v13, "application/octet-stream"

    invoke-virtual {v10, v12, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    const-string v12, "relative_path"

    invoke-virtual {v10, v12, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_10

    const-string v12, "is_pending"

    const/16 v13, 0x1d

    if-lt v0, v13, :cond_1

    :try_start_1
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v10, v12, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 74
    :cond_1
    nop

    .line 69
    .end local v10    # "$this$downloadAndSideload_u24lambda_u248_u24lambda_u243":Landroid/content/ContentValues;
    .end local v11    # "$i$a$-apply-RetroArchCoreInstaller$downloadAndSideload$1$values$1":I
    move-object v7, v8

    .line 75
    .local v7, "values":Landroid/content/ContentValues;
    invoke-virtual {v4, v5, v7}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_10

    const-string v8, " core download"

    if-eqz v0, :cond_8

    move-object v10, v0

    .line 76
    .local v10, "uri":Landroid/net/Uri;
    nop

    .line 77
    :try_start_2
    const-string v0, "w"

    invoke-virtual {v4, v10, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v0

    if-eqz v0, :cond_7

    move-object v8, v0

    check-cast v8, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_e

    :try_start_3
    move-object v0, v8

    check-cast v0, Ljava/io/OutputStream;

    move-object v14, v0

    .local v14, "output":Ljava/io/OutputStream;
    const/4 v15, 0x0

    .line 78
    .local v15, "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2":I
    new-instance v0, Ljava/util/zip/ZipInputStream;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v13

    const-string v6, "getInputStream(...)"

    invoke-static {v13, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v6, v13, Ljava/io/BufferedInputStream;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_b

    if-eqz v6, :cond_2

    :try_start_4
    check-cast v13, Ljava/io/BufferedInputStream;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    .line 77
    .end local v14    # "output":Ljava/io/OutputStream;
    .end local v15    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2":I
    :catchall_0
    move-exception v0

    move-object/from16 v9, p5

    move-object/from16 v16, v3

    move-object/from16 v17, v5

    move-object/from16 v18, v7

    move-object/from16 v3, p3

    move-object v5, v0

    goto/16 :goto_6

    .line 78
    .restart local v14    # "output":Ljava/io/OutputStream;
    .restart local v15    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2":I
    :cond_2
    :try_start_5
    new-instance v6, Ljava/io/BufferedInputStream;

    const/16 v9, 0x2000

    invoke-direct {v6, v13, v9}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    move-object v13, v6

    :goto_1
    check-cast v13, Ljava/io/InputStream;

    invoke-direct {v0, v13}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v6, v0

    check-cast v6, Ljava/io/Closeable;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_b

    :try_start_6
    move-object v0, v6

    check-cast v0, Ljava/util/zip/ZipInputStream;

    .local v0, "zip":Ljava/util/zip/ZipInputStream;
    const/4 v9, 0x0

    .line 79
    .local v9, "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2$1":I
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v13
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_8

    .line 80
    .local v13, "entry":Ljava/util/zip/ZipEntry;
    :goto_2
    if-eqz v13, :cond_3

    :try_start_7
    invoke-virtual {v13}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v11
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    move-object/from16 v16, v3

    .end local v3    # "coreUrl":Ljava/lang/String;
    .local v16, "coreUrl":Ljava/lang/String;
    :try_start_8
    const-string v3, "getName(...)"

    invoke-static {v11, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->getFileName()Ljava/lang/String;

    move-result-object v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    move-object/from16 v17, v5

    move-object/from16 v18, v7

    move/from16 v19, v9

    const/4 v5, 0x2

    const/4 v7, 0x0

    const/4 v9, 0x0

    .end local v5    # "collection":Landroid/net/Uri;
    .end local v7    # "values":Landroid/content/ContentValues;
    .end local v9    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2$1":I
    .local v17, "collection":Landroid/net/Uri;
    .local v18, "values":Landroid/content/ContentValues;
    .local v19, "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2$1":I
    :try_start_9
    invoke-static {v11, v3, v7, v5, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v3

    move-object v13, v3

    move-object/from16 v3, v16

    move-object/from16 v5, v17

    move-object/from16 v7, v18

    move/from16 v9, v19

    goto :goto_2

    .line 78
    .end local v0    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v13    # "entry":Ljava/util/zip/ZipEntry;
    .end local v17    # "collection":Landroid/net/Uri;
    .end local v18    # "values":Landroid/content/ContentValues;
    .end local v19    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2$1":I
    .restart local v5    # "collection":Landroid/net/Uri;
    .restart local v7    # "values":Landroid/content/ContentValues;
    :catchall_1
    move-exception v0

    move-object/from16 v17, v5

    move-object/from16 v18, v7

    move-object/from16 v3, p3

    move-object/from16 v9, p5

    move-object v5, v0

    .end local v5    # "collection":Landroid/net/Uri;
    .end local v7    # "values":Landroid/content/ContentValues;
    .restart local v17    # "collection":Landroid/net/Uri;
    .restart local v18    # "values":Landroid/content/ContentValues;
    goto/16 :goto_5

    .end local v16    # "coreUrl":Ljava/lang/String;
    .end local v17    # "collection":Landroid/net/Uri;
    .end local v18    # "values":Landroid/content/ContentValues;
    .restart local v3    # "coreUrl":Ljava/lang/String;
    .restart local v5    # "collection":Landroid/net/Uri;
    .restart local v7    # "values":Landroid/content/ContentValues;
    :catchall_2
    move-exception v0

    move-object/from16 v16, v3

    move-object/from16 v17, v5

    move-object/from16 v18, v7

    move-object/from16 v3, p3

    move-object/from16 v9, p5

    goto/16 :goto_4

    .line 80
    .restart local v0    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v9    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2$1":I
    .restart local v13    # "entry":Ljava/util/zip/ZipEntry;
    :cond_3
    move-object/from16 v16, v3

    move-object/from16 v17, v5

    move-object/from16 v18, v7

    move/from16 v19, v9

    .line 81
    .end local v3    # "coreUrl":Ljava/lang/String;
    .end local v5    # "collection":Landroid/net/Uri;
    .end local v7    # "values":Landroid/content/ContentValues;
    .end local v9    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2$1":I
    .restart local v16    # "coreUrl":Ljava/lang/String;
    .restart local v17    # "collection":Landroid/net/Uri;
    .restart local v18    # "values":Landroid/content/ContentValues;
    .restart local v19    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2$1":I
    :cond_4
    if-eqz v13, :cond_6

    .line 82
    move-object v3, v0

    check-cast v3, Ljava/io/InputStream;

    const/4 v5, 0x2

    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-static {v3, v14, v7, v5, v9}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 78
    .end local v0    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v13    # "entry":Ljava/util/zip/ZipEntry;
    .end local v19    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2$1":I
    :try_start_a
    invoke-static {v6, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 83
    nop

    .line 77
    .end local v14    # "output":Ljava/io/OutputStream;
    .end local v15    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2":I
    :try_start_b
    invoke-static {v8, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 85
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v0, v3, :cond_5

    .line 86
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 107
    move-object v3, v0

    .local v3, "$this$downloadAndSideload_u24lambda_u248_u24lambda_u246":Landroid/content/ContentValues;
    const/4 v5, 0x0

    .line 86
    .local v5, "$i$a$-apply-RetroArchCoreInstaller$downloadAndSideload$1$3":I
    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v12, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .end local v3    # "$this$downloadAndSideload_u24lambda_u248_u24lambda_u246":Landroid/content/ContentValues;
    .end local v5    # "$i$a$-apply-RetroArchCoreInstaller$downloadAndSideload$1$3":I
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    const/4 v3, 0x0

    invoke-virtual {v4, v10, v0, v3, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 92
    :cond_5
    :try_start_c
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Installing the "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " core in RetroArch\u2026"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    move-object v3, v0

    .local v3, "$this$downloadAndSideload_u24lambda_u248_u24lambda_u247":Landroid/content/Intent;
    const/4 v5, 0x0

    .line 94
    .local v5, "$i$a$-apply-RetroArchCoreInstaller$downloadAndSideload$1$4":I
    new-instance v6, Landroid/content/ComponentName;

    const-string v7, "com.retroarch.browser.debug.CoreSideloadActivity"
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_10

    move-object/from16 v9, p5

    :try_start_d
    invoke-direct {v6, v9, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 95
    const-string v6, "LIBRETRO"

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->getFileName()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "/storage/emulated/0/Download/PixelNavigator/"

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 96
    const/high16 v6, 0x10000000

    invoke-virtual {v3, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    .line 97
    nop

    .line 93
    .end local v3    # "$this$downloadAndSideload_u24lambda_u248_u24lambda_u247":Landroid/content/Intent;
    .end local v5    # "$i$a$-apply-RetroArchCoreInstaller$downloadAndSideload$1$4":I
    move-object/from16 v3, p3

    :try_start_e
    invoke-interface {v3, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_f

    .line 101
    nop

    .end local v4    # "resolver":Landroid/content/ContentResolver;
    .end local v10    # "uri":Landroid/net/Uri;
    .end local v16    # "coreUrl":Ljava/lang/String;
    .end local v17    # "collection":Landroid/net/Uri;
    .end local v18    # "values":Landroid/content/ContentValues;
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 102
    move-object/from16 v5, p4

    goto/16 :goto_9

    .line 98
    :catchall_3
    move-exception v0

    move-object/from16 v3, p3

    goto/16 :goto_8

    .line 88
    .restart local v4    # "resolver":Landroid/content/ContentResolver;
    .restart local v10    # "uri":Landroid/net/Uri;
    .restart local v16    # "coreUrl":Ljava/lang/String;
    .restart local v17    # "collection":Landroid/net/Uri;
    .restart local v18    # "values":Landroid/content/ContentValues;
    :catchall_4
    move-exception v0

    move-object/from16 v3, p3

    move-object/from16 v9, p5

    goto/16 :goto_7

    .line 77
    :catchall_5
    move-exception v0

    move-object/from16 v3, p3

    move-object/from16 v9, p5

    move-object v5, v0

    goto :goto_6

    .line 78
    .restart local v14    # "output":Ljava/io/OutputStream;
    .restart local v15    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2":I
    :catchall_6
    move-exception v0

    move-object/from16 v3, p3

    move-object/from16 v9, p5

    :goto_3
    move-object v5, v0

    goto :goto_5

    .line 81
    .restart local v0    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v13    # "entry":Ljava/util/zip/ZipEntry;
    .restart local v19    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2$1":I
    :cond_6
    move-object/from16 v3, p3

    move-object/from16 v9, p5

    :try_start_f
    new-instance v5, Ljava/lang/IllegalStateException;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->getFileName()Ljava/lang/String;

    move-result-object v7

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "The official archive did not contain "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v2    # "connection":Ljava/lang/Object;
    .end local v4    # "resolver":Landroid/content/ContentResolver;
    .end local v10    # "uri":Landroid/net/Uri;
    .end local v14    # "output":Ljava/io/OutputStream;
    .end local v15    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2":I
    .end local v16    # "coreUrl":Ljava/lang/String;
    .end local v17    # "collection":Landroid/net/Uri;
    .end local v18    # "values":Landroid/content/ContentValues;
    .end local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .end local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$packageName":Ljava/lang/String;
    throw v5
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    .line 78
    .end local v0    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v13    # "entry":Ljava/util/zip/ZipEntry;
    .end local v19    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2$1":I
    .restart local v2    # "connection":Ljava/lang/Object;
    .restart local v4    # "resolver":Landroid/content/ContentResolver;
    .restart local v10    # "uri":Landroid/net/Uri;
    .restart local v14    # "output":Ljava/io/OutputStream;
    .restart local v15    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2":I
    .restart local v16    # "coreUrl":Ljava/lang/String;
    .restart local v17    # "collection":Landroid/net/Uri;
    .restart local v18    # "values":Landroid/content/ContentValues;
    .restart local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .restart local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$packageName":Ljava/lang/String;
    :catchall_7
    move-exception v0

    goto :goto_3

    .end local v16    # "coreUrl":Ljava/lang/String;
    .end local v17    # "collection":Landroid/net/Uri;
    .end local v18    # "values":Landroid/content/ContentValues;
    .local v3, "coreUrl":Ljava/lang/String;
    .local v5, "collection":Landroid/net/Uri;
    .restart local v7    # "values":Landroid/content/ContentValues;
    :catchall_8
    move-exception v0

    move-object/from16 v9, p5

    move-object/from16 v16, v3

    move-object/from16 v17, v5

    move-object/from16 v18, v7

    move-object/from16 v3, p3

    :goto_4
    move-object v5, v0

    .end local v2    # "connection":Ljava/lang/Object;
    .end local v3    # "coreUrl":Ljava/lang/String;
    .end local v4    # "resolver":Landroid/content/ContentResolver;
    .end local v5    # "collection":Landroid/net/Uri;
    .end local v7    # "values":Landroid/content/ContentValues;
    .end local v10    # "uri":Landroid/net/Uri;
    .end local v14    # "output":Ljava/io/OutputStream;
    .end local v15    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2":I
    .end local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .end local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$packageName":Ljava/lang/String;
    :goto_5
    :try_start_10
    throw v5
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    .restart local v2    # "connection":Ljava/lang/Object;
    .restart local v4    # "resolver":Landroid/content/ContentResolver;
    .restart local v10    # "uri":Landroid/net/Uri;
    .restart local v14    # "output":Ljava/io/OutputStream;
    .restart local v15    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2":I
    .restart local v16    # "coreUrl":Ljava/lang/String;
    .restart local v17    # "collection":Landroid/net/Uri;
    .restart local v18    # "values":Landroid/content/ContentValues;
    .restart local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .restart local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$packageName":Ljava/lang/String;
    :catchall_9
    move-exception v0

    move-object v7, v0

    :try_start_11
    invoke-static {v6, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "connection":Ljava/lang/Object;
    .end local v4    # "resolver":Landroid/content/ContentResolver;
    .end local v10    # "uri":Landroid/net/Uri;
    .end local v16    # "coreUrl":Ljava/lang/String;
    .end local v17    # "collection":Landroid/net/Uri;
    .end local v18    # "values":Landroid/content/ContentValues;
    .end local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .end local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$packageName":Ljava/lang/String;
    throw v7
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_a

    .line 77
    .end local v14    # "output":Ljava/io/OutputStream;
    .end local v15    # "$i$a$-use-RetroArchCoreInstaller$downloadAndSideload$1$2":I
    .restart local v2    # "connection":Ljava/lang/Object;
    .restart local v4    # "resolver":Landroid/content/ContentResolver;
    .restart local v10    # "uri":Landroid/net/Uri;
    .restart local v16    # "coreUrl":Ljava/lang/String;
    .restart local v17    # "collection":Landroid/net/Uri;
    .restart local v18    # "values":Landroid/content/ContentValues;
    .restart local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .restart local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$packageName":Ljava/lang/String;
    :catchall_a
    move-exception v0

    move-object v5, v0

    goto :goto_6

    .end local v16    # "coreUrl":Ljava/lang/String;
    .end local v17    # "collection":Landroid/net/Uri;
    .end local v18    # "values":Landroid/content/ContentValues;
    .restart local v3    # "coreUrl":Ljava/lang/String;
    .restart local v5    # "collection":Landroid/net/Uri;
    .restart local v7    # "values":Landroid/content/ContentValues;
    :catchall_b
    move-exception v0

    move-object/from16 v9, p5

    move-object/from16 v16, v3

    move-object/from16 v17, v5

    move-object/from16 v18, v7

    move-object/from16 v3, p3

    move-object v5, v0

    .end local v2    # "connection":Ljava/lang/Object;
    .end local v3    # "coreUrl":Ljava/lang/String;
    .end local v4    # "resolver":Landroid/content/ContentResolver;
    .end local v5    # "collection":Landroid/net/Uri;
    .end local v7    # "values":Landroid/content/ContentValues;
    .end local v10    # "uri":Landroid/net/Uri;
    .end local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .end local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$packageName":Ljava/lang/String;
    :goto_6
    :try_start_12
    throw v5
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_c

    .restart local v2    # "connection":Ljava/lang/Object;
    .restart local v4    # "resolver":Landroid/content/ContentResolver;
    .restart local v10    # "uri":Landroid/net/Uri;
    .restart local v16    # "coreUrl":Ljava/lang/String;
    .restart local v17    # "collection":Landroid/net/Uri;
    .restart local v18    # "values":Landroid/content/ContentValues;
    .restart local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .restart local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$packageName":Ljava/lang/String;
    :catchall_c
    move-exception v0

    move-object v6, v0

    :try_start_13
    invoke-static {v8, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "connection":Ljava/lang/Object;
    .end local v4    # "resolver":Landroid/content/ContentResolver;
    .end local v10    # "uri":Landroid/net/Uri;
    .end local v16    # "coreUrl":Ljava/lang/String;
    .end local v17    # "collection":Landroid/net/Uri;
    .end local v18    # "values":Landroid/content/ContentValues;
    .end local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .end local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$packageName":Ljava/lang/String;
    throw v6

    .restart local v2    # "connection":Ljava/lang/Object;
    .restart local v3    # "coreUrl":Ljava/lang/String;
    .restart local v4    # "resolver":Landroid/content/ContentResolver;
    .restart local v5    # "collection":Landroid/net/Uri;
    .restart local v7    # "values":Landroid/content/ContentValues;
    .restart local v10    # "uri":Landroid/net/Uri;
    .restart local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .restart local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$packageName":Ljava/lang/String;
    :cond_7
    move-object/from16 v9, p5

    move-object/from16 v16, v3

    move-object/from16 v17, v5

    move-object/from16 v18, v7

    move-object/from16 v3, p3

    .end local v3    # "coreUrl":Ljava/lang/String;
    .end local v5    # "collection":Landroid/net/Uri;
    .end local v7    # "values":Landroid/content/ContentValues;
    .restart local v16    # "coreUrl":Ljava/lang/String;
    .restart local v17    # "collection":Landroid/net/Uri;
    .restart local v18    # "values":Landroid/content/ContentValues;
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 84
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Could not write the "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v2    # "connection":Ljava/lang/Object;
    .end local v4    # "resolver":Landroid/content/ContentResolver;
    .end local v10    # "uri":Landroid/net/Uri;
    .end local v16    # "coreUrl":Ljava/lang/String;
    .end local v17    # "collection":Landroid/net/Uri;
    .end local v18    # "values":Landroid/content/ContentValues;
    .end local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .end local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$packageName":Ljava/lang/String;
    throw v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_d

    .line 88
    .restart local v2    # "connection":Ljava/lang/Object;
    .restart local v4    # "resolver":Landroid/content/ContentResolver;
    .restart local v10    # "uri":Landroid/net/Uri;
    .restart local v16    # "coreUrl":Ljava/lang/String;
    .restart local v17    # "collection":Landroid/net/Uri;
    .restart local v18    # "values":Landroid/content/ContentValues;
    .restart local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .restart local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$packageName":Ljava/lang/String;
    :catchall_d
    move-exception v0

    goto :goto_7

    .end local v16    # "coreUrl":Ljava/lang/String;
    .end local v17    # "collection":Landroid/net/Uri;
    .end local v18    # "values":Landroid/content/ContentValues;
    .restart local v3    # "coreUrl":Ljava/lang/String;
    .restart local v5    # "collection":Landroid/net/Uri;
    .restart local v7    # "values":Landroid/content/ContentValues;
    :catchall_e
    move-exception v0

    move-object/from16 v9, p5

    move-object/from16 v16, v3

    move-object/from16 v17, v5

    move-object/from16 v18, v7

    move-object/from16 v3, p3

    .line 89
    .end local v3    # "coreUrl":Ljava/lang/String;
    .end local v5    # "collection":Landroid/net/Uri;
    .end local v7    # "values":Landroid/content/ContentValues;
    .local v0, "error":Ljava/lang/Throwable;
    .restart local v16    # "coreUrl":Ljava/lang/String;
    .restart local v17    # "collection":Landroid/net/Uri;
    .restart local v18    # "values":Landroid/content/ContentValues;
    :goto_7
    const/4 v5, 0x0

    :try_start_14
    invoke-virtual {v4, v10, v5, v5}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 90
    nop

    .end local v2    # "connection":Ljava/lang/Object;
    .end local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .end local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$packageName":Ljava/lang/String;
    throw v0

    .line 75
    .end local v0    # "error":Ljava/lang/Throwable;
    .end local v10    # "uri":Landroid/net/Uri;
    .end local v16    # "coreUrl":Ljava/lang/String;
    .end local v17    # "collection":Landroid/net/Uri;
    .end local v18    # "values":Landroid/content/ContentValues;
    .restart local v2    # "connection":Ljava/lang/Object;
    .restart local v3    # "coreUrl":Ljava/lang/String;
    .restart local v5    # "collection":Landroid/net/Uri;
    .restart local v7    # "values":Landroid/content/ContentValues;
    .restart local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .restart local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$packageName":Ljava/lang/String;
    :cond_8
    move-object/from16 v9, p5

    move-object/from16 v16, v3

    move-object/from16 v17, v5

    move-object/from16 v18, v7

    move-object/from16 v3, p3

    .end local v3    # "coreUrl":Ljava/lang/String;
    .end local v5    # "collection":Landroid/net/Uri;
    .end local v7    # "values":Landroid/content/ContentValues;
    .restart local v16    # "coreUrl":Ljava/lang/String;
    .restart local v17    # "collection":Landroid/net/Uri;
    .restart local v18    # "values":Landroid/content/ContentValues;
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Could not create the "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v2    # "connection":Ljava/lang/Object;
    .end local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .end local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$packageName":Ljava/lang/String;
    throw v0

    .line 61
    .end local v4    # "resolver":Landroid/content/ContentResolver;
    .end local v16    # "coreUrl":Ljava/lang/String;
    .end local v17    # "collection":Landroid/net/Uri;
    .end local v18    # "values":Landroid/content/ContentValues;
    .restart local v2    # "connection":Ljava/lang/Object;
    .restart local v3    # "coreUrl":Ljava/lang/String;
    .restart local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .restart local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$packageName":Ljava/lang/String;
    :cond_9
    move-object/from16 v9, p5

    move-object/from16 v16, v3

    move-object/from16 v3, p3

    .end local v3    # "coreUrl":Ljava/lang/String;
    .restart local v16    # "coreUrl":Ljava/lang/String;
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->getDisplayName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " download returned HTTP "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v2    # "connection":Ljava/lang/Object;
    .end local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .end local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p5    # "$packageName":Ljava/lang/String;
    throw v0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_f

    .line 98
    .end local v16    # "coreUrl":Ljava/lang/String;
    .restart local v2    # "connection":Ljava/lang/Object;
    .restart local p0    # "$progress":Lkotlin/jvm/functions/Function1;
    .restart local p1    # "$core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$complete":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "$packageName":Ljava/lang/String;
    :catchall_f
    move-exception v0

    goto :goto_8

    :catchall_10
    move-exception v0

    move-object/from16 v3, p3

    move-object/from16 v9, p5

    .line 99
    .restart local v0    # "error":Ljava/lang/Throwable;
    :goto_8
    :try_start_15
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_a

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->getDisplayName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " core installation failed"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_12

    :cond_a
    move-object/from16 v5, p4

    :try_start_16
    invoke-interface {v5, v4}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_11

    .line 101
    nop

    .end local v0    # "error":Ljava/lang/Throwable;
    move-object v0, v2

    check-cast v0, Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 102
    :cond_b
    nop

    .line 103
    :goto_9
    return-void

    .line 101
    :catchall_11
    move-exception v0

    goto :goto_a

    :catchall_12
    move-exception v0

    move-object/from16 v5, p4

    :goto_a
    move-object v4, v2

    check-cast v4, Ljava/net/HttpURLConnection;

    if-eqz v4, :cond_c

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_c
    throw v0
.end method


# virtual methods
.method public final coreForSystem(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .locals 1
    .param p1, "systemId"    # Ljava/lang/String;

    const-string v0, "systemId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "playstation_2"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :not_ps2

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->LRPS2:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    return-object v0

    :not_ps2
    const-string v0, "nes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :not_nes

    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->MESEN:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    return-object v0

    :not_nes
    .line 23
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    :goto_0
    goto :goto_1

    :sswitch_0
    const-string v0, "game_boy_advance"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 25
    :cond_1
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->MGBA:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    goto :goto_2

    .line 23
    :sswitch_1
    const-string v0, "playstation"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 26
    :cond_2
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->SWANSTATION:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    goto :goto_2

    .line 23
    :sswitch_2
    const-string v0, "game_boy"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 24
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->GAMBATTE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    goto :goto_2

    .line 27
    :goto_1
    const/4 v0, 0x0

    .line 28
    :goto_2
    return-object v0

    :sswitch_data_0
    .sparse-switch
        -0x696e5001 -> :sswitch_2
        0x9523380 -> :sswitch_1
        0x36ba9042 -> :sswitch_0
    .end sparse-switch
.end method

.method public final downloadAndSideload(Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "core"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .param p4, "progress"    # Lkotlin/jvm/functions/Function1;
    .param p5, "complete"    # Lkotlin/jvm/functions/Function1;
    .param p6, "failed"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/content/Intent;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "core"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "progress"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "complete"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "failed"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    new-instance v0, Ljava/lang/Thread;

    .line 103
    new-instance v8, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$$ExternalSyntheticLambda0;

    move-object v1, v8

    move-object v2, p4

    move-object v3, p3

    move-object v4, p1

    move-object v5, p5

    move-object v6, p6

    move-object v7, p2

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function1;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V

    .line 50
    invoke-direct {v0, v8}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 103
    nop

    .line 107
    .local v0, "$this$downloadAndSideload_u24lambda_u249":Ljava/lang/Thread;
    const/4 v1, 0x0

    .line 103
    .local v1, "$i$a$-apply-RetroArchCoreInstaller$downloadAndSideload$2":I
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->getId()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-core-installer"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 104
    .end local v0    # "$this$downloadAndSideload_u24lambda_u249":Ljava/lang/Thread;
    .end local v1    # "$i$a$-apply-RetroArchCoreInstaller$downloadAndSideload$2":I
    return-void
.end method

.method public final markInstalled(Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "core"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "core"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;

    .line 107
    .local v1, "$this$markInstalled_u24lambda_u241":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;
    const/4 v2, 0x0

    .line 37
    .local v2, "$i$a$-runCatching-RetroArchCoreInstaller$markInstalled$stamp$1":I
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, p2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    iget-wide v3, v3, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    .end local v1    # "$this$markInstalled_u24lambda_u241":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;
    .end local v2    # "$i$a$-runCatching-RetroArchCoreInstaller$markInstalled$stamp$1":I
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_0
    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v1, v2

    :cond_0
    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    .line 38
    .local v1, "stamp":J
    const-string v3, "retroarch_core_install"

    invoke-virtual {p1, v3, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 39
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->getId()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 40
    return-void
.end method

.method public final needsInstall(Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;)Z
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "core"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "core"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;

    .line 107
    .local v1, "$this$needsInstall_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;
    const/4 v2, 0x0

    .line 31
    .local v2, "$i$a$-runCatching-RetroArchCoreInstaller$needsInstall$stamp$1":I
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, p2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    iget-wide v3, v3, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    .end local v1    # "$this$needsInstall_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;
    .end local v2    # "$i$a$-runCatching-RetroArchCoreInstaller$needsInstall$stamp$1":I
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_0
    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v1, v2

    :cond_0
    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    .line 32
    .local v1, "stamp":J
    const-string v3, "retroarch_core_install"

    invoke-virtual {p1, v3, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 33
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->getId()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-wide/16 v5, -0x1

    invoke-interface {v3, v4, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 32
    cmp-long v3, v3, v1

    if-eqz v3, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method


.method public final coreForGame(Lcom/chimeragaming/pixelnavigator/GameProfile;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    .locals 2

    if-eqz p1, :missing_game

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "dragon_quest_v_ps2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :pcee2_game

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/JakGameSupport;->isGameId(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :system_core

    :pcee2_game
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->PCEE2:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    return-object v0

    :system_core
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getSystemId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;->coreForSystem(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    move-result-object v0

    return-object v0

    :missing_game
    const/4 v0, 0x0

    return-object v0
.end method
