.class public final Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity;
.super Landroid/app/Activity;
.source "DebugLogExportActivity.java"


# static fields
.field private static final CREATE_LOG:I = 0x1

.field private static final DISK:Ljava/util/concurrent/Executor;

.field static final EXTRA_NAME:Ljava/lang/String; = "name"

.field static final EXTRA_TEXT:Ljava/lang/String; = "text"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity;->DISK:Ljava/util/concurrent/Executor;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private result(Ljava/lang/String;)V
    .locals 1

    .line 61
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 62
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity;->finish()V

    .line 63
    return-void
.end method


# virtual methods
.method synthetic lambda$onActivityResult$0$com-chimeragaming-pixelnavigator-ui-DebugLogExportActivity(Ljava/lang/String;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity;->result(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onActivityResult$1$com-chimeragaming-pixelnavigator-ui-DebugLogExportActivity(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 2

    .line 47
    :try_start_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "wt"

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 48
    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 49
    :try_start_1
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 50
    const-string p2, "Debug log saved."
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 51
    if-eqz p1, :cond_0

    :try_start_2
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_0

    .line 54
    :cond_0
    goto :goto_2

    .line 48
    :cond_1
    :try_start_3
    new-instance p2, Ljava/io/IOException;

    const-string v0, "Debug log is unavailable"

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 47
    :catchall_0
    move-exception p2

    if-eqz p1, :cond_2

    :try_start_4
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_5
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw p2
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_0

    .line 51
    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    goto :goto_1

    :catch_2
    move-exception p1

    .line 52
    :goto_1
    const-string p2, "Debug log export"

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->failure(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 53
    const-string p2, "Could not save the debug log. Choose another folder and try again."

    .line 55
    :goto_2
    nop

    .line 56
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 57
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 37
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 38
    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    return-void

    .line 39
    :cond_0
    const/4 p1, -0x1

    if-ne p2, p1, :cond_2

    if-eqz p3, :cond_2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 43
    :cond_1
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 44
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity;->getIntent()Landroid/content/Intent;

    move-result-object p2

    const-string p3, "text"

    invoke-virtual {p2, p3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 45
    sget-object p3, Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity;->DISK:Ljava/util/concurrent/Executor;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-interface {p3, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 58
    return-void

    .line 40
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity;->finish()V

    .line 41
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 23
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 24
    if-eqz p1, :cond_0

    return-void

    .line 26
    :cond_0
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "android.intent.category.OPENABLE"

    .line 27
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "text/plain"

    .line 28
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "android.intent.extra.TITLE"

    .line 29
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "name"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 26
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    goto :goto_0

    .line 30
    :catch_0
    move-exception p1

    .line 31
    const-string v0, "Debug log file picker"

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->failure(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 32
    const-string p1, "No file picker is available to save the debug log."

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogExportActivity;->result(Ljava/lang/String;)V

    .line 34
    :goto_0
    return-void
.end method
