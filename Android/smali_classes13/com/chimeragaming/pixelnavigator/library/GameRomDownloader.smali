.class public final Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;
.super Ljava/lang/Object;
.source "GameRomDownloader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;,
        Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGameRomDownloader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GameRomDownloader.kt\ncom/chimeragaming/pixelnavigator/library/GameRomDownloader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,177:1\n169#1,6:179\n169#1,6:185\n1#2:178\n*S KotlinDebug\n*F\n+ 1 GameRomDownloader.kt\ncom/chimeragaming/pixelnavigator/library/GameRomDownloader\n*L\n102#1:179,6\n104#1:185,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000Z\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0003\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0002\u001e\u001fB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003JX\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0018\u0010\r\u001a\u0014\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u00100\u000e2\u0012\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00100\u00122\u0012\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00100\u0012J\u0010\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0005H\u0002J\u0010\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u0005H\u0002J\u0019\u0010\u001a\u001a\u00020\u001b\"\n\u0008\u0000\u0010\u001c\u0018\u0001*\u00020\u001d*\u00020\u001dH\u0082\u0008R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006 "
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;",
        "",
        "<init>",
        "()V",
        "CATALOG_ROOT",
        "",
        "DOWNLOAD_UNAVAILABLE_MESSAGE",
        "download",
        "Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;",
        "context",
        "Landroid/content/Context;",
        "game",
        "Lcom/chimeragaming/pixelnavigator/GameProfile;",
        "progress",
        "Lkotlin/Function2;",
        "",
        "",
        "complete",
        "Lkotlin/Function1;",
        "failed",
        "resolveSource",
        "Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;",
        "sourceUrl",
        "decodeUrlBase64",
        "",
        "value",
        "causedBy",
        "",
        "T",
        "",
        "DownloadTask",
        "DownloadSource",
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
.field public static final CATALOG_ROOT:Ljava/lang/String; = "https://mega.nz/folder/pgYxxaqA#ure-cLNPXDAZ7MsDyNavww"

.field public static final DOWNLOAD_UNAVAILABLE_MESSAGE:Ljava/lang/String; = "This game may not have been added to downloads yet, or PixelNavigator may be out of date. Check for an app update and try again."

.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;


# direct methods
.method public static synthetic $r8$lambda$-0YfHY0DAUiWnA1WsKZbK9fwvfw(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/internal/Ref$LongRef;J)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;->download$lambda$11$lambda$7$lambda$6$lambda$4(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/internal/Ref$LongRef;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$8JDa-n1q9wHnvvzpRoxRVVUR8M8(Lcom/chimeragaming/pixelnavigator/GameProfile;Landroid/os/Handler;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;->download$lambda$11(Lcom/chimeragaming/pixelnavigator/GameProfile;Landroid/os/Handler;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static synthetic $r8$lambda$k5eOoiPvcTveW3vALpS698a3A-s(Lkotlin/jvm/functions/Function1;)V
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;->download$lambda$11$lambda$0(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nB4yBdEVGsclM4R4gFxWloa-dsc(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;->download$lambda$11$lambda$10(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xP_XjsICzQofjxx3L0IFBB_6uN4(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;->download$lambda$11$lambda$8(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final synthetic causedBy(Ljava/lang/Throwable;)Z
    .locals 4
    .param p1, "$this$causedBy"    # Ljava/lang/Throwable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Throwable;",
            ">(",
            "Ljava/lang/Throwable;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x0

    .line 169
    .local v0, "$i$f$causedBy":I
    move-object v1, p1

    .line 170
    .local v1, "current":Ljava/lang/Throwable;
    :goto_0
    if-eqz v1, :cond_1

    .line 171
    const/4 v2, 0x3

    const-string v3, "T"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->reifiedOperationMarker(ILjava/lang/String;)V

    instance-of v2, v1, Ljava/lang/Throwable;

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    return v2

    .line 172
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    goto :goto_0

    .line 174
    :cond_1
    const/4 v2, 0x0

    return v2
.end method

.method private final decodeUrlBase64(Ljava/lang/String;)[B
    .locals 3
    .param p1, "value"    # Ljava/lang/String;

    .line 164
    const-string v0, "="

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    rem-int/lit8 v1, v1, 0x4

    rsub-int/lit8 v1, v1, 0x4

    rem-int/lit8 v1, v1, 0x4

    invoke-static {v0, v1}, Lkotlin/text/StringsKt;->repeat(Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 165
    .local v0, "padded":Ljava/lang/String;
    const/16 v1, 0xa

    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    const-string v2, "decode(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1
.end method

.method private static final download$lambda$11(Lcom/chimeragaming/pixelnavigator/GameProfile;Landroid/os/Handler;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;)V
    .locals 28
    .param p0, "$game"    # Lcom/chimeragaming/pixelnavigator/GameProfile;
    .param p1, "$main"    # Landroid/os/Handler;
    .param p2, "$context"    # Landroid/content/Context;
    .param p3, "$failed"    # Lkotlin/jvm/functions/Function1;
    .param p4, "$task"    # Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .param p5, "$progress"    # Lkotlin/jvm/functions/Function2;
    .param p6, "$complete"    # Lkotlin/jvm/functions/Function1;

    .line 44
    move-object/from16 v1, p1

    move-object/from16 v2, p3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getRomDownloadUrl()Ljava/lang/String;

    move-result-object v3

    .line 45
    .local v3, "sourceUrl":Ljava/lang/String;
    if-nez v3, :cond_0

    .line 46
    new-instance v0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$$ExternalSyntheticLambda0;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 47
    return-void

    .line 49
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "rom_downloads"

    invoke-direct {v0, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v4, v0

    .line 178
    .local v4, "$this$download_u24lambda_u2411_u24lambda_u241":Ljava/io/File;
    const/4 v5, 0x0

    .line 49
    .local v5, "$i$a$-apply-GameRomDownloader$download$1$folder$1":I
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 50
    .end local v5    # "$i$a$-apply-GameRomDownloader$download$1$folder$1":I
    .local v4, "folder":Ljava/io/File;
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getSystemId()Ljava/lang/String;

    move-result-object v0

    const-string v5, "nes"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :not_nes_extension

    const-string v0, "nes"

    goto :goto_2

    :not_nes_extension
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getSystemId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_0

    :cond_1
    :goto_0
    goto :goto_1

    :sswitch_0
    const-string v5, "game_boy_advance"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 52
    :cond_2
    const-string v0, "gba"

    goto :goto_2

    .line 50
    :sswitch_1
    const-string v5, "playstation"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 53
    :cond_3
    const-string v0, "chd"

    goto :goto_2

    .line 50
    :sswitch_2
    const-string v5, "game_boy"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 51
    const-string v0, "gbc"

    goto :goto_2

    .line 54
    :goto_1
    const-string v0, "rom"

    .line 50
    :goto_2
    move-object v5, v0

    .line 56
    .local v5, "extension":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getRomDownloadFileName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "."

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_4
    check-cast v0, Ljava/lang/CharSequence;

    .line 57
    new-instance v6, Lkotlin/text/Regex;

    const-string v7, "[\\/:*?\"<>|]"

    invoke-direct {v6, v7}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v7, "_"

    invoke-virtual {v6, v0, v7}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 56
    move-object v6, v0

    .line 58
    .local v6, "safeName":Ljava/lang/String;
    new-instance v0, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ".part"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v7, v0

    .line 59
    .local v7, "partial":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v8, v0

    .line 60
    .local v8, "downloadedFile":Ljava/io/File;
    const/4 v9, 0x0

    .line 61
    .local v9, "connection":Ljava/net/HttpURLConnection;
    nop

    .line 62
    const/4 v11, 0x1

    :try_start_0
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 63
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 64
    sget-object v0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;->resolveSource(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;

    move-result-object v0

    move-object v13, v0

    .line 65
    .local v13, "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    new-instance v0, Ljava/net/URL;

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->getDownloadUrl()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v0, v14}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    const-string v14, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v0, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/net/HttpURLConnection;

    move-object v14, v0

    .local v14, "$this$download_u24lambda_u2411_u24lambda_u242":Ljava/net/HttpURLConnection;
    const/4 v15, 0x0

    .line 66
    .local v15, "$i$a$-apply-GameRomDownloader$download$1$2":I
    invoke-virtual {v14, v11}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 67
    const/16 v11, 0x4e20

    invoke-virtual {v14, v11}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 68
    const v11, 0x15f90

    invoke-virtual {v14, v11}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 69
    const-string v11, "Accept"

    const-string v10, "application/octet-stream"

    invoke-virtual {v14, v11, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    const-string v10, "User-Agent"

    const-string v11, "PixelNavigator-Android"

    invoke-virtual {v14, v10, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    nop

    .line 65
    .end local v14    # "$this$download_u24lambda_u2411_u24lambda_u242":Ljava/net/HttpURLConnection;
    .end local v15    # "$i$a$-apply-GameRomDownloader$download$1$2":I
    move-object v9, v0

    .line 72
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v10, 0xc8

    if-gt v10, v0, :cond_5

    const/16 v10, 0x12c

    if-ge v0, v10, :cond_5

    const/4 v0, 0x1

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    :goto_3
    if-eqz v0, :cond_15

    .line 73
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->getSize()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->longValue()J

    move-result-wide v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_15

    .line 178
    .local v10, "it":J
    const/4 v14, 0x0

    .line 73
    .local v14, "$i$a$-takeIf-GameRomDownloader$download$1$total$1":I
    const-wide/16 v17, 0x0

    cmp-long v15, v10, v17

    if-lez v15, :cond_6

    const/4 v10, 0x1

    goto :goto_4

    :cond_6
    const/4 v10, 0x0

    .end local v10    # "it":J
    .end local v14    # "$i$a$-takeIf-GameRomDownloader$download$1$total$1":I
    :goto_4
    if-eqz v10, :cond_7

    goto :goto_5

    :cond_7
    const/4 v0, 0x0

    :goto_5
    if-eqz v0, :cond_8

    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_6

    .line 96
    .end local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    :catchall_0
    move-exception v0

    move-object/from16 v23, v3

    move-object/from16 v24, v4

    move-object/from16 v25, v5

    move-object/from16 v26, v6

    move-object v4, v7

    const/4 v2, 0x0

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v3, p5

    goto/16 :goto_13

    .line 73
    .restart local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    :cond_8
    :try_start_2
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v10

    .line 74
    .local v10, "total":J
    :goto_6
    new-instance v0, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    move-object v14, v0

    .line 75
    .local v14, "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_15

    :try_start_3
    move-object v0, v15

    check-cast v0, Ljava/io/InputStream;

    move-object/from16 v19, v0

    .local v19, "input":Ljava/io/InputStream;
    const/16 v20, 0x0

    .line 76
    .local v20, "$i$a$-use-GameRomDownloader$download$1$3":I
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v12, v0

    check-cast v12, Ljava/io/Closeable;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_12

    :try_start_4
    move-object v0, v12

    check-cast v0, Ljava/io/FileOutputStream;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_f

    .local v0, "output":Ljava/io/FileOutputStream;
    const/16 v22, 0x0

    .line 77
    .local v22, "$i$a$-use-GameRomDownloader$download$1$3$1":I
    move-object/from16 v23, v3

    .end local v3    # "sourceUrl":Ljava/lang/String;
    .local v23, "sourceUrl":Ljava/lang/String;
    const/high16 v3, 0x10000

    :try_start_5
    new-array v3, v3, [B

    .line 78
    .local v3, "buffer":[B
    :goto_7
    nop

    .line 79
    invoke-virtual/range {p4 .. p4}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;->getCancelled$app_debug()Z

    move-result v24
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_e

    if-nez v24, :cond_14

    .line 80
    move-object/from16 v24, v4

    move-object/from16 v4, v19

    .end local v19    # "input":Ljava/io/InputStream;
    .local v4, "input":Ljava/io/InputStream;
    .local v24, "folder":Ljava/io/File;
    :try_start_6
    invoke-virtual {v4, v3}, Ljava/io/InputStream;->read([B)I

    move-result v19
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_c

    move/from16 v25, v19

    .line 81
    .local v25, "count":I
    move-object/from16 v19, v4

    move/from16 v4, v25

    .end local v25    # "count":I
    .local v4, "count":I
    .restart local v19    # "input":Ljava/io/InputStream;
    if-ltz v4, :cond_d

    .line 82
    move-object/from16 v25, v5

    .end local v5    # "extension":Ljava/lang/String;
    .local v25, "extension":Ljava/lang/String;
    :try_start_7
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->getCipher()Ljavax/crypto/Cipher;

    move-result-object v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    if-eqz v5, :cond_9

    move-object/from16 v26, v6

    const/4 v6, 0x0

    .end local v6    # "safeName":Ljava/lang/String;
    .local v26, "safeName":Ljava/lang/String;
    :try_start_8
    invoke-virtual {v5, v3, v6, v4}, Ljavax/crypto/Cipher;->update([BII)[B

    move-result-object v5

    goto :goto_8

    .line 76
    .end local v0    # "output":Ljava/io/FileOutputStream;
    .end local v3    # "buffer":[B
    .end local v4    # "count":I
    .end local v22    # "$i$a$-use-GameRomDownloader$download$1$3$1":I
    :catchall_1
    move-exception v0

    move-object/from16 v6, p0

    move-object/from16 v3, p5

    move-object v5, v0

    move-object v4, v7

    const/4 v2, 0x0

    move-object/from16 v7, p2

    goto/16 :goto_11

    .line 82
    .end local v26    # "safeName":Ljava/lang/String;
    .restart local v0    # "output":Ljava/io/FileOutputStream;
    .restart local v3    # "buffer":[B
    .restart local v4    # "count":I
    .restart local v6    # "safeName":Ljava/lang/String;
    .restart local v22    # "$i$a$-use-GameRomDownloader$download$1$3$1":I
    :cond_9
    move-object/from16 v26, v6

    .end local v6    # "safeName":Ljava/lang/String;
    .restart local v26    # "safeName":Ljava/lang/String;
    const/4 v5, 0x0

    .line 83
    .local v5, "bytes":[B
    :goto_8
    if-eqz v5, :cond_b

    array-length v6, v5

    if-nez v6, :cond_a

    const/4 v6, 0x1

    goto :goto_9

    :cond_a
    const/4 v6, 0x0

    :goto_9
    if-nez v6, :cond_b

    invoke-virtual {v0, v5}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    const/4 v6, 0x0

    goto :goto_a

    .line 84
    :cond_b
    :try_start_9
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->getCipher()Ljavax/crypto/Cipher;

    move-result-object v6
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    if-nez v6, :cond_c

    const/4 v6, 0x0

    :try_start_a
    invoke-virtual {v0, v3, v6, v4}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    goto :goto_a

    :cond_c
    const/4 v6, 0x0

    .line 85
    :goto_a
    move-object/from16 v21, v7

    .end local v7    # "partial":Ljava/io/File;
    .local v21, "partial":Ljava/io/File;
    :try_start_b
    iget-wide v6, v14, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    move-object/from16 v27, v3

    .end local v3    # "buffer":[B
    .local v27, "buffer":[B
    int-to-long v2, v4

    add-long/2addr v6, v2

    iput-wide v6, v14, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 86
    new-instance v2, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$$ExternalSyntheticLambda1;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    move-object/from16 v3, p5

    :try_start_c
    invoke-direct {v2, v3, v14, v10, v11}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$$ExternalSyntheticLambda1;-><init>(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/internal/Ref$LongRef;J)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    move-object/from16 v2, p3

    move-object/from16 v7, v21

    move-object/from16 v4, v24

    move-object/from16 v5, v25

    move-object/from16 v6, v26

    move-object/from16 v3, v27

    goto :goto_7

    .line 76
    .end local v0    # "output":Ljava/io/FileOutputStream;
    .end local v4    # "count":I
    .end local v5    # "bytes":[B
    .end local v22    # "$i$a$-use-GameRomDownloader$download$1$3$1":I
    .end local v27    # "buffer":[B
    :catchall_2
    move-exception v0

    move-object/from16 v3, p5

    goto :goto_d

    .end local v21    # "partial":Ljava/io/File;
    .restart local v7    # "partial":Ljava/io/File;
    :catchall_3
    move-exception v0

    move-object/from16 v3, p5

    move-object/from16 v21, v7

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object v5, v0

    move-object/from16 v4, v21

    const/4 v2, 0x0

    .end local v7    # "partial":Ljava/io/File;
    .restart local v21    # "partial":Ljava/io/File;
    goto/16 :goto_11

    .end local v21    # "partial":Ljava/io/File;
    .end local v26    # "safeName":Ljava/lang/String;
    .restart local v6    # "safeName":Ljava/lang/String;
    .restart local v7    # "partial":Ljava/io/File;
    :catchall_4
    move-exception v0

    move-object/from16 v3, p5

    move-object/from16 v26, v6

    move-object/from16 v21, v7

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object v5, v0

    move-object/from16 v4, v21

    const/4 v2, 0x0

    .end local v6    # "safeName":Ljava/lang/String;
    .end local v7    # "partial":Ljava/io/File;
    .restart local v21    # "partial":Ljava/io/File;
    .restart local v26    # "safeName":Ljava/lang/String;
    goto/16 :goto_11

    .line 81
    .end local v21    # "partial":Ljava/io/File;
    .end local v25    # "extension":Ljava/lang/String;
    .end local v26    # "safeName":Ljava/lang/String;
    .restart local v0    # "output":Ljava/io/FileOutputStream;
    .restart local v3    # "buffer":[B
    .restart local v4    # "count":I
    .local v5, "extension":Ljava/lang/String;
    .restart local v6    # "safeName":Ljava/lang/String;
    .restart local v7    # "partial":Ljava/io/File;
    .restart local v22    # "$i$a$-use-GameRomDownloader$download$1$3$1":I
    :cond_d
    move-object/from16 v27, v3

    move-object/from16 v25, v5

    move-object/from16 v26, v6

    move-object/from16 v21, v7

    move-object/from16 v3, p5

    .line 88
    .end local v3    # "buffer":[B
    .end local v4    # "count":I
    .end local v5    # "extension":Ljava/lang/String;
    .end local v6    # "safeName":Ljava/lang/String;
    .end local v7    # "partial":Ljava/io/File;
    .restart local v21    # "partial":Ljava/io/File;
    .restart local v25    # "extension":Ljava/lang/String;
    .restart local v26    # "safeName":Ljava/lang/String;
    .restart local v27    # "buffer":[B
    :try_start_d
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;->getCipher()Ljavax/crypto/Cipher;

    move-result-object v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_b

    if-eqz v2, :cond_10

    :try_start_e
    invoke-virtual {v2}, Ljavax/crypto/Cipher;->doFinal()[B

    move-result-object v2

    if-eqz v2, :cond_10

    move-object v4, v2

    .line 178
    .local v4, "it":[B
    const/4 v5, 0x0

    .line 88
    .local v5, "$i$a$-takeIf-GameRomDownloader$download$1$3$1$2":I
    array-length v6, v4

    if-nez v6, :cond_e

    const/4 v6, 0x1

    goto :goto_b

    :cond_e
    const/4 v6, 0x0

    .end local v4    # "it":[B
    .end local v5    # "$i$a$-takeIf-GameRomDownloader$download$1$3$1$2":I
    :goto_b
    if-nez v6, :cond_f

    goto :goto_c

    :cond_f
    const/4 v2, 0x0

    :goto_c
    if-eqz v2, :cond_10

    .line 178
    .local v2, "p0":[B
    const/4 v4, 0x0

    .local v4, "$i$a$-let-GameRomDownloader$download$1$3$1$3":I
    const/4 v5, 0x0

    .line 88
    .local v5, "$i$f$download$lambda$11$lambda$7$lambda$6$stub_for_inlining":I
    invoke-virtual {v0, v2}, Ljava/io/FileOutputStream;->write([B)V

    .end local v2    # "p0":[B
    .end local v4    # "$i$a$-let-GameRomDownloader$download$1$3$1$3":I
    .end local v5    # "$i$f$download$lambda$11$lambda$7$lambda$6$stub_for_inlining":I
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    goto :goto_e

    .line 76
    .end local v0    # "output":Ljava/io/FileOutputStream;
    .end local v22    # "$i$a$-use-GameRomDownloader$download$1$3$1":I
    .end local v27    # "buffer":[B
    :catchall_5
    move-exception v0

    :goto_d
    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object v5, v0

    move-object/from16 v4, v21

    const/4 v2, 0x0

    goto/16 :goto_11

    :cond_10
    :goto_e
    const/4 v2, 0x0

    :try_start_f
    invoke-static {v12, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    .line 89
    nop

    .line 75
    .end local v19    # "input":Ljava/io/InputStream;
    .end local v20    # "$i$a$-use-GameRomDownloader$download$1$3":I
    :try_start_10
    invoke-static {v15, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    .line 91
    cmp-long v0, v10, v17

    if-lez v0, :cond_12

    :try_start_11
    iget-wide v4, v14, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    cmp-long v0, v4, v10

    if-nez v0, :cond_11

    goto :goto_f

    :cond_11
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v4, "Downloaded size did not match the MEGA file"

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v8    # "downloadedFile":Ljava/io/File;
    .end local v9    # "connection":Ljava/net/HttpURLConnection;
    .end local v21    # "partial":Ljava/io/File;
    .end local v23    # "sourceUrl":Ljava/lang/String;
    .end local v24    # "folder":Ljava/io/File;
    .end local v25    # "extension":Ljava/lang/String;
    .end local v26    # "safeName":Ljava/lang/String;
    .end local p0    # "$game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    .line 96
    .end local v10    # "total":J
    .end local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .end local v14    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v8    # "downloadedFile":Ljava/io/File;
    .restart local v9    # "connection":Ljava/net/HttpURLConnection;
    .restart local v21    # "partial":Ljava/io/File;
    .restart local v23    # "sourceUrl":Ljava/lang/String;
    .restart local v24    # "folder":Ljava/io/File;
    .restart local v25    # "extension":Ljava/lang/String;
    .restart local v26    # "safeName":Ljava/lang/String;
    .restart local p0    # "$game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    :catchall_6
    move-exception v0

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v4, v21

    goto/16 :goto_13

    .line 92
    .restart local v10    # "total":J
    .restart local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .restart local v14    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    :cond_12
    :goto_f
    move-object/from16 v4, v21

    .end local v21    # "partial":Ljava/io/File;
    .local v4, "partial":Ljava/io/File;
    :try_start_12
    invoke-virtual {v4, v8}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 93
    sget-object v0, Lcom/chimeragaming/pixelnavigator/library/GameRomStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/GameRomStore;

    invoke-static {v8}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v5

    const-string v6, "fromFile(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    :try_start_13
    invoke-virtual {v0, v7, v6, v5}, Lcom/chimeragaming/pixelnavigator/library/GameRomStore;->importDownload-0E7RQCE(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;Landroid/net/Uri;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    check-cast v0, Ljava/lang/String;

    .line 94
    .local v0, "installedPath":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 95
    new-instance v5, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$$ExternalSyntheticLambda2;
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_7

    move-object/from16 v12, p6

    :try_start_14
    invoke-direct {v5, v12, v0}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$$ExternalSyntheticLambda2;-><init>(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_14

    .line 112
    .end local v0    # "installedPath":Ljava/lang/String;
    .end local v10    # "total":J
    .end local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .end local v14    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 113
    move-object/from16 v11, p3

    goto/16 :goto_1e

    .line 96
    :catchall_7
    move-exception v0

    goto :goto_10

    .line 92
    .restart local v10    # "total":J
    .restart local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .restart local v14    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    :cond_13
    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v12, p6

    :try_start_15
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v5, "Could not finalize the ROM download"

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v4    # "partial":Ljava/io/File;
    .end local v8    # "downloadedFile":Ljava/io/File;
    .end local v9    # "connection":Ljava/net/HttpURLConnection;
    .end local v23    # "sourceUrl":Ljava/lang/String;
    .end local v24    # "folder":Ljava/io/File;
    .end local v25    # "extension":Ljava/lang/String;
    .end local v26    # "safeName":Ljava/lang/String;
    .end local p0    # "$game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    throw v0
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_14

    .line 96
    .end local v10    # "total":J
    .end local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .end local v14    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v4    # "partial":Ljava/io/File;
    .restart local v8    # "downloadedFile":Ljava/io/File;
    .restart local v9    # "connection":Ljava/net/HttpURLConnection;
    .restart local v23    # "sourceUrl":Ljava/lang/String;
    .restart local v24    # "folder":Ljava/io/File;
    .restart local v25    # "extension":Ljava/lang/String;
    .restart local v26    # "safeName":Ljava/lang/String;
    .restart local p0    # "$game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    :catchall_8
    move-exception v0

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    :goto_10
    move-object/from16 v12, p6

    goto/16 :goto_13

    .end local v4    # "partial":Ljava/io/File;
    .restart local v21    # "partial":Ljava/io/File;
    :catchall_9
    move-exception v0

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v12, p6

    move-object/from16 v4, v21

    .end local v21    # "partial":Ljava/io/File;
    .restart local v4    # "partial":Ljava/io/File;
    goto/16 :goto_13

    .line 75
    .end local v4    # "partial":Ljava/io/File;
    .restart local v10    # "total":J
    .restart local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .restart local v14    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v21    # "partial":Ljava/io/File;
    :catchall_a
    move-exception v0

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v12, p6

    move-object/from16 v4, v21

    move-object v5, v0

    .end local v21    # "partial":Ljava/io/File;
    .restart local v4    # "partial":Ljava/io/File;
    goto/16 :goto_12

    .line 76
    .end local v4    # "partial":Ljava/io/File;
    .restart local v19    # "input":Ljava/io/InputStream;
    .restart local v20    # "$i$a$-use-GameRomDownloader$download$1$3":I
    .restart local v21    # "partial":Ljava/io/File;
    :catchall_b
    move-exception v0

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v4, v21

    const/4 v2, 0x0

    move-object v5, v0

    .end local v21    # "partial":Ljava/io/File;
    .restart local v4    # "partial":Ljava/io/File;
    goto/16 :goto_11

    .end local v19    # "input":Ljava/io/InputStream;
    .end local v25    # "extension":Ljava/lang/String;
    .end local v26    # "safeName":Ljava/lang/String;
    .local v4, "input":Ljava/io/InputStream;
    .local v5, "extension":Ljava/lang/String;
    .restart local v6    # "safeName":Ljava/lang/String;
    .restart local v7    # "partial":Ljava/io/File;
    :catchall_c
    move-exception v0

    move-object/from16 v3, p5

    move-object/from16 v19, v4

    move-object/from16 v25, v5

    move-object/from16 v26, v6

    move-object v4, v7

    const/4 v2, 0x0

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object v5, v0

    .end local v5    # "extension":Ljava/lang/String;
    .end local v6    # "safeName":Ljava/lang/String;
    .end local v7    # "partial":Ljava/io/File;
    .local v4, "partial":Ljava/io/File;
    .restart local v19    # "input":Ljava/io/InputStream;
    .restart local v25    # "extension":Ljava/lang/String;
    .restart local v26    # "safeName":Ljava/lang/String;
    goto :goto_11

    .line 79
    .end local v24    # "folder":Ljava/io/File;
    .end local v25    # "extension":Ljava/lang/String;
    .end local v26    # "safeName":Ljava/lang/String;
    .local v0, "output":Ljava/io/FileOutputStream;
    .restart local v3    # "buffer":[B
    .local v4, "folder":Ljava/io/File;
    .restart local v5    # "extension":Ljava/lang/String;
    .restart local v6    # "safeName":Ljava/lang/String;
    .restart local v7    # "partial":Ljava/io/File;
    .restart local v22    # "$i$a$-use-GameRomDownloader$download$1$3$1":I
    :cond_14
    move-object/from16 v27, v3

    move-object/from16 v24, v4

    move-object/from16 v25, v5

    move-object/from16 v26, v6

    move-object v4, v7

    const/4 v2, 0x0

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v3, p5

    .end local v3    # "buffer":[B
    .end local v5    # "extension":Ljava/lang/String;
    .end local v6    # "safeName":Ljava/lang/String;
    .end local v7    # "partial":Ljava/io/File;
    .local v4, "partial":Ljava/io/File;
    .restart local v24    # "folder":Ljava/io/File;
    .restart local v25    # "extension":Ljava/lang/String;
    .restart local v26    # "safeName":Ljava/lang/String;
    .restart local v27    # "buffer":[B
    :try_start_16
    new-instance v5, Ljava/util/concurrent/CancellationException;

    invoke-direct {v5}, Ljava/util/concurrent/CancellationException;-><init>()V

    .end local v4    # "partial":Ljava/io/File;
    .end local v8    # "downloadedFile":Ljava/io/File;
    .end local v9    # "connection":Ljava/net/HttpURLConnection;
    .end local v10    # "total":J
    .end local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .end local v14    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v19    # "input":Ljava/io/InputStream;
    .end local v20    # "$i$a$-use-GameRomDownloader$download$1$3":I
    .end local v23    # "sourceUrl":Ljava/lang/String;
    .end local v24    # "folder":Ljava/io/File;
    .end local v25    # "extension":Ljava/lang/String;
    .end local v26    # "safeName":Ljava/lang/String;
    .end local p0    # "$game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    throw v5
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_d

    .line 76
    .end local v0    # "output":Ljava/io/FileOutputStream;
    .end local v22    # "$i$a$-use-GameRomDownloader$download$1$3$1":I
    .end local v27    # "buffer":[B
    .restart local v4    # "partial":Ljava/io/File;
    .restart local v8    # "downloadedFile":Ljava/io/File;
    .restart local v9    # "connection":Ljava/net/HttpURLConnection;
    .restart local v10    # "total":J
    .restart local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .restart local v14    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v19    # "input":Ljava/io/InputStream;
    .restart local v20    # "$i$a$-use-GameRomDownloader$download$1$3":I
    .restart local v23    # "sourceUrl":Ljava/lang/String;
    .restart local v24    # "folder":Ljava/io/File;
    .restart local v25    # "extension":Ljava/lang/String;
    .restart local v26    # "safeName":Ljava/lang/String;
    .restart local p0    # "$game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    :catchall_d
    move-exception v0

    move-object v5, v0

    goto :goto_11

    .end local v24    # "folder":Ljava/io/File;
    .end local v25    # "extension":Ljava/lang/String;
    .end local v26    # "safeName":Ljava/lang/String;
    .local v4, "folder":Ljava/io/File;
    .restart local v5    # "extension":Ljava/lang/String;
    .restart local v6    # "safeName":Ljava/lang/String;
    .restart local v7    # "partial":Ljava/io/File;
    :catchall_e
    move-exception v0

    move-object/from16 v3, p5

    move-object/from16 v24, v4

    move-object/from16 v25, v5

    move-object/from16 v26, v6

    move-object v4, v7

    const/4 v2, 0x0

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object v5, v0

    .end local v5    # "extension":Ljava/lang/String;
    .end local v6    # "safeName":Ljava/lang/String;
    .end local v7    # "partial":Ljava/io/File;
    .local v4, "partial":Ljava/io/File;
    .restart local v24    # "folder":Ljava/io/File;
    .restart local v25    # "extension":Ljava/lang/String;
    .restart local v26    # "safeName":Ljava/lang/String;
    goto :goto_11

    .end local v23    # "sourceUrl":Ljava/lang/String;
    .end local v24    # "folder":Ljava/io/File;
    .end local v25    # "extension":Ljava/lang/String;
    .end local v26    # "safeName":Ljava/lang/String;
    .local v3, "sourceUrl":Ljava/lang/String;
    .local v4, "folder":Ljava/io/File;
    .restart local v5    # "extension":Ljava/lang/String;
    .restart local v6    # "safeName":Ljava/lang/String;
    .restart local v7    # "partial":Ljava/io/File;
    :catchall_f
    move-exception v0

    move-object/from16 v23, v3

    move-object/from16 v24, v4

    move-object/from16 v25, v5

    move-object/from16 v26, v6

    move-object v4, v7

    const/4 v2, 0x0

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v3, p5

    move-object v5, v0

    .end local v3    # "sourceUrl":Ljava/lang/String;
    .end local v4    # "folder":Ljava/io/File;
    .end local v5    # "extension":Ljava/lang/String;
    .end local v6    # "safeName":Ljava/lang/String;
    .end local v7    # "partial":Ljava/io/File;
    .end local v8    # "downloadedFile":Ljava/io/File;
    .end local v9    # "connection":Ljava/net/HttpURLConnection;
    .end local v10    # "total":J
    .end local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .end local v14    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v19    # "input":Ljava/io/InputStream;
    .end local v20    # "$i$a$-use-GameRomDownloader$download$1$3":I
    .end local p0    # "$game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    :goto_11
    :try_start_17
    throw v5
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_10

    .local v4, "partial":Ljava/io/File;
    .restart local v8    # "downloadedFile":Ljava/io/File;
    .restart local v9    # "connection":Ljava/net/HttpURLConnection;
    .restart local v10    # "total":J
    .restart local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .restart local v14    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v19    # "input":Ljava/io/InputStream;
    .restart local v20    # "$i$a$-use-GameRomDownloader$download$1$3":I
    .restart local v23    # "sourceUrl":Ljava/lang/String;
    .restart local v24    # "folder":Ljava/io/File;
    .restart local v25    # "extension":Ljava/lang/String;
    .restart local v26    # "safeName":Ljava/lang/String;
    .restart local p0    # "$game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    :catchall_10
    move-exception v0

    move-object/from16 v16, v0

    :try_start_18
    invoke-static {v12, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v4    # "partial":Ljava/io/File;
    .end local v8    # "downloadedFile":Ljava/io/File;
    .end local v9    # "connection":Ljava/net/HttpURLConnection;
    .end local v10    # "total":J
    .end local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .end local v14    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local v23    # "sourceUrl":Ljava/lang/String;
    .end local v24    # "folder":Ljava/io/File;
    .end local v25    # "extension":Ljava/lang/String;
    .end local v26    # "safeName":Ljava/lang/String;
    .end local p0    # "$game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    throw v16
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_11

    .line 75
    .end local v19    # "input":Ljava/io/InputStream;
    .end local v20    # "$i$a$-use-GameRomDownloader$download$1$3":I
    .restart local v4    # "partial":Ljava/io/File;
    .restart local v8    # "downloadedFile":Ljava/io/File;
    .restart local v9    # "connection":Ljava/net/HttpURLConnection;
    .restart local v10    # "total":J
    .restart local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .restart local v14    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v23    # "sourceUrl":Ljava/lang/String;
    .restart local v24    # "folder":Ljava/io/File;
    .restart local v25    # "extension":Ljava/lang/String;
    .restart local v26    # "safeName":Ljava/lang/String;
    .restart local p0    # "$game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    :catchall_11
    move-exception v0

    move-object v5, v0

    goto :goto_12

    .end local v23    # "sourceUrl":Ljava/lang/String;
    .end local v24    # "folder":Ljava/io/File;
    .end local v25    # "extension":Ljava/lang/String;
    .end local v26    # "safeName":Ljava/lang/String;
    .restart local v3    # "sourceUrl":Ljava/lang/String;
    .local v4, "folder":Ljava/io/File;
    .restart local v5    # "extension":Ljava/lang/String;
    .restart local v6    # "safeName":Ljava/lang/String;
    .restart local v7    # "partial":Ljava/io/File;
    :catchall_12
    move-exception v0

    move-object/from16 v23, v3

    move-object/from16 v24, v4

    move-object/from16 v25, v5

    move-object/from16 v26, v6

    move-object v4, v7

    const/4 v2, 0x0

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v3, p5

    move-object v5, v0

    .end local v3    # "sourceUrl":Ljava/lang/String;
    .end local v4    # "folder":Ljava/io/File;
    .end local v5    # "extension":Ljava/lang/String;
    .end local v6    # "safeName":Ljava/lang/String;
    .end local v7    # "partial":Ljava/io/File;
    .end local v8    # "downloadedFile":Ljava/io/File;
    .end local v9    # "connection":Ljava/net/HttpURLConnection;
    .end local v10    # "total":J
    .end local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .end local v14    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .end local p0    # "$game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    :goto_12
    :try_start_19
    throw v5
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_13

    .local v4, "partial":Ljava/io/File;
    .restart local v8    # "downloadedFile":Ljava/io/File;
    .restart local v9    # "connection":Ljava/net/HttpURLConnection;
    .restart local v10    # "total":J
    .restart local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .restart local v14    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v23    # "sourceUrl":Ljava/lang/String;
    .restart local v24    # "folder":Ljava/io/File;
    .restart local v25    # "extension":Ljava/lang/String;
    .restart local v26    # "safeName":Ljava/lang/String;
    .restart local p0    # "$game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    :catchall_13
    move-exception v0

    move-object v12, v0

    :try_start_1a
    invoke-static {v15, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v4    # "partial":Ljava/io/File;
    .end local v8    # "downloadedFile":Ljava/io/File;
    .end local v9    # "connection":Ljava/net/HttpURLConnection;
    .end local v23    # "sourceUrl":Ljava/lang/String;
    .end local v24    # "folder":Ljava/io/File;
    .end local v25    # "extension":Ljava/lang/String;
    .end local v26    # "safeName":Ljava/lang/String;
    .end local p0    # "$game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    throw v12

    .line 72
    .end local v10    # "total":J
    .end local v14    # "downloaded":Lkotlin/jvm/internal/Ref$LongRef;
    .restart local v3    # "sourceUrl":Ljava/lang/String;
    .local v4, "folder":Ljava/io/File;
    .restart local v5    # "extension":Ljava/lang/String;
    .restart local v6    # "safeName":Ljava/lang/String;
    .restart local v7    # "partial":Ljava/io/File;
    .restart local v8    # "downloadedFile":Ljava/io/File;
    .restart local v9    # "connection":Ljava/net/HttpURLConnection;
    .restart local p0    # "$game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    :cond_15
    move-object/from16 v23, v3

    move-object/from16 v24, v4

    move-object/from16 v25, v5

    move-object/from16 v26, v6

    move-object v4, v7

    const/4 v2, 0x0

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v3, p5

    .end local v3    # "sourceUrl":Ljava/lang/String;
    .end local v5    # "extension":Ljava/lang/String;
    .end local v6    # "safeName":Ljava/lang/String;
    .end local v7    # "partial":Ljava/io/File;
    .local v4, "partial":Ljava/io/File;
    .restart local v23    # "sourceUrl":Ljava/lang/String;
    .restart local v24    # "folder":Ljava/io/File;
    .restart local v25    # "extension":Ljava/lang/String;
    .restart local v26    # "safeName":Ljava/lang/String;
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Download returned HTTP "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v4    # "partial":Ljava/io/File;
    .end local v8    # "downloadedFile":Ljava/io/File;
    .end local v9    # "connection":Ljava/net/HttpURLConnection;
    .end local v23    # "sourceUrl":Ljava/lang/String;
    .end local v24    # "folder":Ljava/io/File;
    .end local v25    # "extension":Ljava/lang/String;
    .end local v26    # "safeName":Ljava/lang/String;
    .end local p0    # "$game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local p1    # "$main":Landroid/os/Handler;
    .end local p2    # "$context":Landroid/content/Context;
    .end local p3    # "$failed":Lkotlin/jvm/functions/Function1;
    .end local p4    # "$task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .end local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .end local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    throw v0
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_14

    .line 96
    .end local v13    # "source":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .restart local v4    # "partial":Ljava/io/File;
    .restart local v8    # "downloadedFile":Ljava/io/File;
    .restart local v9    # "connection":Ljava/net/HttpURLConnection;
    .restart local v23    # "sourceUrl":Ljava/lang/String;
    .restart local v24    # "folder":Ljava/io/File;
    .restart local v25    # "extension":Ljava/lang/String;
    .restart local v26    # "safeName":Ljava/lang/String;
    .restart local p0    # "$game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .restart local p1    # "$main":Landroid/os/Handler;
    .restart local p2    # "$context":Landroid/content/Context;
    .restart local p3    # "$failed":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "$task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .restart local p5    # "$progress":Lkotlin/jvm/functions/Function2;
    .restart local p6    # "$complete":Lkotlin/jvm/functions/Function1;
    :catchall_14
    move-exception v0

    goto :goto_13

    .end local v23    # "sourceUrl":Ljava/lang/String;
    .end local v24    # "folder":Ljava/io/File;
    .end local v25    # "extension":Ljava/lang/String;
    .end local v26    # "safeName":Ljava/lang/String;
    .restart local v3    # "sourceUrl":Ljava/lang/String;
    .local v4, "folder":Ljava/io/File;
    .restart local v5    # "extension":Ljava/lang/String;
    .restart local v6    # "safeName":Ljava/lang/String;
    .restart local v7    # "partial":Ljava/io/File;
    :catchall_15
    move-exception v0

    move-object/from16 v23, v3

    move-object/from16 v24, v4

    move-object/from16 v25, v5

    move-object/from16 v26, v6

    move-object v4, v7

    const/4 v2, 0x0

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v3, p5

    .line 97
    .end local v3    # "sourceUrl":Ljava/lang/String;
    .end local v5    # "extension":Ljava/lang/String;
    .end local v6    # "safeName":Ljava/lang/String;
    .end local v7    # "partial":Ljava/io/File;
    .local v0, "error":Ljava/lang/Throwable;
    .local v4, "partial":Ljava/io/File;
    .restart local v23    # "sourceUrl":Ljava/lang/String;
    .restart local v24    # "folder":Ljava/io/File;
    .restart local v25    # "extension":Ljava/lang/String;
    .restart local v26    # "safeName":Ljava/lang/String;
    :goto_13
    :try_start_1b
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 98
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 99
    instance-of v5, v0, Ljava/util/concurrent/CancellationException;

    if-nez v5, :cond_21

    .line 100
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_16

    move-object v10, v5

    .line 178
    .local v10, "it":Ljava/lang/String;
    const/4 v11, 0x0

    .line 100
    .local v11, "$i$a$-takeIf-GameRomDownloader$download$1$detail$1":I
    move-object v12, v10

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    .end local v10    # "it":Ljava/lang/String;
    .end local v11    # "$i$a$-takeIf-GameRomDownloader$download$1$detail$1":I
    if-nez v12, :cond_16

    move-object v10, v5

    goto :goto_14

    :cond_16
    move-object v10, v2

    :goto_14
    move-object v2, v10

    .line 101
    .local v2, "detail":Ljava/lang/String;
    nop

    .line 102
    sget-object v5, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;

    move-object v10, v0

    .local v5, "this_$iv":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;
    .local v10, "$this$causedBy$iv":Ljava/lang/Throwable;
    const/4 v11, 0x0

    .line 179
    .local v11, "$i$f$causedBy":I
    move-object v12, v10

    .line 180
    .local v12, "current$iv":Ljava/lang/Throwable;
    :goto_15
    if-eqz v12, :cond_18

    .line 181
    instance-of v13, v12, Ljava/net/UnknownHostException;

    if-eqz v13, :cond_17

    const/4 v5, 0x1

    goto :goto_16

    .line 182
    :cond_17
    invoke-virtual {v12}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v13

    move-object v12, v13

    goto :goto_15

    .line 184
    :cond_18
    const/4 v5, 0x0

    .line 102
    .end local v5    # "this_$iv":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;
    .end local v10    # "$this$causedBy$iv":Ljava/lang/Throwable;
    .end local v11    # "$i$f$causedBy":I
    .end local v12    # "current$iv":Ljava/lang/Throwable;
    :goto_16
    if-nez v5, :cond_20

    sget-object v5, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;

    move-object v10, v0

    .restart local v5    # "this_$iv":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;
    .restart local v10    # "$this$causedBy$iv":Ljava/lang/Throwable;
    const/4 v11, 0x0

    .line 179
    .restart local v11    # "$i$f$causedBy":I
    move-object v12, v10

    .line 180
    .restart local v12    # "current$iv":Ljava/lang/Throwable;
    :goto_17
    if-eqz v12, :cond_1a

    .line 181
    instance-of v13, v12, Ljava/net/ConnectException;

    if-eqz v13, :cond_19

    const/4 v5, 0x1

    goto :goto_18

    .line 182
    :cond_19
    invoke-virtual {v12}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v13

    move-object v12, v13

    goto :goto_17

    .line 184
    :cond_1a
    const/4 v5, 0x0

    .line 102
    .end local v5    # "this_$iv":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;
    .end local v10    # "$this$causedBy$iv":Ljava/lang/Throwable;
    .end local v11    # "$i$f$causedBy":I
    .end local v12    # "current$iv":Ljava/lang/Throwable;
    :goto_18
    if-eqz v5, :cond_1b

    goto :goto_1b

    .line 104
    :cond_1b
    sget-object v5, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;

    move-object v10, v0

    .restart local v5    # "this_$iv":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;
    .restart local v10    # "$this$causedBy$iv":Ljava/lang/Throwable;
    const/4 v11, 0x0

    .line 185
    .restart local v11    # "$i$f$causedBy":I
    move-object v12, v10

    .line 186
    .restart local v12    # "current$iv":Ljava/lang/Throwable;
    :goto_19
    if-eqz v12, :cond_1d

    .line 187
    instance-of v13, v12, Ljava/net/SocketTimeoutException;

    if-eqz v13, :cond_1c

    const/4 v11, 0x1

    goto :goto_1a

    .line 188
    :cond_1c
    invoke-virtual {v12}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v13

    move-object v12, v13

    goto :goto_19

    .line 190
    :cond_1d
    const/4 v11, 0x0

    .line 104
    .end local v5    # "this_$iv":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;
    .end local v10    # "$this$causedBy$iv":Ljava/lang/Throwable;
    .end local v11    # "$i$f$causedBy":I
    .end local v12    # "current$iv":Ljava/lang/Throwable;
    :goto_1a
    if-eqz v11, :cond_1e

    .line 105
    const-string v5, "The download connection timed out. Check this device\'s internet connection and try again."

    goto :goto_1c

    .line 106
    :cond_1e
    if-nez v2, :cond_1f

    const-string v5, "This game may not have been added to downloads yet, or PixelNavigator may be out of date. Check for an app update and try again."

    goto :goto_1c

    .line 107
    :cond_1f
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, "\n\nThis game may not have been added to downloads yet, or PixelNavigator may be out of date. Check for an app update and try again."

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1c

    .line 103
    :cond_20
    :goto_1b
    const-string v5, "PixelNavigator could not reach the internet. Connect this device to Wi-Fi and try again."

    .line 101
    :goto_1c
    nop

    .line 109
    .local v5, "message":Ljava/lang/String;
    new-instance v10, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$$ExternalSyntheticLambda3;
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_17

    move-object/from16 v11, p3

    :try_start_1c
    invoke-direct {v10, v11, v5}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$$ExternalSyntheticLambda3;-><init>(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_16

    .end local v2    # "detail":Ljava/lang/String;
    .end local v5    # "message":Ljava/lang/String;
    goto :goto_1d

    .line 112
    .end local v0    # "error":Ljava/lang/Throwable;
    :catchall_16
    move-exception v0

    goto :goto_1f

    .line 99
    .restart local v0    # "error":Ljava/lang/Throwable;
    :cond_21
    move-object/from16 v11, p3

    .line 112
    .end local v0    # "error":Ljava/lang/Throwable;
    :goto_1d
    if-eqz v9, :cond_22

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 113
    :cond_22
    nop

    .line 114
    :goto_1e
    return-void

    .line 112
    :catchall_17
    move-exception v0

    move-object/from16 v11, p3

    :goto_1f
    if-eqz v9, :cond_23

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_23
    throw v0

    :sswitch_data_0
    .sparse-switch
        -0x696e5001 -> :sswitch_2
        0x9523380 -> :sswitch_1
        0x36ba9042 -> :sswitch_0
    .end sparse-switch
.end method

.method private static final download$lambda$11$lambda$0(Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .param p0, "$failed"    # Lkotlin/jvm/functions/Function1;

    .line 46
    const-string v0, "This game may not have been added to downloads yet, or PixelNavigator may be out of date. Check for an app update and try again."

    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final download$lambda$11$lambda$10(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V
    .locals 0
    .param p0, "$failed"    # Lkotlin/jvm/functions/Function1;
    .param p1, "$message"    # Ljava/lang/String;

    .line 109
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final download$lambda$11$lambda$7$lambda$6$lambda$4(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/internal/Ref$LongRef;J)V
    .locals 2
    .param p0, "$progress"    # Lkotlin/jvm/functions/Function2;
    .param p1, "$downloaded"    # Lkotlin/jvm/internal/Ref$LongRef;
    .param p2, "$total"    # J

    .line 86
    iget-wide v0, p1, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final download$lambda$11$lambda$8(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V
    .locals 0
    .param p0, "$complete"    # Lkotlin/jvm/functions/Function1;
    .param p1, "$installedPath"    # Ljava/lang/String;

    .line 95
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final resolveSource(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;
    .locals 22
    .param p1, "sourceUrl"    # Ljava/lang/String;

    .line 125
    invoke-static/range {p1 .. p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 126
    .local v1, "uri":Landroid/net/Uri;
    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    const-string v2, "mega.nz"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    const-string v2, "/file/"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v0, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    move-object/from16 v8, p0

    move-object/from16 v21, v1

    goto/16 :goto_4

    .line 129
    :cond_1
    invoke-virtual {v1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    const-string v2, "getPathSegments(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_b

    move-object v6, v0

    .line 130
    .local v6, "handle":Ljava/lang/String;
    invoke-virtual {v1}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    const/16 v7, 0x3f

    invoke-static {v0, v7, v5, v4, v5}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    move-object v7, v0

    .line 131
    .local v7, "encodedKey":Ljava/lang/String;
    move-object/from16 v8, p0

    invoke-direct {v8, v7}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader;->decodeUrlBase64(Ljava/lang/String;)[B

    move-result-object v9

    .line 132
    .local v9, "linkKey":[B
    array-length v0, v9

    const/16 v10, 0x20

    if-ne v0, v10, :cond_9

    .line 134
    new-instance v0, Ljava/net/URL;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "https://g.api.mega.co.nz/cs?id="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v10}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 135
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    .line 134
    const-string v10, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v0, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 135
    move-object v10, v0

    .local v10, "$this$resolveSource_u24lambda_u2413":Ljava/net/HttpURLConnection;
    const/4 v11, 0x0

    .line 136
    .local v11, "$i$a$-apply-GameRomDownloader$resolveSource$api$1":I
    const-string v12, "POST"

    invoke-virtual {v10, v12}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 137
    invoke-virtual {v10, v2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 138
    const/16 v12, 0x4e20

    invoke-virtual {v10, v12}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 139
    const/16 v12, 0x7530

    invoke-virtual {v10, v12}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 140
    const-string v12, "Content-Type"

    const-string v13, "application/json"

    invoke-virtual {v10, v12, v13}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    const-string v12, "User-Agent"

    const-string v13, "PixelNavigator-Android"

    invoke-virtual {v10, v12, v13}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    nop

    .line 135
    .end local v10    # "$this$resolveSource_u24lambda_u2413":Ljava/net/HttpURLConnection;
    .end local v11    # "$i$a$-apply-GameRomDownloader$resolveSource$api$1":I
    nop

    .line 134
    nop

    .line 143
    .local v10, "api":Ljava/net/HttpURLConnection;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "[{\"a\":\"g\",\"g\":1,\"p\":\""

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, "\"}]"

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 144
    .local v11, "request":Ljava/lang/String;
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Ljava/io/Closeable;

    :try_start_0
    move-object v0, v12

    check-cast v0, Ljava/io/OutputStream;

    .line 178
    .local v0, "it":Ljava/io/OutputStream;
    const/4 v13, 0x0

    .line 144
    .local v13, "$i$a$-use-GameRomDownloader$resolveSource$1":I
    sget-object v14, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v11, v14}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v14

    const-string v15, "getBytes(...)"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v14}, Ljava/io/OutputStream;->write([B)V

    .end local v0    # "it":Ljava/io/OutputStream;
    .end local v13    # "$i$a$-use-GameRomDownloader$resolveSource$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    invoke-static {v12, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 145
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v12, 0xc8

    if-gt v12, v0, :cond_2

    const/16 v12, 0x12c

    if-ge v0, v12, :cond_2

    goto :goto_0

    :cond_2
    move v2, v3

    :goto_0
    if-eqz v2, :cond_8

    .line 146
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    const-string v2, "getInputStream(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v12, Ljava/io/InputStreamReader;

    invoke-direct {v12, v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v12, Ljava/io/Reader;

    instance-of v0, v12, Ljava/io/BufferedReader;

    if-eqz v0, :cond_3

    check-cast v12, Ljava/io/BufferedReader;

    goto :goto_1

    :cond_3
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v2, 0x2000

    invoke-direct {v0, v12, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v12, v0

    :goto_1
    check-cast v12, Ljava/io/Closeable;

    :try_start_1
    move-object v0, v12

    check-cast v0, Ljava/io/BufferedReader;

    .line 178
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v2, 0x0

    .line 146
    .local v2, "$i$a$-use-GameRomDownloader$resolveSource$response$1":I
    move-object v13, v0

    check-cast v13, Ljava/io/Reader;

    invoke-static {v13}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v2    # "$i$a$-use-GameRomDownloader$resolveSource$response$1":I
    invoke-static {v12, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v0, v13

    .line 147
    .local v0, "response":Ljava/lang/String;
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 148
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 150
    .local v2, "result":Lorg/json/JSONObject;
    const-string v12, "g"

    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object v13, v12

    .line 178
    .local v13, "it":Ljava/lang/String;
    const/4 v14, 0x0

    .line 150
    .local v14, "$i$a$-takeIf-GameRomDownloader$resolveSource$downloadUrl$1":I
    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v15, "http"

    invoke-static {v13, v15, v3, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v13

    .end local v13    # "it":Ljava/lang/String;
    .end local v14    # "$i$a$-takeIf-GameRomDownloader$resolveSource$downloadUrl$1":I
    if-eqz v13, :cond_4

    move-object v14, v12

    goto :goto_2

    :cond_4
    move-object v14, v5

    :goto_2
    if-eqz v14, :cond_6

    .line 152
    .local v14, "downloadUrl":Ljava/lang/String;
    const/16 v5, 0x10

    new-array v12, v5, [B

    move v13, v3

    :goto_3
    if-ge v13, v5, :cond_5

    aget-byte v15, v9, v13

    add-int/lit8 v16, v13, 0x10

    aget-byte v16, v9, v16

    xor-int v15, v15, v16

    int-to-byte v15, v15

    aput-byte v15, v12, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    .line 153
    .local v12, "fileKey":[B
    :cond_5
    new-array v13, v5, [B

    move-object v15, v13

    .line 178
    .local v15, "it":[B
    const/16 v16, 0x0

    .line 153
    .local v16, "$i$a$-also-GameRomDownloader$resolveSource$iv$1":I
    const/16 v4, 0x18

    invoke-static {v9, v15, v3, v5, v4}, Lkotlin/collections/ArraysKt;->copyInto([B[BIII)[B

    .end local v15    # "it":[B
    .end local v16    # "$i$a$-also-GameRomDownloader$resolveSource$iv$1":I
    move-object v3, v13

    .line 154
    .local v3, "iv":[B
    const-string v4, "AES/CTR/NoPadding"

    invoke-static {v4}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v4

    move-object v5, v4

    .local v5, "$this$resolveSource_u24lambda_u2418":Ljavax/crypto/Cipher;
    const/4 v13, 0x0

    .line 155
    .local v13, "$i$a$-apply-GameRomDownloader$resolveSource$cipher$1":I
    new-instance v15, Ljavax/crypto/spec/SecretKeySpec;

    move-object/from16 v20, v0

    .end local v0    # "response":Ljava/lang/String;
    .local v20, "response":Ljava/lang/String;
    const-string v0, "AES"

    invoke-direct {v15, v12, v0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    check-cast v15, Ljava/security/Key;

    new-instance v0, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v0, v3}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    check-cast v0, Ljava/security/spec/AlgorithmParameterSpec;

    move-object/from16 v21, v1

    const/4 v1, 0x2

    .end local v1    # "uri":Landroid/net/Uri;
    .local v21, "uri":Landroid/net/Uri;
    invoke-virtual {v5, v1, v15, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 156
    nop

    .line 154
    .end local v5    # "$this$resolveSource_u24lambda_u2418":Ljavax/crypto/Cipher;
    .end local v13    # "$i$a$-apply-GameRomDownloader$resolveSource$cipher$1":I
    move-object v0, v4

    .line 160
    .local v0, "cipher":Ljavax/crypto/Cipher;
    new-instance v1, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;

    const/16 v18, 0x4

    const/16 v19, 0x0

    const-string v15, "http://"

    const-string v16, "https://"

    const/16 v17, 0x0

    invoke-static/range {v14 .. v19}, Lkotlin/text/StringsKt;->replaceFirst$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "s"

    move-object v13, v6

    move-object v15, v7

    .end local v6    # "handle":Ljava/lang/String;
    .end local v7    # "encodedKey":Ljava/lang/String;
    .local v13, "handle":Ljava/lang/String;
    .local v15, "encodedKey":Ljava/lang/String;
    const-wide/16 v6, -0x1

    invoke-virtual {v2, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    invoke-direct {v1, v4, v5, v6, v0}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;-><init>(Ljava/lang/String;JLjavax/crypto/Cipher;)V

    return-object v1

    .line 150
    .end local v3    # "iv":[B
    .end local v12    # "fileKey":[B
    .end local v13    # "handle":Ljava/lang/String;
    .end local v14    # "downloadUrl":Ljava/lang/String;
    .end local v15    # "encodedKey":Ljava/lang/String;
    .end local v20    # "response":Ljava/lang/String;
    .end local v21    # "uri":Landroid/net/Uri;
    .local v0, "response":Ljava/lang/String;
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local v6    # "handle":Ljava/lang/String;
    .restart local v7    # "encodedKey":Ljava/lang/String;
    :cond_6
    move-object/from16 v20, v0

    move-object/from16 v21, v1

    .end local v0    # "response":Ljava/lang/String;
    .end local v1    # "uri":Landroid/net/Uri;
    .restart local v20    # "response":Ljava/lang/String;
    .restart local v21    # "uri":Landroid/net/Uri;
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 151
    const-string v1, "MEGA download is unavailable"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 148
    .end local v2    # "result":Lorg/json/JSONObject;
    .end local v20    # "response":Ljava/lang/String;
    .end local v21    # "uri":Landroid/net/Uri;
    .restart local v0    # "response":Ljava/lang/String;
    .restart local v1    # "uri":Landroid/net/Uri;
    :cond_7
    move-object/from16 v20, v0

    move-object/from16 v21, v1

    .end local v0    # "response":Ljava/lang/String;
    .end local v1    # "uri":Landroid/net/Uri;
    .restart local v20    # "response":Ljava/lang/String;
    .restart local v21    # "uri":Landroid/net/Uri;
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 149
    const-string v1, "MEGA did not return file metadata"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 146
    .end local v20    # "response":Ljava/lang/String;
    .end local v21    # "uri":Landroid/net/Uri;
    .restart local v1    # "uri":Landroid/net/Uri;
    :catchall_0
    move-exception v0

    move-object/from16 v21, v1

    move-object v13, v6

    move-object v15, v7

    move-object v1, v0

    .end local v1    # "uri":Landroid/net/Uri;
    .end local v6    # "handle":Ljava/lang/String;
    .end local v7    # "encodedKey":Ljava/lang/String;
    .end local v9    # "linkKey":[B
    .end local v10    # "api":Ljava/net/HttpURLConnection;
    .end local v11    # "request":Ljava/lang/String;
    .end local p1    # "sourceUrl":Ljava/lang/String;
    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .restart local v9    # "linkKey":[B
    .restart local v10    # "api":Ljava/net/HttpURLConnection;
    .restart local v11    # "request":Ljava/lang/String;
    .restart local v13    # "handle":Ljava/lang/String;
    .restart local v15    # "encodedKey":Ljava/lang/String;
    .restart local v21    # "uri":Landroid/net/Uri;
    .restart local p1    # "sourceUrl":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v2, v0

    invoke-static {v12, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2

    .line 145
    .end local v13    # "handle":Ljava/lang/String;
    .end local v15    # "encodedKey":Ljava/lang/String;
    .end local v21    # "uri":Landroid/net/Uri;
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local v6    # "handle":Ljava/lang/String;
    .restart local v7    # "encodedKey":Ljava/lang/String;
    :cond_8
    move-object/from16 v21, v1

    .end local v1    # "uri":Landroid/net/Uri;
    .restart local v21    # "uri":Landroid/net/Uri;
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MEGA returned HTTP "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 144
    .end local v21    # "uri":Landroid/net/Uri;
    .restart local v1    # "uri":Landroid/net/Uri;
    :catchall_2
    move-exception v0

    move-object/from16 v21, v1

    move-object v13, v6

    move-object v15, v7

    move-object v1, v0

    .end local v1    # "uri":Landroid/net/Uri;
    .end local v6    # "handle":Ljava/lang/String;
    .end local v7    # "encodedKey":Ljava/lang/String;
    .end local v9    # "linkKey":[B
    .end local v10    # "api":Ljava/net/HttpURLConnection;
    .end local v11    # "request":Ljava/lang/String;
    .end local p1    # "sourceUrl":Ljava/lang/String;
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .restart local v9    # "linkKey":[B
    .restart local v10    # "api":Ljava/net/HttpURLConnection;
    .restart local v11    # "request":Ljava/lang/String;
    .restart local v13    # "handle":Ljava/lang/String;
    .restart local v15    # "encodedKey":Ljava/lang/String;
    .restart local v21    # "uri":Landroid/net/Uri;
    .restart local p1    # "sourceUrl":Ljava/lang/String;
    :catchall_3
    move-exception v0

    move-object v2, v0

    invoke-static {v12, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2

    .line 132
    .end local v10    # "api":Ljava/net/HttpURLConnection;
    .end local v11    # "request":Ljava/lang/String;
    .end local v13    # "handle":Ljava/lang/String;
    .end local v15    # "encodedKey":Ljava/lang/String;
    .end local v21    # "uri":Landroid/net/Uri;
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local v6    # "handle":Ljava/lang/String;
    .restart local v7    # "encodedKey":Ljava/lang/String;
    :cond_9
    move-object/from16 v21, v1

    .end local v1    # "uri":Landroid/net/Uri;
    .restart local v21    # "uri":Landroid/net/Uri;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Invalid MEGA file key"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 130
    .end local v7    # "encodedKey":Ljava/lang/String;
    .end local v9    # "linkKey":[B
    .end local v21    # "uri":Landroid/net/Uri;
    .restart local v1    # "uri":Landroid/net/Uri;
    :cond_a
    move-object/from16 v8, p0

    move-object/from16 v21, v1

    move-object v13, v6

    .end local v1    # "uri":Landroid/net/Uri;
    .end local v6    # "handle":Ljava/lang/String;
    .restart local v13    # "handle":Ljava/lang/String;
    .restart local v21    # "uri":Landroid/net/Uri;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "MEGA file key is missing"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 129
    .end local v13    # "handle":Ljava/lang/String;
    .end local v21    # "uri":Landroid/net/Uri;
    .restart local v1    # "uri":Landroid/net/Uri;
    :cond_b
    move-object/from16 v21, v1

    .end local v1    # "uri":Landroid/net/Uri;
    .restart local v21    # "uri":Landroid/net/Uri;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Invalid MEGA file link"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 126
    .end local v21    # "uri":Landroid/net/Uri;
    .restart local v1    # "uri":Landroid/net/Uri;
    :cond_c
    move-object/from16 v8, p0

    move-object/from16 v21, v1

    .line 127
    .end local v1    # "uri":Landroid/net/Uri;
    .restart local v21    # "uri":Landroid/net/Uri;
    :goto_4
    new-instance v0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;

    const/4 v14, 0x6

    const/4 v15, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    move-object v9, v0

    move-object/from16 v10, p1

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadSource;-><init>(Ljava/lang/String;JLjavax/crypto/Cipher;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method


# virtual methods
.method public final download(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    .locals 16
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "game"    # Lcom/chimeragaming/pixelnavigator/GameProfile;
    .param p3, "progress"    # Lkotlin/jvm/functions/Function2;
    .param p4, "complete"    # Lkotlin/jvm/functions/Function1;
    .param p5, "failed"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/chimeragaming/pixelnavigator/GameProfile;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Long;",
            "-",
            "Ljava/lang/Long;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;"
        }
    .end annotation

    const-string v0, "context"

    move-object/from16 v9, p1

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "game"

    move-object/from16 v10, p2

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "progress"

    move-object/from16 v11, p3

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "complete"

    move-object/from16 v12, p4

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "failed"

    move-object/from16 v13, p5

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    new-instance v0, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;-><init>()V

    .line 42
    .local v0, "task":Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v3, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 43
    .local v3, "main":Landroid/os/Handler;
    new-instance v14, Ljava/lang/Thread;

    .line 114
    new-instance v15, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$$ExternalSyntheticLambda4;

    move-object v1, v15

    move-object/from16 v2, p2

    move-object/from16 v4, p1

    move-object/from16 v5, p5

    move-object v6, v0

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/GameProfile;Landroid/os/Handler;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lcom/chimeragaming/pixelnavigator/library/GameRomDownloader$DownloadTask;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;)V

    .line 43
    invoke-direct {v14, v15}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 114
    move-object v1, v14

    .line 178
    .local v1, "$this$download_u24lambda_u2412":Ljava/lang/Thread;
    const/4 v2, 0x0

    .line 114
    .local v2, "$i$a$-apply-GameRomDownloader$download$2":I
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "-rom-download"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 115
    .end local v1    # "$this$download_u24lambda_u2412":Ljava/lang/Thread;
    .end local v2    # "$i$a$-apply-GameRomDownloader$download$2":I
    return-object v0
.end method
