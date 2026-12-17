.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;
.super Landroid/app/Activity;
.source "Bof1DrWarpPatchActivity.java"


# static fields
.field private static final SOURCE:Ljava/lang/String; = "3289aec193497c86c3c769b42c1024a1d491d48f15b90fcb58910dca0a79647a"

.field private static final TARGET:Ljava/lang/String; = "498bbd8612630e1cdad3b6ede2ad776f95dfabdc229bddcf08448bab06696287"


# instance fields
.field private cartridge:[B

.field private original:Landroid/net/Uri;

.field private text:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static apply([B[B)[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    const-string v0, "3289aec193497c86c3c769b42c1024a1d491d48f15b90fcb58910dca0a79647a"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->hash([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 32
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    .line 33
    array-length v0, p1

    const/16 v1, 0x8

    if-lt v0, v1, :cond_5

    const/4 v0, 0x0

    aget-byte v0, p1, v0

    const/16 v2, 0x50

    if-ne v0, v2, :cond_5

    const/4 v0, 0x1

    aget-byte v0, p1, v0

    const/16 v2, 0x41

    if-ne v0, v2, :cond_5

    const/4 v0, 0x2

    aget-byte v0, p1, v0

    const/16 v2, 0x54

    if-ne v0, v2, :cond_5

    const/4 v0, 0x3

    aget-byte v0, p1, v0

    const/16 v2, 0x43

    if-ne v0, v2, :cond_5

    const/4 v0, 0x4

    aget-byte v0, p1, v0

    const/16 v2, 0x48

    if-ne v0, v2, :cond_5

    const/4 v0, 0x5

    .line 34
    :goto_0
    add-int/lit8 v2, v0, 0x3

    array-length v3, p1

    if-gt v2, v3, :cond_4

    .line 35
    aget-byte v3, p1, v0

    const/16 v4, 0x45

    if-ne v3, v4, :cond_1

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, p1, v3

    const/16 v4, 0x4f

    if-ne v3, v4, :cond_1

    add-int/lit8 v3, v0, 0x2

    aget-byte v3, p1, v3

    const/16 v4, 0x46

    if-ne v3, v4, :cond_1

    const-string p1, "498bbd8612630e1cdad3b6ede2ad776f95dfabdc229bddcf08448bab06696287"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->hash([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Patch verification failed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 36
    :cond_1
    add-int/lit8 v3, v0, 0x5

    array-length v4, p1

    if-gt v3, v4, :cond_3

    .line 37
    aget-byte v4, p1, v0

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    add-int/lit8 v5, v0, 0x1

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/2addr v5, v1

    or-int/2addr v4, v5

    add-int/lit8 v5, v0, 0x2

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v4, v5

    aget-byte v2, p1, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/2addr v2, v1

    add-int/lit8 v0, v0, 0x4

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v2

    .line 38
    if-eqz v0, :cond_2

    add-int v2, v3, v0

    array-length v5, p1

    if-gt v2, v5, :cond_2

    add-int v5, v4, v0

    array-length v6, p0

    if-gt v5, v6, :cond_2

    .line 39
    invoke-static {p1, v3, p0, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 40
    move v0, v2

    goto :goto_0

    .line 38
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid patch range"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 36
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Truncated patch"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 40
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Missing patch end"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 33
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid patch"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 31
    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Requires the unmodified USA revision 0 ROM. Your original has not been changed."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static bytes(Ljava/io/InputStream;I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 25
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 26
    const/16 v1, 0x2000

    :try_start_1
    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v2

    if-gt v3, p1, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupported ROM size"

    invoke-direct {p1, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 27
    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 26
    :cond_2
    return-object p1

    .line 25
    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_3

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p1
.end method

.method private static hash([B)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private show(Ljava/lang/String;)V
    .locals 1

    .line 65
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onActivityResult$0$com-chimeragaming-pixelnavigator-games-breathoffiregba-Bof1DrWarpPatchActivity()V
    .locals 3

    .line 49
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "application/octet-stream"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.extra.TITLE"

    const-string v2, "Breath of Fire (USA) DrWarp.gba"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method synthetic lambda$onActivityResult$1$com-chimeragaming-pixelnavigator-games-breathoffiregba-Bof1DrWarpPatchActivity(Landroid/net/Uri;)V
    .locals 2

    .line 48
    :try_start_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    const/high16 v0, 0x400000

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->bytes(Ljava/io/InputStream;I)[B

    move-result-object p1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "patches/bof1_drwarp_044.ips"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const/high16 v1, 0x10000

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->bytes(Ljava/io/InputStream;I)[B

    move-result-object v0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->apply([B[B)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->cartridge:[B

    .line 49
    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;)V

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 50
    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->show(Ljava/lang/String;)V

    .line 51
    :goto_0
    return-void
.end method

.method synthetic lambda$onActivityResult$2$com-chimeragaming-pixelnavigator-games-breathoffiregba-Bof1DrWarpPatchActivity(Landroid/net/Uri;)V
    .locals 2

    .line 56
    :try_start_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "w"

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_1

    :try_start_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->cartridge:[B

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_0

    :try_start_2
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 57
    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V

    .line 58
    const-string v0, "pixelnavigator_roms"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "breath_of_fire_gba"

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "breath_of_fire_gba.sha256"

    const-string v1, "498bbd8612630e1cdad3b6ede2ad776f95dfabdc229bddcf08448bab06696287"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 59
    const-string p1, "DrWarp copy created and selected for Breath of Fire. Launch the game, then enable DrWarp in Settings."

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->show(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 61
    goto :goto_2

    .line 56
    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_1
    :try_start_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot save this document"

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    if-eqz v0, :cond_2

    :try_start_4
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 61
    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->show(Ljava/lang/String;)V

    .line 62
    :goto_2
    return-void
.end method

.method synthetic lambda$show$3$com-chimeragaming-pixelnavigator-games-breathoffiregba-Bof1DrWarpPatchActivity(Ljava/lang/String;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->text:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 43
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_5

    if-eqz p3, :cond_5

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_0

    goto :goto_2

    .line 44
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    .line 45
    const/4 p3, 0x1

    if-ne p1, p3, :cond_1

    .line 46
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->original:Landroid/net/Uri;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->text:Landroid/widget/TextView;

    const-string p3, "Checking ROM and preparing the DrWarp copy..."

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance p3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;Landroid/net/Uri;)V

    invoke-interface {p1, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 52
    :cond_1
    const/4 p3, 0x2

    if-ne p1, p3, :cond_4

    .line 53
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->original:Landroid/net/Uri;

    invoke-virtual {p2, p1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->cartridge:[B

    if-nez p1, :cond_2

    goto :goto_0

    .line 54
    :cond_2
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance p3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;Landroid/net/Uri;)V

    invoke-interface {p1, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 53
    :cond_3
    :goto_0
    const-string p1, "Select a new file for the patched copy."

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->show(Ljava/lang/String;)V

    return-void

    .line 64
    :cond_4
    :goto_1
    return-void

    .line 43
    :cond_5
    :goto_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 20
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->text:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->text:Landroid/widget/TextView;

    const v0, -0x111112

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->text:Landroid/widget/TextView;

    const v0, -0xfdf8ef

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->text:Landroid/widget/TextView;

    const/16 v0, 0x20

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->text:Landroid/widget/TextView;

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->text:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->setContentView(Landroid/view/View;)V

    .line 21
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->text:Landroid/widget/TextView;

    const-string v0, "Select your unmodified Breath of Fire USA GBA ROM."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 22
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "*/*"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarpPatchActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 23
    return-void
.end method
