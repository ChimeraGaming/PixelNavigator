.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;
.super Ljava/lang/Object;
.source "Bof1DrWarp.java"


# static fields
.field private static final ACTIONS:Ljava/util/concurrent/ExecutorService;

.field public static final ENABLED:Ljava/lang/String; = "game.breath_of_fire_gba.drwarp"

.field private static final MAGIC:[B

.field private static final MAIL:J = 0x203ffa0L

.field private static final SIGNATURE:[B

.field private static entryPoints:Lorg/json/JSONArray;

.field private static lastPoll:J

.field private static mapCatalog:Lorg/json/JSONArray;

.field private static pickerOpen:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 22
    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->MAGIC:[B

    .line 23
    const-string v0, "PNDW044ABFE0002\u0000"

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->SIGNATURE:[B

    .line 28
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->ACTIONS:Ljava/util/concurrent/ExecutorService;

    return-void

    nop

    :array_0
    .array-data 1
        0x50t
        0x57t
        0x52t
        0x44t
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static active([B)Z
    .locals 5

    .line 47
    const/4 v0, 0x0

    aget-byte v1, p0, v0

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->MAGIC:[B

    aget-byte v2, v2, v0

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    aget-byte v2, p0, v1

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->MAGIC:[B

    aget-byte v3, v3, v1

    if-ne v2, v3, :cond_0

    const/4 v2, 0x2

    aget-byte v3, p0, v2

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->MAGIC:[B

    aget-byte v2, v4, v2

    if-ne v3, v2, :cond_0

    const/4 v2, 0x3

    aget-byte p0, p0, v2

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->MAGIC:[B

    aget-byte v2, v3, v2

    if-ne p0, v2, :cond_0

    move v0, v1

    :cond_0
    return v0
.end method

.method private static assetText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 153
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "patches/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 154
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v0, 0x1000

    new-array v0, v0, [B

    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 155
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 154
    :cond_1
    return-object p1

    .line 153
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
.end method

.method private static client()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static close(Ljava/lang/Object;)V
    .locals 4

    .line 32
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "close"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :goto_0
    return-void
.end method

.method private static command(Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 117
    new-instance v0, Ljava/net/DatagramSocket;

    invoke-direct {v0}, Ljava/net/DatagramSocket;-><init>()V

    .line 118
    const/16 v1, 0x5dc

    :try_start_0
    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 119
    new-instance v2, Ljava/net/DatagramPacket;

    array-length v3, v1

    const-string v4, "127.0.0.1"

    invoke-static {v4}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v4

    const v5, 0xd83b

    invoke-direct {v2, v1, v3, v4, v5}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {v0, v2}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    .line 120
    const/16 v1, 0x100

    new-array v2, v1, [B

    new-instance v3, Ljava/net/DatagramPacket;

    invoke-direct {v3, v2, v1}, Ljava/net/DatagramPacket;-><init>([BI)V

    invoke-virtual {v0, v3}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    .line 121
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/net/DatagramPacket;->getLength()I

    move-result v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/4 v5, 0x0

    invoke-direct {v1, v2, v5, v3, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v2, " "

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, v5

    invoke-virtual {v1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    .line 122
    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    .line 123
    return-void

    .line 121
    :cond_0
    :try_start_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Return backup was not confirmed"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 117
    :catchall_0
    move-exception p0

    :try_start_2
    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method public static entry(Landroid/content/Context;I)[I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 145
    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;

    monitor-enter v0

    .line 146
    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->entryPoints:Lorg/json/JSONArray;

    if-nez v1, :cond_0

    new-instance v1, Lorg/json/JSONArray;

    const-string v2, "bof1_drwarp_destinations.json"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->assetText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->entryPoints:Lorg/json/JSONArray;

    .line 147
    :cond_0
    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->entryPoints:Lorg/json/JSONArray;

    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object p0

    .line 148
    if-eqz p0, :cond_1

    .line 149
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->getInt(I)I

    move-result p1

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getInt(I)I

    move-result p0

    filled-new-array {p1, p0}, [I

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 148
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "No entry point mapped here. Enable Custom position to explore it."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 150
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static field(Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 111
    const-wide/32 v0, 0x4000000

    const/16 v2, 0xe

    invoke-static {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->read(Ljava/lang/Object;JI)[B

    move-result-object v0

    const-wide/32 v1, 0x300169c    # 2.4869998E-316

    const/4 v3, 0x1

    invoke-static {p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->read(Ljava/lang/Object;JI)[B

    move-result-object p0

    .line 112
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v2

    const/16 v3, 0x8

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v3

    const/16 v4, 0xc

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v0

    .line 113
    aget-byte p0, p0, v1

    if-nez p0, :cond_0

    and-int/lit16 p0, v2, 0x80

    if-nez p0, :cond_0

    const/16 p0, 0x1400

    and-int/lit16 v1, v2, 0x1400

    if-ne v1, p0, :cond_0

    and-int/lit16 p0, v3, 0x8c

    const/4 v1, 0x4

    if-ne p0, v1, :cond_0

    and-int/lit16 p0, v0, 0x8c

    if-ne p0, v1, :cond_0

    .line 115
    return-void

    .line 114
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Close the game menu and return to the field first"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static half([BII)V
    .locals 1

    .line 48
    int-to-byte v0, p2

    aput-byte v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    shr-int/lit8 p2, p2, 0x8

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    return-void
.end method

.method public static label(Landroid/content/Context;I)Ljava/lang/String;
    .locals 2

    .line 163
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->mapName(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p0

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%03d - %s"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$poll$0(Landroid/content/Context;)V
    .locals 0

    .line 74
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->showPicker(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$showPicker$1(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 89
    const/4 p2, 0x0

    const/16 v0, 0x8

    if-eqz p3, :cond_0

    move v1, p2

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    invoke-virtual {p0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    if-eqz p3, :cond_1

    goto :goto_1

    :cond_1
    move p2, v0

    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$showPicker$2(Landroid/content/DialogInterface;)V
    .locals 0

    .line 92
    const/4 p0, 0x0

    sput-boolean p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->pickerOpen:Z

    return-void
.end method

.method static synthetic lambda$showPicker$3(Landroid/content/Context;Ljava/lang/String;Landroid/app/AlertDialog;)V
    .locals 1

    .line 100
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 101
    const-string p0, "Warp requested"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    invoke-virtual {p2, p0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 102
    :goto_0
    return-void
.end method

.method static synthetic lambda$showPicker$4(Landroid/content/Context;I[ILandroid/app/AlertDialog;)V
    .locals 2

    .line 99
    const/4 v0, 0x0

    aget v0, p2, v0

    const/4 v1, 0x1

    aget p2, p2, v1

    invoke-static {p0, p1, v0, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->warp(Landroid/content/Context;III)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda4;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/app/AlertDialog;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 102
    return-void
.end method

.method static synthetic lambda$showPicker$5(Landroid/widget/Spinner;Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 96
    const/4 p6, 0x1

    :try_start_0
    invoke-virtual {p0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p0

    if-nez p0, :cond_0

    const/16 p0, 0x186

    goto :goto_0

    :cond_0
    sub-int/2addr p0, p6

    .line 97
    :goto_0
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    filled-new-array {p1, p2}, [I

    move-result-object p1

    goto :goto_1

    :cond_1
    invoke-static {p4, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->entry(Landroid/content/Context;I)[I

    move-result-object p1

    .line 98
    :goto_1
    const/4 p2, -0x1

    invoke-virtual {p5, p2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 99
    sget-object p2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->ACTIONS:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda1;

    invoke-direct {p3, p4, p0, p1, p5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;I[ILandroid/app/AlertDialog;)V

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 103
    goto :goto_2

    :catch_0
    move-exception p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p4, p0, p6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 104
    :goto_2
    return-void
.end method

.method static synthetic lambda$showPicker$6(Landroid/content/Context;Ljava/lang/String;Landroid/app/AlertDialog;)V
    .locals 1

    .line 106
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    const-string p0, "Returned"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    .line 107
    :cond_0
    return-void
.end method

.method static synthetic lambda$showPicker$7(Landroid/content/Context;Landroid/app/AlertDialog;)V
    .locals 3

    .line 105
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->restore(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 107
    return-void
.end method

.method static synthetic lambda$showPicker$8(Landroid/content/Context;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 1

    .line 105
    sget-object p2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->ACTIONS:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;Landroid/app/AlertDialog;)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static declared-synchronized mapName(Landroid/content/Context;I)Ljava/lang/String;
    .locals 3

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;

    monitor-enter v0

    .line 159
    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->mapCatalog:Lorg/json/JSONArray;

    if-nez v1, :cond_0

    new-instance v1, Lorg/json/JSONObject;

    const-string v2, "bof1_drwarp_catalog.json"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->assetText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "maps"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->mapCatalog:Lorg/json/JSONArray;

    .line 160
    :cond_0
    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->mapCatalog:Lorg/json/JSONArray;

    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    const-string v1, "label"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 158
    :catchall_0
    move-exception p0

    goto :goto_1

    .line 161
    :catch_0
    move-exception p0

    if-nez p1, :cond_1

    :try_start_1
    const-string p0, "World Map"

    goto :goto_0

    :cond_1
    const-string p0, "Unnamed area"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit v0

    return-object p0

    .line 158
    :goto_1
    monitor-exit v0

    throw p0
.end method

.method private static message(Ljava/lang/Exception;)Ljava/lang/String;
    .locals 1

    .line 164
    nop

    :goto_0
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string p0, "DrWarp request failed"

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    :goto_1
    return-object p0
.end method

.method private static patched(Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    const-wide/32 v0, 0x80000ac

    const/16 v2, 0x12

    invoke-static {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->read(Ljava/lang/Object;JI)[B

    move-result-object v0

    .line 44
    const/4 v1, 0x0

    aget-byte v1, v0, v1

    const/16 v2, 0x41

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    aget-byte v1, v0, v1

    const/16 v2, 0x42

    if-ne v1, v2, :cond_1

    const/4 v1, 0x2

    aget-byte v1, v0, v1

    const/16 v2, 0x46

    if-ne v1, v2, :cond_1

    const/4 v1, 0x3

    aget-byte v1, v0, v1

    const/16 v2, 0x45

    if-ne v1, v2, :cond_1

    const/16 v1, 0x10

    aget-byte v0, v0, v1

    if-nez v0, :cond_1

    .line 45
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->SIGNATURE:[B

    const-wide/32 v2, 0x83fe800

    invoke-static {p0, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->read(Ljava/lang/Object;JI)[B

    move-result-object p0

    invoke-static {v0, p0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 46
    return-void

    .line 45
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Create and select the DrWarp ROM copy first"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 44
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Launch Breath of Fire USA GBA revision 0"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static declared-synchronized poll(Landroid/content/Context;Ljava/lang/Object;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)V
    .locals 7

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;

    monitor-enter v0

    .line 67
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->lastPoll:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x3e8

    cmp-long v3, v3, v5

    if-ltz v3, :cond_5

    iget-boolean p2, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    if-eqz p2, :cond_0

    goto :goto_1

    :cond_0
    sput-wide v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->lastPoll:J

    .line 68
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string v1, "game.breath_of_fire_gba.drwarp"

    const/4 v2, 0x0

    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p2, :cond_1

    monitor-exit v0

    return-void

    .line 70
    :cond_1
    :try_start_1
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->patched(Ljava/lang/Object;)V

    const/16 p2, 0x1c

    const-wide/32 v3, 0x203ffa0

    invoke-static {p1, v3, v4, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->read(Ljava/lang/Object;JI)[B

    move-result-object p2

    .line 71
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->active([B)Z

    move-result v1

    const/4 v5, 0x1

    if-eqz v1, :cond_2

    const/16 v1, 0xf

    aget-byte v1, p2, v1

    if-eq v1, v5, :cond_3

    :cond_2
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->prepare(Ljava/lang/Object;)[B

    move-result-object p2

    const/4 v1, 0x4

    aput-byte v5, p2, v1

    invoke-static {p1, v3, v4, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->write(Ljava/lang/Object;J[B)V

    .line 72
    :cond_3
    const/16 v1, 0x11

    aget-byte p2, p2, v1

    if-ne p2, v5, :cond_4

    sget-boolean p2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->pickerOpen:Z

    if-nez p2, :cond_4

    .line 73
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->field(Ljava/lang/Object;)V

    new-array p2, v5, [B

    aput-byte v2, p2, v2

    const-wide/32 v1, 0x203ffb1

    invoke-static {p1, v1, v2, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->write(Ljava/lang/Object;J[B)V

    sput-boolean v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->pickerOpen:Z

    .line 74
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 76
    :catch_0
    move-exception p0

    :cond_4
    :goto_0
    nop

    .line 77
    monitor-exit v0

    return-void

    .line 67
    :cond_5
    :goto_1
    monitor-exit v0

    return-void

    .line 66
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 30
    const-string v0, "pixelnavigator_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static prepare(Ljava/lang/Object;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    const-wide/32 v0, 0x203ffa0

    const/16 v2, 0x1c

    invoke-static {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->read(Ljava/lang/Object;JI)[B

    move-result-object p0

    .line 51
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->active([B)Z

    move-result v0

    if-nez v0, :cond_0

    .line 52
    new-array p0, v2, [B

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->MAGIC:[B

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-static {v0, v2, p0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v0, 0x14

    const/16 v1, 0x186

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->half([BII)V

    const/16 v0, 0x16

    const/16 v1, 0x208

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->half([BII)V

    const/16 v0, 0x18

    const/16 v1, 0x241c

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->half([BII)V

    .line 54
    :cond_0
    const/16 v0, 0xf

    const/4 v1, 0x1

    aput-byte v1, p0, v0

    return-object p0
.end method

.method private static read(Ljava/lang/Object;JI)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 35
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 36
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v2, Ljava/util/List;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "readBatch"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-wide/16 v2, 0x1f4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    .line 37
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    if-eqz p0, :cond_0

    array-length p1, p0

    if-ne p1, p3, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Game connection unavailable"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static declared-synchronized restore(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;

    monitor-enter v0

    .line 137
    nop

    .line 139
    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->client()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->patched(Ljava/lang/Object;)V

    .line 140
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "game.breath_of_fire_gba.drwarp_return"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 141
    const-string v2, "LOAD_STATE_SLOT 94344"

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->command(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v2, "game.breath_of_fire_gba.drwarp_return"

    invoke-interface {p0, v2, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p0, "Returned to the state before exploration"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 142
    if-eqz v1, :cond_0

    :try_start_1
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->close(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 141
    :cond_0
    monitor-exit v0

    return-object p0

    .line 140
    :cond_1
    :try_start_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v2, "No Pixel Navigator warp backup is available yet"

    invoke-direct {p0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 142
    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception p0

    :try_start_3
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v1, :cond_2

    :try_start_4
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->close(Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :cond_2
    monitor-exit v0

    return-object p0

    :goto_0
    if-eqz v1, :cond_3

    :try_start_5
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->close(Ljava/lang/Object;)V

    :cond_3
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 136
    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized setEnabled(Landroid/content/Context;Z)Ljava/lang/String;
    .locals 8

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;

    monitor-enter v0

    .line 57
    nop

    .line 59
    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->client()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->patched(Ljava/lang/Object;)V

    const-wide/32 v2, 0x203ffa0

    if-eqz p1, :cond_0

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->prepare(Ljava/lang/Object;)[B

    move-result-object v4

    goto :goto_0

    :cond_0
    const/16 v4, 0x1c

    invoke-static {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->read(Ljava/lang/Object;JI)[B

    move-result-object v4

    .line 60
    :goto_0
    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz p1, :cond_1

    const/4 v7, 0x4

    aput-byte v5, v4, v7

    const/4 v5, 0x6

    aput-byte v6, v4, v5

    invoke-static {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->write(Ljava/lang/Object;J[B)V

    goto :goto_1

    .line 61
    :cond_1
    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->active([B)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x2

    new-array v2, v2, [B

    fill-array-data v2, :array_0

    const-wide/32 v3, 0x203ffa4

    invoke-static {v1, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->write(Ljava/lang/Object;J[B)V

    new-array v2, v5, [B

    aput-byte v6, v2, v6

    const-wide/32 v3, 0x203ffaf

    invoke-static {v1, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->write(Ljava/lang/Object;J[B)V

    .line 62
    :cond_2
    :goto_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v2, "game.breath_of_fire_gba.drwarp"

    invoke-interface {p0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 63
    if-eqz p1, :cond_3

    const-string p0, "DrWarp will be granted in the field. A free bag slot is required."

    goto :goto_2

    :cond_3
    const-string p0, "DrWarp disabled"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 64
    :goto_2
    if-eqz v1, :cond_4

    :try_start_1
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->close(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 63
    :cond_4
    monitor-exit v0

    return-object p0

    .line 64
    :catchall_0
    move-exception p0

    goto :goto_3

    :catch_0
    move-exception p0

    :try_start_2
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v1, :cond_5

    :try_start_3
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->close(Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_5
    monitor-exit v0

    return-object p0

    :goto_3
    if-eqz v1, :cond_6

    :try_start_4
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->close(Ljava/lang/Object;)V

    :cond_6
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 56
    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0

    :array_0
    .array-data 1
        0x0t
        0x0t
    .end array-data
.end method

.method private static showPicker(Landroid/content/Context;)V
    .locals 11

    .line 80
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0xc

    const/16 v3, 0x18

    invoke-virtual {v1, v3, v2, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 81
    new-instance v5, Landroid/widget/Spinner;

    invoke-direct {v5, p0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 82
    const/16 v2, 0x1f1

    new-array v2, v2, [Ljava/lang/String;

    const/16 v3, 0x186

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->label(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v0

    .line 83
    move v3, v0

    :goto_0
    const/16 v4, 0x1f0

    if-ge v3, v4, :cond_0

    add-int/lit8 v4, v3, 0x1

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->label(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    move v3, v4

    goto :goto_0

    .line 84
    :cond_0
    new-instance v3, Landroid/widget/ArrayAdapter;

    const v4, 0x1090009

    invoke-direct {v3, p0, v4, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v5, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 85
    new-instance v6, Landroid/widget/CheckBox;

    invoke-direct {v6, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const-string v2, "Custom coordinates"

    invoke-virtual {v6, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 86
    new-instance v7, Landroid/widget/EditText;

    invoke-direct {v7, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 87
    const-string v2, "X (0-8191)"

    invoke-virtual {v7, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const-string v2, "Y (0-65535)"

    invoke-virtual {v8, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const-string v2, "520"

    invoke-virtual {v7, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const-string v2, "9244"

    invoke-virtual {v8, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 88
    filled-new-array {v7, v8}, [Landroid/widget/EditText;

    move-result-object v2

    move v3, v0

    :goto_1
    const/4 v4, 0x2

    if-ge v3, v4, :cond_1

    aget-object v9, v2, v3

    invoke-virtual {v9, v4}, Landroid/widget/EditText;->setInputType(I)V

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v4, 0x8

    invoke-virtual {v9, v4}, Landroid/widget/EditText;->setVisibility(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 89
    :cond_1
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda5;

    invoke-direct {v2, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda5;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v6, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 90
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "DrWarp destination"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Warp"

    .line 91
    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Return"

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Cancel"

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 92
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda6;-><init>()V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 93
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->apply(Landroid/app/Dialog;)V

    .line 94
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda7;

    move-object v4, v3

    move-object v9, p0

    move-object v10, v1

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda7;-><init>(Landroid/widget/Spinner;Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    const/4 v2, -0x3

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp$$ExternalSyntheticLambda8;-><init>(Landroid/content/Context;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 108
    goto :goto_2

    :catch_0
    move-exception p0

    sput-boolean v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->pickerOpen:Z

    .line 109
    :goto_2
    return-void
.end method

.method public static declared-synchronized warp(Landroid/content/Context;III)Ljava/lang/String;
    .locals 6

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;

    monitor-enter v0

    .line 125
    nop

    .line 127
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "game.breath_of_fire_gba.drwarp"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 128
    if-ltz p1, :cond_2

    const/16 v2, 0x1f0

    if-ge p1, v2, :cond_2

    if-ltz p2, :cond_2

    const/16 v2, 0x1fff

    if-gt p2, v2, :cond_2

    if-ltz p3, :cond_2

    const v2, 0xffff

    if-gt p3, v2, :cond_2

    .line 129
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->client()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->patched(Ljava/lang/Object;)V

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->field(Ljava/lang/Object;)V

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->prepare(Ljava/lang/Object;)[B

    move-result-object v2

    .line 130
    const/4 v3, 0x7

    aget-byte v3, v2, v3

    if-nez v3, :cond_1

    .line 131
    const-string v3, "SAVE_STATE_SLOT 94344"

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->command(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v3, "game.breath_of_fire_gba.drwarp_return"

    const/4 v5, 0x1

    invoke-interface {p0, v3, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 132
    const/16 p0, 0x14

    invoke-static {v2, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->half([BII)V

    const/16 p0, 0x16

    invoke-static {v2, p0, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->half([BII)V

    const/16 p0, 0x18

    invoke-static {v2, p0, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->half([BII)V

    const/4 p0, 0x5

    aput-byte v4, v2, p0

    const-wide/32 p0, 0x203ffa0

    invoke-static {v1, p0, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->write(Ljava/lang/Object;J[B)V

    .line 133
    new-array p0, v5, [B

    aput-byte v5, p0, v4

    const-wide/32 p1, 0x203ffa5

    invoke-static {v1, p1, p2, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->write(Ljava/lang/Object;J[B)V

    const-string p0, "Warp requested. Return restores the state before this trip."
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 134
    if-eqz v1, :cond_0

    :try_start_1
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->close(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 133
    :cond_0
    monitor-exit v0

    return-object p0

    .line 130
    :cond_1
    :try_start_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Return from the current exploration first"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 128
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Destination is outside the game\'s map range"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 127
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Enable DrWarp first"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 134
    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception p0

    :try_start_3
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->message(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v1, :cond_4

    :try_start_4
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->close(Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :cond_4
    monitor-exit v0

    return-object p0

    :goto_0
    if-eqz v1, :cond_5

    :try_start_5
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->close(Ljava/lang/Object;)V

    :cond_5
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 124
    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static write(Ljava/lang/Object;J[B)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 40
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-class v3, [B

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "write"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1, p3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 41
    return-void

    .line 40
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Game did not accept the request"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
