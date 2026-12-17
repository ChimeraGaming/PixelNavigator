.class public final Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;
.super Ljava/lang/Object;
.source "RetroArchSetupConnection.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;,
        Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;,
        Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;
    }
.end annotation


# static fields
.field private static final CONTENTLESS_STATUS:Ljava/lang/String; = "GET_STATUS CONTENTLESS"

.field private static final TRACKING_PORT:I = 0xd83b

.field private static final VERSION_REPLY:Ljava/util/regex/Pattern;


# instance fields
.field private final host:Ljava/net/InetAddress;

.field private final port:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    const-string v0, "(?:VERSION[ \\t]+)?[0-9]{1,9}\\.[0-9]{1,9}(?:\\.[0-9]{1,9})?(?:[_+-][A-Za-z0-9._+-]{1,40})?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->VERSION_REPLY:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    const-string v0, "127.0.0.1"

    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    const v1, 0xd83b

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;-><init>(Ljava/net/InetAddress;I)V

    return-void
.end method

.method public constructor <init>(Ljava/net/InetAddress;I)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->host:Ljava/net/InetAddress;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->port:I

    return-void
.end method

.method static availableVerificationPort()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    const-string v0, "127.0.0.1"

    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    .line 27
    new-instance v1, Ljava/net/DatagramSocket;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0}, Ljava/net/DatagramSocket;-><init>(ILjava/net/InetAddress;)V

    .line 28
    :try_start_0
    invoke-virtual {v1}, Ljava/net/DatagramSocket;->getLocalPort()I

    move-result v3

    const v4, 0xd83b

    if-eq v3, v4, :cond_0

    invoke-virtual {v1}, Ljava/net/DatagramSocket;->getLocalPort()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 32
    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    .line 28
    return v0

    .line 29
    :cond_0
    :try_start_1
    new-instance v3, Ljava/net/DatagramSocket;

    invoke-direct {v3, v2, v0}, Ljava/net/DatagramSocket;-><init>(ILjava/net/InetAddress;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 30
    :try_start_2
    invoke-virtual {v3}, Ljava/net/DatagramSocket;->getLocalPort()I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 31
    :try_start_3
    invoke-virtual {v3}, Ljava/net/DatagramSocket;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 32
    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    .line 30
    return v0

    .line 29
    :catchall_0
    move-exception v0

    :try_start_4
    invoke-virtual {v3}, Ljava/net/DatagramSocket;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    :try_start_5
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 27
    :catchall_2
    move-exception v0

    :try_start_6
    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
.end method

.method private static memoryReply(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;
    .locals 3

    .line 117
    if-nez p0, :cond_0

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->NONE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    return-object p0

    .line 118
    :cond_0
    const-string v0, "\\s+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 119
    array-length v0, p0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_4

    const/4 v0, 0x1

    aget-object v0, p0, v0

    const-string v1, "(?:0[xX])?0+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 120
    :cond_1
    const/4 v0, 0x2

    aget-object v1, p0, v0

    const-string v2, "-1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->NO_CORE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    return-object p0

    .line 121
    :cond_2
    aget-object p0, p0, v0

    const-string v0, "[0-9a-fA-F]{2}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->BYTE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    goto :goto_0

    :cond_3
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->INVALID:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    :goto_0
    return-object p0

    .line 119
    :cond_4
    :goto_1
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->INVALID:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    return-object p0
.end method

.method private request(Ljava/lang/String;Ljava/lang/String;ILjava/util/function/BooleanSupplier;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-interface {p4}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 46
    :cond_0
    new-instance v7, Ljava/net/DatagramSocket;

    invoke-direct {v7}, Ljava/net/DatagramSocket;-><init>()V

    .line 47
    move-object v0, p0

    move-object v1, v7

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    :try_start_0
    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->request(Ljava/net/DatagramSocket;Ljava/lang/String;Ljava/lang/String;ILjava/util/function/BooleanSupplier;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 48
    invoke-virtual {v7}, Ljava/net/DatagramSocket;->close()V

    .line 47
    return-object p1

    .line 46
    :catchall_0
    move-exception p1

    :try_start_1
    invoke-virtual {v7}, Ljava/net/DatagramSocket;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
.end method

.method private request(Ljava/net/DatagramSocket;Ljava/lang/String;Ljava/lang/String;ILjava/util/function/BooleanSupplier;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;)Ljava/lang/String;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p6

    invoke-interface/range {p5 .. p5}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    const/4 v5, 0x0

    if-eqz v0, :cond_0

    return-object v5

    .line 59
    :cond_0
    invoke-direct/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->send(Ljava/net/DatagramSocket;Ljava/lang/String;)V

    .line 60
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    move/from16 v0, p4

    int-to-long v8, v0

    const-wide/32 v10, 0xf4240

    mul-long/2addr v8, v10

    add-long/2addr v6, v8

    .line 61
    :goto_0
    invoke-interface/range {p5 .. p5}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    if-nez v0, :cond_8

    .line 62
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    sub-long v8, v6, v8

    div-long/2addr v8, v10

    .line 63
    const-wide/16 v12, 0x0

    cmp-long v0, v8, v12

    if-gtz v0, :cond_1

    return-object v5

    .line 64
    :cond_1
    const-wide/16 v12, 0x64

    invoke-static {v8, v9, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    const-wide/16 v12, 0x1

    invoke-static {v12, v13, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    long-to-int v0, v8

    invoke-virtual {v2, v0}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    .line 65
    const/16 v0, 0x1000

    new-array v8, v0, [B

    .line 66
    new-instance v9, Ljava/net/DatagramPacket;

    invoke-direct {v9, v8, v0}, Ljava/net/DatagramPacket;-><init>([BI)V

    .line 67
    :try_start_0
    invoke-virtual {v2, v9}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    .line 68
    invoke-virtual {v9}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->host:Ljava/net/InetAddress;

    invoke-virtual {v0, v8}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v8, 0x1

    if-eqz v0, :cond_7

    invoke-virtual {v9}, Ljava/net/DatagramPacket;->getPort()I

    move-result v0

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->port:I

    if-eq v0, v12, :cond_2

    move-object/from16 v12, p2

    goto :goto_3

    .line 72
    :cond_2
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v9}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v12

    invoke-virtual {v9}, Ljava/net/DatagramPacket;->getOffset()I

    move-result v13

    invoke-virtual {v9}, Ljava/net/DatagramPacket;->getLength()I

    move-result v9

    sget-object v14, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, v12, v13, v9, v14}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 73
    const-string v9, "VERSION"

    move-object/from16 v12, p2

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 74
    sget-object v9, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->VERSION_REPLY:Ljava/util/regex/Pattern;

    invoke-virtual {v9, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/regex/Matcher;->matches()Z

    move-result v9

    goto :goto_2

    .line 75
    :cond_3
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v13, " "

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    goto :goto_1

    :cond_4
    const/4 v9, 0x0

    goto :goto_2

    :cond_5
    :goto_1
    move v9, v8

    .line 76
    :goto_2
    if-eqz v9, :cond_6

    return-object v0

    .line 77
    :cond_6
    iget v0, v4, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    add-int/2addr v0, v8

    iput v0, v4, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    .line 78
    goto/16 :goto_0

    .line 68
    :cond_7
    move-object/from16 v12, p2

    .line 69
    :goto_3
    iget v0, v4, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    add-int/2addr v0, v8

    iput v0, v4, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    .line 70
    goto/16 :goto_0

    .line 67
    :catch_0
    move-exception v0

    move-object/from16 v12, p2

    goto/16 :goto_0

    .line 79
    :cond_8
    return-object v5
.end method

.method private send(Ljava/net/DatagramSocket;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    .line 53
    new-instance v0, Ljava/net/DatagramPacket;

    array-length v1, p2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->host:Ljava/net/InetAddress;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->port:I

    invoke-direct {v0, p2, v1, v2, v3}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {p1, v0}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    .line 54
    return-void
.end method

.method private static statusReply(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 125
    const-string v0, "GET_STATUS CONTENTLESS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "contentless"

    return-object p0

    .line 126
    :cond_0
    const-string v0, "GET_STATUS ERROR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "error"

    return-object p0

    .line 127
    :cond_1
    const-string v0, "GET_STATUS PLAYING"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "GET_STATUS PAUSED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    .line 128
    :cond_2
    const-string p0, "replied"

    return-object p0

    .line 127
    :cond_3
    :goto_0
    const-string p0, "content_loaded"

    return-object p0
.end method


# virtual methods
.method public alreadyRunning(Ljava/util/function/BooleanSupplier;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;

    const/4 v0, 0x0

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$1;)V

    .line 98
    const-string v2, "VERSION"

    const/16 v3, 0xb4

    const-string v1, "VERSION"

    move-object v0, p0

    move-object v4, p1

    move-object v5, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->request(Ljava/lang/String;Ljava/lang/String;ILjava/util/function/BooleanSupplier;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;)Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x1

    if-eqz v0, :cond_0

    .line 99
    const-string p1, "setup prelaunch=version_replied"

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 100
    return v7

    .line 102
    :cond_0
    invoke-interface {p1}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v2, "GET_STATUS"

    const/16 v3, 0xb4

    const-string v1, "GET_STATUS"

    move-object v0, p0

    move-object v4, p1

    move-object v5, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->request(Ljava/lang/String;Ljava/lang/String;ILjava/util/function/BooleanSupplier;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 103
    const-string p1, "setup prelaunch=status_replied"

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 104
    return v7

    .line 106
    :cond_1
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setup prelaunch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "cancelled"

    goto :goto_0

    .line 108
    :cond_2
    iget p1, v6, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez p1, :cond_3

    const-string p1, "reply_rejected"

    goto :goto_0

    :cond_3
    const-string p1, "no_reply"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " rejected_format_packets="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " wrong_endpoint_packets="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 107
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 111
    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method quitVerifiedContentless(Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Z
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->host:Ljava/net/InetAddress;

    invoke-virtual {v0}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->port:I

    if-lez v0, :cond_5

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->port:I

    const v2, 0xd83b

    if-eq v0, v2, :cond_5

    invoke-interface {p2}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 85
    :cond_0
    new-instance v0, Ljava/net/DatagramSocket;

    invoke-direct {v0}, Ljava/net/DatagramSocket;-><init>()V

    .line 86
    :try_start_0
    new-instance v9, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;

    const/4 v2, 0x0

    invoke-direct {v9, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$1;)V

    .line 87
    const-string v4, "VERSION"

    const-string v5, "VERSION"

    const/16 v6, 0xf0

    move-object v2, p0

    move-object v3, v0

    move-object v7, p2

    move-object v8, v9

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->request(Ljava/net/DatagramSocket;Ljava/lang/String;Ljava/lang/String;ILjava/util/function/BooleanSupplier;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;)Ljava/lang/String;

    move-result-object v2

    .line 88
    if-eqz v2, :cond_4

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->supportedVersion(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 89
    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->sameVersion(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    .line 90
    :cond_1
    const-string v4, "GET_STATUS"

    const-string v5, "GET_STATUS"

    const/16 v6, 0xf0

    move-object v2, p0

    move-object v3, v0

    move-object v7, p2

    move-object v8, v9

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->request(Ljava/net/DatagramSocket;Ljava/lang/String;Ljava/lang/String;ILjava/util/function/BooleanSupplier;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;)Ljava/lang/String;

    move-result-object p1

    .line 91
    const-string v2, "GET_STATUS CONTENTLESS"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {p2}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    .line 92
    :cond_2
    const-string p1, "QUIT"

    invoke-direct {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->send(Ljava/net/DatagramSocket;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    nop

    .line 94
    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    .line 93
    const/4 p1, 0x1

    return p1

    .line 94
    :cond_3
    :goto_0
    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    .line 91
    return v1

    .line 89
    :cond_4
    :goto_1
    nop

    .line 94
    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    .line 89
    return v1

    .line 85
    :catchall_0
    move-exception p1

    :try_start_1
    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1

    .line 84
    :cond_5
    :goto_3
    return v1
.end method

.method public request(Ljava/lang/String;Ljava/lang/String;ILjava/util/function/BooleanSupplier;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;

    const/4 v0, 0x0

    invoke-direct {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$1;)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->request(Ljava/lang/String;Ljava/lang/String;ILjava/util/function/BooleanSupplier;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public verify(Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 132
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->verifySession(Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;

    move-result-object p1

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;->error:Ljava/lang/String;

    return-object p1
.end method

.method verifySession(Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;
    .locals 101
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 149
    const-string v1, " elapsed_ms="

    const-string v2, " first_reply_round_memory="

    const-string v3, " first_reply_round_status="

    const-string v4, " first_reply_round_version="

    const-string v5, " wrong_endpoint_packets="

    const-string v6, " rejected_format_packets_memory="

    const-string v7, " rejected_format_packets_status="

    const-string v8, " rejected_format_packets_version="

    const-string v9, " version_format="

    const-string v10, " last_probe="

    const-string v11, " attempts="

    const-string v12, " memory="

    const-string v13, " status="

    const-string v14, " version="

    const-string v15, "setup connection="

    const-string v16, "reply_rejected"

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v17

    .line 150
    const-wide v19, 0x165a0bc00L

    add-long v19, v17, v19

    .line 151
    const-string v21, "probe_error"

    .line 152
    nop

    .line 153
    nop

    .line 154
    nop

    .line 155
    nop

    .line 156
    nop

    .line 157
    nop

    .line 158
    nop

    .line 159
    nop

    .line 160
    nop

    .line 161
    move-object/from16 v28, v1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;

    const/4 v0, 0x0

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$1;)V

    .line 162
    move-object/from16 v29, v2

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;

    invoke-direct {v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$1;)V

    .line 163
    move-object/from16 v30, v3

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;

    invoke-direct {v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;-><init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$1;)V

    move-object/from16 v31, v4

    const-string v4, "no_reply"

    move-object/from16 v32, v5

    const-string v5, "not_sent"

    const/16 v22, 0x0

    const-string v23, "none"

    move-object/from16 v41, v4

    move-object/from16 v33, v5

    move-object/from16 v34, v6

    move-object/from16 v39, v7

    move-object/from16 v40, v8

    move/from16 v6, v22

    move/from16 v35, v6

    move/from16 v36, v35

    move-object/from16 v37, v23

    move-object/from16 v38, v37

    move-object v7, v0

    move-object/from16 v8, v33

    move/from16 v5, v36

    .line 165
    :goto_0
    const-wide/32 v42, 0xf4240

    :try_start_0
    invoke-interface/range {p2 .. p2}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v22
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_22

    if-nez v22, :cond_24

    :try_start_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v22
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1c

    cmp-long v22, v22, v19

    if-gez v22, :cond_24

    .line 166
    add-int/lit8 v5, v5, 0x1

    .line 167
    move-object/from16 v44, v9

    :try_start_2
    const-string v9, "version"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1b

    .line 168
    :try_start_3
    const-string v23, "VERSION"

    const-string v24, "VERSION"

    const/16 v25, 0xf0

    move-object/from16 v22, p0

    move-object/from16 v26, p2

    move-object/from16 v27, v1

    invoke-direct/range {v22 .. v27}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->request(Ljava/lang/String;Ljava/lang/String;ILjava/util/function/BooleanSupplier;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;)Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1a

    .line 169
    if-eqz v0, :cond_1d

    .line 170
    if-nez v6, :cond_0

    move v6, v5

    .line 171
    :cond_0
    move-object/from16 v22, v9

    :try_start_4
    const-string v9, "VERSION"

    invoke-virtual {v0, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_15

    if-eqz v9, :cond_1

    :try_start_5
    const-string v9, "prefixed"
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_3

    .line 215
    :catchall_0
    move-exception v0

    move-object/from16 v19, v0

    move v0, v5

    move-object v9, v10

    move-object/from16 v5, v22

    move-object/from16 v96, v28

    move-object/from16 v95, v29

    move-object/from16 v94, v30

    move-object/from16 v93, v31

    move/from16 v97, v35

    move/from16 v98, v36

    move-object/from16 v99, v38

    :goto_1
    move v10, v6

    move-object/from16 v6, v21

    :goto_2
    move-object/from16 v100, v8

    move-object v8, v7

    move-object/from16 v7, v100

    goto/16 :goto_32

    .line 171
    :cond_1
    :try_start_6
    const-string v9, "bare"
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_15

    .line 172
    :goto_3
    :try_start_7
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->supportedVersion(Ljava/lang/String;)Z

    move-result v23
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_14

    if-nez v23, :cond_7

    .line 173
    :try_start_8
    const-string v41, "unsupported"
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 174
    move-object/from16 v37, v9

    :try_start_9
    const-string v9, "version_rejected"
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 175
    :try_start_a
    const-string v0, "This RetroArch does not meet the required Nightly version. Nightly 1.22.2 or newer is required."

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;->access$100(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 215
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v19

    if-eqz v19, :cond_6

    .line 216
    if-nez v7, :cond_2

    move-object/from16 p1, v0

    move-object/from16 v45, v10

    move-object/from16 v0, v33

    goto :goto_4

    .line 217
    :cond_2
    move-object/from16 p1, v0

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->name()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v45, v10

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 218
    :goto_4
    if-nez v6, :cond_3

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v10, :cond_3

    move-object/from16 v10, v16

    goto :goto_5

    .line 219
    :cond_3
    move-object/from16 v10, v41

    :goto_5
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v4, :cond_4

    move-object/from16 v8, v16

    .line 220
    :cond_4
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->NONE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    if-ne v7, v4, :cond_5

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v4, :cond_5

    move-object/from16 v0, v16

    .line 221
    :cond_5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v10, v45

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v22

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v44

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v37

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v40

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v39

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v34

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v32

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    add-int/2addr v1, v2

    iget v2, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v35

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v36

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 231
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    sub-long v1, v1, v17

    div-long v1, v1, v42

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 221
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    goto :goto_6

    .line 215
    :cond_6
    move-object/from16 p1, v0

    .line 175
    :goto_6
    return-object p1

    .line 215
    :catchall_1
    move-exception v0

    move-object/from16 p1, v9

    move-object/from16 v9, v22

    move-object/from16 v57, v28

    move-object/from16 v56, v29

    move-object/from16 v55, v30

    move-object/from16 v54, v31

    move-object/from16 v53, v32

    move-object/from16 v52, v34

    move/from16 v46, v35

    move/from16 v47, v36

    move-object/from16 v48, v37

    move-object/from16 v51, v39

    move-object/from16 v50, v40

    move-object/from16 v49, v44

    move-object/from16 v19, v0

    move v0, v5

    move-object v5, v9

    move-object v9, v10

    move/from16 v97, v46

    move/from16 v98, v47

    move-object/from16 v99, v48

    move-object/from16 v93, v54

    move-object/from16 v94, v55

    move-object/from16 v95, v56

    move-object/from16 v96, v57

    :goto_7
    move v10, v6

    move-object/from16 v6, p1

    goto/16 :goto_2

    :catchall_2
    move-exception v0

    move-object/from16 v9, v22

    move-object/from16 v57, v28

    move-object/from16 v56, v29

    move-object/from16 v55, v30

    move-object/from16 v54, v31

    move-object/from16 v53, v32

    move-object/from16 v52, v34

    move/from16 v46, v35

    move/from16 v47, v36

    move-object/from16 v48, v37

    goto :goto_8

    :catchall_3
    move-exception v0

    move-object/from16 v48, v9

    move-object/from16 v9, v22

    move-object/from16 v57, v28

    move-object/from16 v56, v29

    move-object/from16 v55, v30

    move-object/from16 v54, v31

    move-object/from16 v53, v32

    move-object/from16 v52, v34

    move/from16 v46, v35

    move/from16 v47, v36

    :goto_8
    move-object/from16 v51, v39

    move-object/from16 v50, v40

    move-object/from16 v49, v44

    move-object/from16 v19, v0

    move v0, v5

    move-object v5, v9

    move-object v9, v10

    move/from16 v97, v46

    move/from16 v98, v47

    move-object/from16 v99, v48

    move-object/from16 v93, v54

    move-object/from16 v94, v55

    move-object/from16 v95, v56

    move-object/from16 v96, v57

    goto/16 :goto_1

    .line 177
    :cond_7
    move-object/from16 v48, v9

    move-object/from16 v9, v22

    move-object/from16 v57, v28

    move-object/from16 v56, v29

    move-object/from16 v55, v30

    move-object/from16 v54, v31

    move-object/from16 v53, v32

    move-object/from16 v52, v34

    move/from16 v46, v35

    move/from16 v47, v36

    move-object/from16 v51, v39

    move-object/from16 v50, v40

    move-object/from16 v49, v44

    move-object/from16 v9, p1

    :try_start_b
    invoke-static {v9, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->sameVersion(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_13

    if-nez v0, :cond_d

    .line 178
    :try_start_c
    const-string v41, "mismatch"

    .line 179
    const-string v9, "version_rejected"
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 180
    :try_start_d
    const-string v0, "A different RetroArch version answered. Quit all RetroArch sessions, then retry the selected Nightly."

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;->access$100(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 215
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v19

    if-eqz v19, :cond_c

    .line 216
    if-nez v7, :cond_8

    move-object/from16 p1, v0

    move-object/from16 v45, v10

    move-object/from16 v0, v33

    goto :goto_9

    .line 217
    :cond_8
    move-object/from16 p1, v0

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->name()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v45, v10

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 218
    :goto_9
    if-nez v6, :cond_9

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v10, :cond_9

    move-object/from16 v10, v16

    goto :goto_a

    .line 219
    :cond_9
    move-object/from16 v10, v41

    :goto_a
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v4, :cond_a

    move-object/from16 v8, v16

    .line 220
    :cond_a
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->NONE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    if-ne v7, v4, :cond_b

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v4, :cond_b

    move-object/from16 v0, v16

    .line 221
    :cond_b
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v10, v45

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v22

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v49

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v48

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v50

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v51

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v52

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v53

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    add-int/2addr v1, v2

    iget v2, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v54

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v55

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v46

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v56

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v47

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v57

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 231
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    sub-long v1, v1, v17

    div-long v1, v1, v42

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 221
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    goto :goto_b

    .line 215
    :cond_c
    move-object/from16 p1, v0

    .line 180
    :goto_b
    return-object p1

    .line 215
    :catchall_4
    move-exception v0

    move-object/from16 p1, v9

    move-object/from16 v45, v10

    move/from16 v9, v46

    move/from16 v10, v47

    move-object/from16 v58, v48

    move-object/from16 v59, v49

    move-object/from16 v60, v50

    move-object/from16 v61, v51

    move-object/from16 v62, v52

    move-object/from16 v63, v53

    move-object/from16 v64, v54

    move-object/from16 v65, v55

    move-object/from16 v66, v56

    move-object/from16 v67, v57

    move-object/from16 v19, v0

    move v0, v5

    move/from16 v97, v9

    move/from16 v98, v10

    move-object/from16 v5, v22

    move-object/from16 v9, v45

    move-object/from16 v99, v58

    move-object/from16 v44, v59

    move-object/from16 v40, v60

    move-object/from16 v39, v61

    move-object/from16 v34, v62

    move-object/from16 v32, v63

    move-object/from16 v93, v64

    move-object/from16 v94, v65

    move-object/from16 v95, v66

    move-object/from16 v96, v67

    goto/16 :goto_7

    :catchall_5
    move-exception v0

    move-object/from16 v45, v10

    move/from16 v9, v46

    move/from16 v10, v47

    move-object/from16 v58, v48

    move-object/from16 v59, v49

    move-object/from16 v60, v50

    move-object/from16 v61, v51

    move-object/from16 v62, v52

    move-object/from16 v63, v53

    move-object/from16 v64, v54

    move-object/from16 v65, v55

    move-object/from16 v66, v56

    move-object/from16 v67, v57

    move-object/from16 v19, v0

    move v0, v5

    move/from16 v97, v9

    move/from16 v98, v10

    move-object/from16 v5, v22

    :goto_c
    move-object/from16 v9, v45

    move-object/from16 v99, v58

    move-object/from16 v44, v59

    move-object/from16 v40, v60

    move-object/from16 v39, v61

    move-object/from16 v34, v62

    move-object/from16 v32, v63

    move-object/from16 v93, v64

    move-object/from16 v94, v65

    move-object/from16 v95, v66

    move-object/from16 v96, v67

    goto/16 :goto_1

    .line 182
    :cond_d
    move-object/from16 v45, v10

    move/from16 v9, v46

    move/from16 v10, v47

    move-object/from16 v58, v48

    move-object/from16 v59, v49

    move-object/from16 v60, v50

    move-object/from16 v61, v51

    move-object/from16 v62, v52

    move-object/from16 v63, v53

    move-object/from16 v64, v54

    move-object/from16 v65, v55

    move-object/from16 v66, v56

    move-object/from16 v67, v57

    :try_start_e
    const-string v41, "matched"

    .line 183
    const-string v37, "status"
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_12

    .line 184
    :try_start_f
    const-string v23, "GET_STATUS"

    const-string v24, "GET_STATUS"

    const/16 v25, 0xf0

    move-object/from16 v22, p0

    move-object/from16 v26, p2

    move-object/from16 v27, v2

    invoke-direct/range {v22 .. v27}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->request(Ljava/lang/String;Ljava/lang/String;ILjava/util/function/BooleanSupplier;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;)Ljava/lang/String;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_11

    .line 185
    if-eqz v0, :cond_f

    .line 186
    if-nez v9, :cond_e

    move/from16 v35, v5

    goto :goto_d

    :cond_e
    move/from16 v35, v9

    .line 187
    :goto_d
    :try_start_10
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->statusReply(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    move/from16 v9, v35

    goto :goto_e

    .line 215
    :catchall_6
    move-exception v0

    move-object/from16 v19, v0

    move v0, v5

    move/from16 v98, v10

    move/from16 v97, v35

    move-object/from16 v5, v37

    goto :goto_c

    .line 188
    :cond_f
    move/from16 v46, v9

    move-object/from16 v9, v33

    :try_start_11
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v22
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_10

    if-eqz v22, :cond_10

    move-object v8, v4

    :cond_10
    move-object/from16 v33, v9

    move/from16 v9, v46

    .line 189
    :goto_e
    move/from16 v28, v9

    :try_start_12
    const-string v9, "memory"
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_f

    .line 190
    :try_start_13
    const-string v23, "READ_CORE_MEMORY 0 1"

    const-string v24, "READ_CORE_MEMORY"

    const/16 v25, 0xf0

    move-object/from16 v22, p0

    move-object/from16 v26, p2

    move-object/from16 v27, v3

    invoke-direct/range {v22 .. v27}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->request(Ljava/lang/String;Ljava/lang/String;ILjava/util/function/BooleanSupplier;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;)Ljava/lang/String;

    move-result-object v22
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_e

    move-object/from16 v23, v9

    :try_start_14
    invoke-static/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;->memoryReply(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    move-result-object v9
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_d

    .line 192
    if-nez v10, :cond_11

    move/from16 v47, v10

    :try_start_15
    sget-object v10, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->NONE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_7

    if-eq v9, v10, :cond_12

    move v10, v5

    goto :goto_10

    .line 215
    :catchall_7
    move-exception v0

    move-object/from16 v19, v0

    move v0, v5

    move v10, v6

    move-object/from16 v6, v21

    move-object/from16 v5, v23

    move/from16 v97, v28

    move-object/from16 v9, v45

    move/from16 v98, v47

    :goto_f
    move-object/from16 v99, v58

    move-object/from16 v44, v59

    move-object/from16 v40, v60

    move-object/from16 v39, v61

    move-object/from16 v34, v62

    move-object/from16 v32, v63

    move-object/from16 v93, v64

    move-object/from16 v94, v65

    move-object/from16 v95, v66

    move-object/from16 v96, v67

    goto/16 :goto_2

    .line 192
    :cond_11
    move/from16 v47, v10

    .line 193
    :cond_12
    move/from16 v10, v47

    :goto_10
    move/from16 v22, v10

    :try_start_16
    sget-object v10, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->NONE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_c

    if-ne v9, v10, :cond_13

    if-nez v7, :cond_14

    :cond_13
    move-object v7, v9

    .line 195
    :cond_14
    if-eqz v0, :cond_1c

    :try_start_17
    sget-object v10, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->NO_CORE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_b

    if-eq v9, v10, :cond_16

    :try_start_18
    sget-object v10, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->BYTE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_8

    if-ne v9, v10, :cond_15

    goto :goto_11

    :cond_15
    move/from16 v25, v6

    move-object/from16 v26, v7

    move/from16 v47, v22

    move-object/from16 v22, v23

    move/from16 v46, v28

    move-object/from16 v9, v45

    move-object/from16 v48, v58

    move-object/from16 v10, v59

    move-object/from16 v6, v62

    move-object/from16 v32, v63

    move-object/from16 v68, v64

    move-object/from16 v69, v65

    move-object/from16 v70, v66

    move-object/from16 v71, v67

    const/4 v0, 0x0

    move v7, v5

    move-object/from16 v23, v8

    move-object/from16 v5, v60

    move-object/from16 v8, v61

    goto/16 :goto_15

    .line 215
    :catchall_8
    move-exception v0

    move-object/from16 v19, v0

    move v0, v5

    move v10, v6

    move-object/from16 v6, v21

    move/from16 v98, v22

    move-object/from16 v5, v23

    move/from16 v97, v28

    move-object/from16 v9, v45

    goto :goto_f

    .line 196
    :cond_16
    :goto_11
    :try_start_19
    const-string v9, "passed"
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_b

    .line 197
    :try_start_1a
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_a

    move/from16 v24, v5

    :try_start_1b
    const-string v5, "GET_STATUS CONTENTLESS"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v5, 0x0

    invoke-direct {v10, v5, v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;-><init>(Ljava/lang/String;ZLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$1;)V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_9

    .line 215
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 216
    if-nez v7, :cond_17

    move-object/from16 v5, v33

    goto :goto_12

    .line 217
    :cond_17
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->name()Ljava/lang/String;

    move-result-object v0

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 218
    :goto_12
    if-nez v6, :cond_18

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v0, :cond_18

    move-object/from16 v0, v16

    goto :goto_13

    .line 219
    :cond_18
    move-object/from16 v0, v41

    :goto_13
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v4, :cond_19

    move-object/from16 v8, v16

    .line 220
    :cond_19
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->NONE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    if-ne v7, v4, :cond_1a

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v4, :cond_1a

    move-object/from16 v5, v16

    .line 221
    :cond_1a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v5, v24

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v45

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v23

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v59

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v58

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v60

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v61

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v62

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v63

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    add-int/2addr v1, v2

    iget v2, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v64

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v65

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v66

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v67

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 231
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    sub-long v1, v1, v17

    div-long v1, v1, v42

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 221
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 197
    :cond_1b
    return-object v10

    .line 215
    :catchall_9
    move-exception v0

    goto :goto_14

    :catchall_a
    move-exception v0

    move/from16 v24, v5

    :goto_14
    move/from16 v25, v6

    move-object/from16 v26, v7

    move-object/from16 p1, v9

    move/from16 v47, v22

    move-object/from16 v22, v23

    move/from16 v46, v28

    move-object/from16 v9, v45

    move-object/from16 v48, v58

    move-object/from16 v10, v59

    move-object/from16 v5, v60

    move-object/from16 v6, v62

    move-object/from16 v7, v63

    move-object/from16 v68, v64

    move-object/from16 v69, v65

    move-object/from16 v70, v66

    move-object/from16 v71, v67

    move-object/from16 v23, v8

    move-object/from16 v8, v61

    move-object/from16 v19, v0

    move-object/from16 v40, v5

    move-object/from16 v34, v6

    move-object/from16 v32, v7

    move-object/from16 v39, v8

    move-object/from16 v44, v10

    move-object/from16 v5, v22

    move-object/from16 v7, v23

    move/from16 v0, v24

    move/from16 v10, v25

    move-object/from16 v8, v26

    move/from16 v97, v46

    move/from16 v98, v47

    move-object/from16 v99, v48

    move-object/from16 v93, v68

    move-object/from16 v94, v69

    move-object/from16 v95, v70

    move-object/from16 v96, v71

    goto/16 :goto_2b

    :catchall_b
    move-exception v0

    move/from16 v24, v5

    move/from16 v25, v6

    move-object/from16 v26, v7

    move/from16 v47, v22

    move-object/from16 v22, v23

    move/from16 v46, v28

    move-object/from16 v9, v45

    move-object/from16 v48, v58

    move-object/from16 v10, v59

    move-object/from16 v5, v60

    move-object/from16 v6, v62

    move-object/from16 v7, v63

    move-object/from16 v68, v64

    move-object/from16 v69, v65

    move-object/from16 v70, v66

    move-object/from16 v71, v67

    move-object/from16 v23, v8

    move-object/from16 v8, v61

    move-object/from16 v19, v0

    move-object/from16 v40, v5

    move-object/from16 v34, v6

    move-object/from16 v32, v7

    move-object/from16 v39, v8

    move-object/from16 v44, v10

    move-object/from16 v6, v21

    move-object/from16 v5, v22

    move-object/from16 v7, v23

    move/from16 v0, v24

    move/from16 v10, v25

    move-object/from16 v8, v26

    move/from16 v97, v46

    move/from16 v98, v47

    move-object/from16 v99, v48

    move-object/from16 v93, v68

    move-object/from16 v94, v69

    move-object/from16 v95, v70

    move-object/from16 v96, v71

    goto/16 :goto_32

    .line 195
    :cond_1c
    move/from16 v25, v6

    move-object/from16 v26, v7

    move/from16 v47, v22

    move-object/from16 v22, v23

    move/from16 v46, v28

    move-object/from16 v9, v45

    move-object/from16 v48, v58

    move-object/from16 v10, v59

    move-object/from16 v6, v62

    move-object/from16 v32, v63

    move-object/from16 v68, v64

    move-object/from16 v69, v65

    move-object/from16 v70, v66

    move-object/from16 v71, v67

    const/4 v0, 0x0

    move v7, v5

    move-object/from16 v23, v8

    move-object/from16 v5, v60

    move-object/from16 v8, v61

    .line 200
    :goto_15
    move-object/from16 v40, v5

    move-object/from16 v34, v6

    move-object/from16 v39, v8

    move-object/from16 v44, v10

    move-object/from16 v10, v22

    move-object/from16 v5, v23

    move/from16 v6, v25

    move-object/from16 v8, v26

    move/from16 v75, v46

    move/from16 v76, v47

    move-object/from16 v77, v48

    goto/16 :goto_1e

    .line 215
    :catchall_c
    move-exception v0

    move/from16 v25, v6

    move-object/from16 v72, v7

    move/from16 v47, v22

    goto :goto_16

    :catchall_d
    move-exception v0

    move/from16 v25, v6

    move-object/from16 v72, v7

    move/from16 v47, v10

    :goto_16
    move-object/from16 v22, v23

    move/from16 v46, v28

    move-object/from16 v9, v45

    move-object/from16 v48, v58

    move-object/from16 v10, v59

    move-object/from16 v6, v62

    move-object/from16 v32, v63

    move-object/from16 v68, v64

    move-object/from16 v69, v65

    move-object/from16 v70, v66

    move-object/from16 v71, v67

    move v7, v5

    move-object/from16 v23, v8

    move-object/from16 v5, v60

    move-object/from16 v8, v61

    goto :goto_17

    :catchall_e
    move-exception v0

    move/from16 v25, v6

    move-object/from16 v72, v7

    move-object/from16 v23, v8

    move-object/from16 v22, v9

    move/from16 v47, v10

    move/from16 v46, v28

    move-object/from16 v9, v45

    move-object/from16 v48, v58

    move-object/from16 v10, v59

    move-object/from16 v8, v61

    move-object/from16 v6, v62

    move-object/from16 v32, v63

    move-object/from16 v68, v64

    move-object/from16 v69, v65

    move-object/from16 v70, v66

    move-object/from16 v71, v67

    move v7, v5

    move-object/from16 v5, v60

    :goto_17
    move-object/from16 v19, v0

    move-object/from16 v40, v5

    move-object/from16 v34, v6

    move v0, v7

    move-object/from16 v39, v8

    move-object/from16 v44, v10

    move-object/from16 v6, v21

    move-object/from16 v5, v22

    move-object/from16 v7, v23

    move/from16 v10, v25

    goto :goto_18

    :catchall_f
    move-exception v0

    move/from16 v25, v6

    move-object/from16 v72, v7

    move-object/from16 v23, v8

    move/from16 v47, v10

    move/from16 v46, v28

    move-object/from16 v9, v45

    move-object/from16 v48, v58

    move-object/from16 v10, v59

    move-object/from16 v8, v61

    move-object/from16 v6, v62

    move-object/from16 v32, v63

    move-object/from16 v68, v64

    move-object/from16 v69, v65

    move-object/from16 v70, v66

    move-object/from16 v71, v67

    move v7, v5

    move-object/from16 v5, v60

    move-object/from16 v19, v0

    move-object/from16 v40, v5

    move-object/from16 v34, v6

    move v0, v7

    move-object/from16 v39, v8

    move-object/from16 v44, v10

    move-object/from16 v6, v21

    move-object/from16 v7, v23

    move/from16 v10, v25

    move-object/from16 v5, v37

    :goto_18
    move/from16 v97, v46

    move/from16 v98, v47

    move-object/from16 v99, v48

    move-object/from16 v93, v68

    move-object/from16 v94, v69

    move-object/from16 v95, v70

    move-object/from16 v96, v71

    move-object/from16 v8, v72

    goto/16 :goto_32

    :catchall_10
    move-exception v0

    move/from16 v25, v6

    move-object/from16 v72, v7

    move-object/from16 v73, v8

    move-object/from16 v33, v9

    goto :goto_19

    :catchall_11
    move-exception v0

    move/from16 v25, v6

    move-object/from16 v72, v7

    move-object/from16 v73, v8

    move/from16 v46, v9

    :goto_19
    move/from16 v47, v10

    move-object/from16 v9, v45

    move-object/from16 v48, v58

    move-object/from16 v10, v59

    move-object/from16 v8, v61

    move-object/from16 v6, v62

    move-object/from16 v32, v63

    move-object/from16 v68, v64

    move-object/from16 v69, v65

    move-object/from16 v70, v66

    move-object/from16 v71, v67

    move v7, v5

    move-object/from16 v5, v60

    move-object/from16 v19, v0

    move-object/from16 v40, v5

    move-object/from16 v34, v6

    move v0, v7

    move-object/from16 v39, v8

    move-object/from16 v44, v10

    move-object/from16 v6, v21

    move/from16 v10, v25

    move-object/from16 v5, v37

    goto/16 :goto_1c

    :catchall_12
    move-exception v0

    move/from16 v25, v6

    move-object/from16 v72, v7

    move-object/from16 v73, v8

    move/from16 v46, v9

    move/from16 v47, v10

    move-object/from16 v9, v45

    move-object/from16 v48, v58

    move-object/from16 v10, v59

    move-object/from16 v8, v61

    move-object/from16 v6, v62

    move-object/from16 v32, v63

    move-object/from16 v68, v64

    move-object/from16 v69, v65

    move-object/from16 v70, v66

    move-object/from16 v71, v67

    move v7, v5

    move-object/from16 v5, v60

    goto :goto_1a

    :catchall_13
    move-exception v0

    move/from16 v25, v6

    move-object/from16 v72, v7

    move-object/from16 v73, v8

    move-object v9, v10

    move-object/from16 v10, v49

    move-object/from16 v8, v51

    move-object/from16 v6, v52

    move-object/from16 v32, v53

    move-object/from16 v68, v54

    move-object/from16 v69, v55

    move-object/from16 v70, v56

    move-object/from16 v71, v57

    move v7, v5

    move-object/from16 v5, v50

    :goto_1a
    move-object/from16 v19, v0

    move-object/from16 v40, v5

    move-object/from16 v34, v6

    move v0, v7

    move-object/from16 v39, v8

    move-object/from16 v44, v10

    goto :goto_1b

    :catchall_14
    move-exception v0

    move/from16 v25, v6

    move-object/from16 v72, v7

    move-object/from16 v73, v8

    move-object/from16 v48, v9

    move-object v9, v10

    move-object/from16 v71, v28

    move-object/from16 v70, v29

    move-object/from16 v69, v30

    move-object/from16 v68, v31

    move-object/from16 v6, v34

    move/from16 v46, v35

    move/from16 v47, v36

    move-object/from16 v8, v39

    move-object/from16 v10, v44

    move v7, v5

    move-object/from16 v5, v40

    move-object/from16 v19, v0

    move v0, v7

    :goto_1b
    move-object/from16 v6, v21

    move-object/from16 v5, v22

    move/from16 v10, v25

    :goto_1c
    move/from16 v97, v46

    move/from16 v98, v47

    move-object/from16 v99, v48

    goto :goto_1d

    :catchall_15
    move-exception v0

    move/from16 v25, v6

    move-object/from16 v72, v7

    move-object/from16 v73, v8

    move-object v9, v10

    move-object/from16 v71, v28

    move-object/from16 v70, v29

    move-object/from16 v69, v30

    move-object/from16 v68, v31

    move-object/from16 v6, v34

    move/from16 v46, v35

    move/from16 v47, v36

    move-object/from16 v8, v39

    move-object/from16 v10, v44

    move v7, v5

    move-object/from16 v5, v40

    move-object/from16 v19, v0

    move v0, v7

    move-object/from16 v6, v21

    move-object/from16 v5, v22

    move/from16 v10, v25

    move-object/from16 v99, v38

    move/from16 v97, v46

    move/from16 v98, v47

    :goto_1d
    move-object/from16 v93, v68

    move-object/from16 v94, v69

    move-object/from16 v95, v70

    move-object/from16 v96, v71

    move-object/from16 v8, v72

    move-object/from16 v7, v73

    goto/16 :goto_32

    .line 169
    :cond_1d
    move/from16 v74, v6

    move-object/from16 v72, v7

    move-object/from16 v73, v8

    move-object/from16 v22, v9

    move-object v9, v10

    move-object/from16 v71, v28

    move-object/from16 v70, v29

    move-object/from16 v69, v30

    move-object/from16 v68, v31

    move-object/from16 v6, v34

    move/from16 v46, v35

    move/from16 v47, v36

    move-object/from16 v8, v39

    move-object/from16 v10, v44

    const/4 v0, 0x0

    move v7, v5

    move-object/from16 v5, v40

    move-object/from16 v10, v22

    move-object/from16 v77, v38

    move/from16 v75, v46

    move/from16 v76, v47

    move-object/from16 v8, v72

    move-object/from16 v5, v73

    move/from16 v6, v74

    .line 200
    :goto_1e
    :try_start_1c
    invoke-interface/range {p2 .. p2}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v22
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_19

    if-nez v22, :cond_23

    .line 201
    const-wide/16 v22, 0x3c

    :try_start_1d
    invoke-static/range {v22 .. v23}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1d
    .catch Ljava/lang/InterruptedException; {:try_start_1d .. :try_end_1d} :catch_0
    .catchall {:try_start_1d .. :try_end_1d} :catchall_16

    .line 205
    move-object/from16 v23, v5

    move/from16 v24, v6

    move/from16 v25, v7

    move-object/from16 v26, v8

    move-object/from16 v22, v10

    move-object/from16 v10, v32

    move-object/from16 v8, v34

    move-object/from16 v7, v39

    move-object/from16 v6, v40

    move-object/from16 v5, v44

    move-object/from16 v78, v68

    move-object/from16 v79, v69

    move-object/from16 v80, v70

    move-object/from16 v81, v71

    move/from16 v46, v75

    move/from16 v47, v76

    move-object/from16 v48, v77

    goto/16 :goto_22

    .line 215
    :catchall_16
    move-exception v0

    move-object/from16 v19, v0

    move v0, v7

    move-object/from16 v93, v68

    move-object/from16 v94, v69

    move-object/from16 v95, v70

    move-object/from16 v96, v71

    move/from16 v97, v75

    move/from16 v98, v76

    move-object/from16 v99, v77

    move-object v7, v5

    move-object v5, v10

    move v10, v6

    goto/16 :goto_2c

    .line 201
    :catch_0
    move-exception v0

    .line 202
    :try_start_1e
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_19

    .line 203
    move-object/from16 v22, v10

    :try_start_1f
    const-string v10, "cancelled"
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_18

    .line 204
    :try_start_20
    const-string v0, "Setup was closed."

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;->access$100(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;

    move-result-object v0
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_17

    .line 215
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v19

    if-eqz v19, :cond_22

    .line 216
    if-nez v8, :cond_1e

    move-object/from16 p1, v0

    move-object/from16 v45, v9

    move-object/from16 v0, v33

    goto :goto_1f

    .line 217
    :cond_1e
    move-object/from16 p1, v0

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->name()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v45, v9

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 218
    :goto_1f
    if-nez v6, :cond_1f

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v9, :cond_1f

    move-object/from16 v9, v16

    goto :goto_20

    .line 219
    :cond_1f
    move-object/from16 v9, v41

    :goto_20
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_20

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v4, :cond_20

    move-object/from16 v5, v16

    .line 220
    :cond_20
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->NONE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    if-ne v8, v4, :cond_21

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v4, :cond_21

    move-object/from16 v0, v16

    .line 221
    :cond_21
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v9, v45

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v22

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v44

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v77

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v40

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v39

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v34

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v32

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    add-int/2addr v1, v2

    iget v2, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v68

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v69

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v75

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v70

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v76

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v71

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 231
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    sub-long v1, v1, v17

    div-long v1, v1, v42

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 221
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    goto :goto_21

    .line 215
    :cond_22
    move-object/from16 p1, v0

    .line 204
    :goto_21
    return-object p1

    .line 215
    :catchall_17
    move-exception v0

    move-object/from16 v23, v5

    move/from16 v24, v6

    move/from16 v25, v7

    move-object/from16 v26, v8

    move-object/from16 p1, v10

    move-object/from16 v10, v32

    move-object/from16 v8, v34

    move-object/from16 v7, v39

    move-object/from16 v6, v40

    move-object/from16 v5, v44

    move-object/from16 v78, v68

    move-object/from16 v79, v69

    move-object/from16 v80, v70

    move-object/from16 v81, v71

    move/from16 v46, v75

    move/from16 v47, v76

    move-object/from16 v48, v77

    move-object/from16 v19, v0

    move-object/from16 v5, v22

    move-object/from16 v7, v23

    move/from16 v10, v24

    move/from16 v0, v25

    move-object/from16 v8, v26

    move/from16 v97, v46

    move/from16 v98, v47

    move-object/from16 v99, v48

    move-object/from16 v93, v78

    move-object/from16 v94, v79

    move-object/from16 v95, v80

    move-object/from16 v96, v81

    goto/16 :goto_2b

    :catchall_18
    move-exception v0

    move-object/from16 v23, v5

    move/from16 v24, v6

    move/from16 v25, v7

    move-object/from16 v26, v8

    goto :goto_23

    .line 200
    :cond_23
    move-object/from16 v23, v5

    move/from16 v24, v6

    move/from16 v25, v7

    move-object/from16 v26, v8

    move-object/from16 v22, v10

    move-object/from16 v10, v32

    move-object/from16 v8, v34

    move-object/from16 v7, v39

    move-object/from16 v6, v40

    move-object/from16 v5, v44

    move-object/from16 v78, v68

    move-object/from16 v79, v69

    move-object/from16 v80, v70

    move-object/from16 v81, v71

    move/from16 v46, v75

    move/from16 v47, v76

    move-object/from16 v48, v77

    .line 207
    :goto_22
    move-object/from16 v40, v6

    move-object/from16 v39, v7

    move-object/from16 v34, v8

    move-object/from16 v32, v10

    move-object/from16 v37, v22

    move-object/from16 v8, v23

    move/from16 v6, v24

    move-object/from16 v7, v26

    move/from16 v35, v46

    move/from16 v36, v47

    move-object/from16 v38, v48

    move-object/from16 v31, v78

    move-object/from16 v30, v79

    move-object/from16 v29, v80

    move-object/from16 v28, v81

    move-object v10, v9

    move-object v9, v5

    move/from16 v5, v25

    goto/16 :goto_0

    .line 215
    :catchall_19
    move-exception v0

    move-object/from16 v23, v5

    move/from16 v24, v6

    move/from16 v25, v7

    move-object/from16 v26, v8

    move-object/from16 v22, v10

    :goto_23
    move-object/from16 v10, v32

    move-object/from16 v8, v34

    move-object/from16 v7, v39

    move-object/from16 v6, v40

    move-object/from16 v5, v44

    move-object/from16 v78, v68

    move-object/from16 v79, v69

    move-object/from16 v80, v70

    move-object/from16 v81, v71

    move/from16 v46, v75

    move/from16 v47, v76

    move-object/from16 v48, v77

    move-object/from16 v19, v0

    move-object/from16 v6, v21

    move-object/from16 v5, v22

    move-object/from16 v7, v23

    move/from16 v10, v24

    move/from16 v0, v25

    move-object/from16 v8, v26

    move/from16 v97, v46

    move/from16 v98, v47

    move-object/from16 v99, v48

    goto/16 :goto_26

    :catchall_1a
    move-exception v0

    move/from16 v25, v5

    move/from16 v74, v6

    move-object/from16 v72, v7

    move-object/from16 v73, v8

    move-object/from16 v22, v9

    move-object v9, v10

    move-object/from16 v81, v28

    move-object/from16 v80, v29

    move-object/from16 v79, v30

    move-object/from16 v78, v31

    move-object/from16 v10, v32

    move-object/from16 v8, v34

    move/from16 v46, v35

    move/from16 v47, v36

    move-object/from16 v7, v39

    move-object/from16 v6, v40

    move-object/from16 v5, v44

    move-object/from16 v19, v0

    move-object/from16 v6, v21

    move-object/from16 v5, v22

    move/from16 v0, v25

    goto/16 :goto_25

    :catchall_1b
    move-exception v0

    move/from16 v25, v5

    move/from16 v74, v6

    move-object/from16 v72, v7

    move-object/from16 v73, v8

    move-object v9, v10

    move-object/from16 v81, v28

    move-object/from16 v80, v29

    move-object/from16 v79, v30

    move-object/from16 v78, v31

    move-object/from16 v10, v32

    move-object/from16 v8, v34

    move/from16 v46, v35

    move/from16 v47, v36

    move-object/from16 v7, v39

    move-object/from16 v6, v40

    move-object/from16 v5, v44

    move-object/from16 v19, v0

    move-object/from16 v6, v21

    move/from16 v0, v25

    goto :goto_24

    :catchall_1c
    move-exception v0

    move/from16 v74, v6

    move-object/from16 v72, v7

    move-object/from16 v73, v8

    move-object/from16 v81, v28

    move-object/from16 v80, v29

    move-object/from16 v79, v30

    move-object/from16 v78, v31

    move-object/from16 v8, v34

    move/from16 v46, v35

    move/from16 v47, v36

    move-object/from16 v7, v39

    move-object/from16 v6, v40

    move-object/from16 v100, v10

    move v10, v5

    move-object v5, v9

    move-object/from16 v9, v100

    move-object/from16 v19, v0

    move-object/from16 v44, v5

    move v0, v10

    move-object/from16 v6, v21

    :goto_24
    move-object/from16 v5, v37

    :goto_25
    move-object/from16 v99, v38

    move/from16 v97, v46

    move/from16 v98, v47

    move-object/from16 v8, v72

    move-object/from16 v7, v73

    move/from16 v10, v74

    :goto_26
    move-object/from16 v93, v78

    move-object/from16 v94, v79

    move-object/from16 v95, v80

    move-object/from16 v96, v81

    goto/16 :goto_32

    .line 165
    :cond_24
    move/from16 v74, v6

    move-object/from16 v72, v7

    move-object/from16 v73, v8

    move-object/from16 v81, v28

    move-object/from16 v80, v29

    move-object/from16 v79, v30

    move-object/from16 v78, v31

    move-object/from16 v8, v34

    move/from16 v46, v35

    move/from16 v47, v36

    move-object/from16 v7, v39

    move-object/from16 v6, v40

    move-object/from16 v100, v10

    move v10, v5

    move-object v5, v9

    move-object/from16 v9, v100

    .line 208
    :try_start_21
    invoke-interface/range {p2 .. p2}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_21

    if-eqz v0, :cond_2b

    .line 209
    move-object/from16 v34, v8

    :try_start_22
    const-string v8, "cancelled"
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_1e

    .line 210
    :try_start_23
    const-string v0, "Setup was closed."

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;->access$100(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;

    move-result-object v0
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_1d

    .line 215
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v19

    if-eqz v19, :cond_2a

    .line 216
    move-object/from16 v39, v7

    move-object/from16 v7, v72

    if-nez v7, :cond_25

    move-object/from16 p1, v0

    move-object/from16 v40, v6

    move-object/from16 v0, v33

    goto :goto_27

    .line 217
    :cond_25
    move-object/from16 p1, v0

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->name()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v40, v6

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 218
    :goto_27
    move/from16 v6, v74

    if-nez v6, :cond_26

    move-object/from16 p2, v0

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v0, :cond_27

    move-object/from16 v0, v16

    goto :goto_28

    :cond_26
    move-object/from16 p2, v0

    .line 219
    :cond_27
    move-object/from16 v0, v41

    :goto_28
    move/from16 v74, v6

    move-object/from16 v6, v73

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_28

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v4, :cond_28

    move-object/from16 v6, v16

    .line 220
    :cond_28
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->NONE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    if-ne v7, v4, :cond_29

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v4, :cond_29

    move-object/from16 v4, v16

    goto :goto_29

    .line 221
    :cond_29
    move-object/from16 v4, p2

    :goto_29
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v37

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v38

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v40

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v39

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v34

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v32

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    add-int/2addr v1, v2

    iget v2, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v78

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v74

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v79

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v46

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v80

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v47

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v81

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 231
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    sub-long v1, v1, v17

    div-long v1, v1, v42

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 221
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    goto :goto_2a

    .line 215
    :cond_2a
    move-object/from16 p1, v0

    .line 210
    :goto_2a
    return-object p1

    .line 215
    :catchall_1d
    move-exception v0

    move-object/from16 v44, v5

    move-object/from16 v85, v6

    move-object/from16 v86, v7

    move-object/from16 p1, v8

    move-object/from16 v88, v32

    move-object/from16 v87, v34

    move-object/from16 v5, v37

    move-object/from16 v84, v38

    move/from16 v82, v46

    move/from16 v83, v47

    move-object/from16 v7, v72

    move-object/from16 v6, v73

    move/from16 v8, v74

    move-object/from16 v89, v78

    move-object/from16 v90, v79

    move-object/from16 v91, v80

    move-object/from16 v92, v81

    move-object/from16 v19, v0

    move v0, v10

    move/from16 v97, v82

    move/from16 v98, v83

    move-object/from16 v99, v84

    move-object/from16 v40, v85

    move-object/from16 v39, v86

    move-object/from16 v93, v89

    move-object/from16 v94, v90

    move-object/from16 v95, v91

    move-object/from16 v96, v92

    move v10, v8

    move-object v8, v7

    move-object v7, v6

    :goto_2b
    move-object/from16 v6, p1

    goto/16 :goto_32

    :catchall_1e
    move-exception v0

    move-object/from16 v44, v5

    move-object/from16 v85, v6

    move-object/from16 v86, v7

    move-object/from16 v88, v32

    move-object/from16 v87, v34

    move-object/from16 v5, v37

    move-object/from16 v84, v38

    move/from16 v82, v46

    move/from16 v83, v47

    move-object/from16 v7, v72

    move-object/from16 v6, v73

    move/from16 v8, v74

    move-object/from16 v89, v78

    move-object/from16 v90, v79

    move-object/from16 v91, v80

    move-object/from16 v92, v81

    move-object/from16 v19, v0

    move v0, v10

    move/from16 v97, v82

    move/from16 v98, v83

    move-object/from16 v99, v84

    move-object/from16 v40, v85

    move-object/from16 v39, v86

    move-object/from16 v93, v89

    move-object/from16 v94, v90

    move-object/from16 v95, v91

    move-object/from16 v96, v92

    move v10, v8

    move-object v8, v7

    move-object v7, v6

    :goto_2c
    move-object/from16 v6, v21

    goto/16 :goto_32

    .line 212
    :cond_2b
    move-object/from16 v44, v5

    move-object/from16 v85, v6

    move-object/from16 v86, v7

    move-object/from16 v87, v8

    move-object/from16 v88, v32

    move-object/from16 v5, v37

    move-object/from16 v84, v38

    move/from16 v82, v46

    move/from16 v83, v47

    move-object/from16 v7, v72

    move-object/from16 v6, v73

    move/from16 v8, v74

    move-object/from16 v89, v78

    move-object/from16 v90, v79

    move-object/from16 v91, v80

    move-object/from16 v92, v81

    move-object/from16 v19, v5

    :try_start_24
    const-string v5, "timed_out"
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_20

    .line 213
    :try_start_25
    const-string v0, "The selected RetroArch did not answer the required tracking commands. Use Quit RetroArch, then retry so it can load the saved profile. If it still fails, choose another Nightly or download Nightly."

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;->access$100(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;

    move-result-object v0
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_1f

    .line 215
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v20

    if-eqz v20, :cond_30

    .line 216
    if-nez v7, :cond_2c

    move-object/from16 p1, v0

    move-object/from16 v45, v9

    move-object/from16 v0, v33

    goto :goto_2d

    .line 217
    :cond_2c
    move-object/from16 p1, v0

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->name()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v45, v9

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 218
    :goto_2d
    if-nez v8, :cond_2d

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v9, :cond_2d

    move-object/from16 v9, v16

    goto :goto_2e

    .line 219
    :cond_2d
    move-object/from16 v9, v41

    :goto_2e
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v4, :cond_2e

    move-object/from16 v6, v16

    .line 220
    :cond_2e
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->NONE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    if-ne v7, v4, :cond_2f

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v4, :cond_2f

    move-object/from16 v0, v16

    .line 221
    :cond_2f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v9, v45

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v19

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v44

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v84

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v85

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v86

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v87

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v88

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    add-int/2addr v1, v2

    iget v2, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v89

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v90

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v82

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v91

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v83

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v92

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 231
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    sub-long v1, v1, v17

    div-long v1, v1, v42

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 221
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    goto :goto_2f

    .line 215
    :cond_30
    move-object/from16 p1, v0

    .line 213
    :goto_2f
    return-object p1

    .line 215
    :catchall_1f
    move-exception v0

    move-object/from16 p1, v5

    move-object/from16 v73, v6

    move-object/from16 v72, v7

    move/from16 v74, v8

    move-object/from16 v22, v19

    move-object/from16 v5, v44

    move/from16 v46, v82

    move/from16 v47, v83

    move-object/from16 v48, v84

    move-object/from16 v6, v85

    move-object/from16 v7, v86

    move-object/from16 v8, v87

    move-object/from16 v93, v89

    move-object/from16 v94, v90

    move-object/from16 v95, v91

    move-object/from16 v96, v92

    move/from16 v19, v10

    move-object/from16 v10, v88

    move-object/from16 v40, v6

    move-object/from16 v39, v7

    move-object/from16 v34, v8

    move-object/from16 v32, v10

    move-object/from16 v5, v22

    move/from16 v97, v46

    move/from16 v98, v47

    move-object/from16 v99, v48

    move-object/from16 v8, v72

    move-object/from16 v7, v73

    move/from16 v10, v74

    move-object/from16 v6, p1

    goto/16 :goto_31

    :catchall_20
    move-exception v0

    move-object/from16 v73, v6

    move-object/from16 v72, v7

    move/from16 v74, v8

    move-object/from16 v22, v19

    move-object/from16 v5, v44

    move/from16 v46, v82

    move/from16 v47, v83

    move-object/from16 v48, v84

    move-object/from16 v6, v85

    move-object/from16 v7, v86

    move-object/from16 v8, v87

    move-object/from16 v93, v89

    move-object/from16 v94, v90

    move-object/from16 v95, v91

    move-object/from16 v96, v92

    move/from16 v19, v10

    move-object/from16 v10, v88

    move-object/from16 v40, v6

    move-object/from16 v39, v7

    move-object/from16 v34, v8

    move-object/from16 v32, v10

    goto :goto_30

    :catchall_21
    move-exception v0

    move/from16 v19, v10

    move-object/from16 v10, v32

    move-object/from16 v22, v37

    move-object/from16 v48, v38

    move-object/from16 v93, v78

    move-object/from16 v94, v79

    move-object/from16 v95, v80

    move-object/from16 v96, v81

    move-object/from16 v44, v5

    move-object/from16 v40, v6

    move-object/from16 v39, v7

    move-object/from16 v34, v8

    goto :goto_30

    :catchall_22
    move-exception v0

    move/from16 v19, v5

    move/from16 v74, v6

    move-object/from16 v72, v7

    move-object/from16 v73, v8

    move-object v5, v9

    move-object v9, v10

    move-object/from16 v96, v28

    move-object/from16 v95, v29

    move-object/from16 v94, v30

    move-object/from16 v93, v31

    move-object/from16 v10, v32

    move-object/from16 v8, v34

    move/from16 v46, v35

    move/from16 v47, v36

    move-object/from16 v22, v37

    move-object/from16 v48, v38

    move-object/from16 v7, v39

    move-object/from16 v6, v40

    move-object/from16 v44, v5

    :goto_30
    move-object/from16 v6, v21

    move-object/from16 v5, v22

    move/from16 v97, v46

    move/from16 v98, v47

    move-object/from16 v99, v48

    move-object/from16 v8, v72

    move-object/from16 v7, v73

    move/from16 v10, v74

    :goto_31
    move/from16 v100, v19

    move-object/from16 v19, v0

    move/from16 v0, v100

    :goto_32
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->isLive()Z

    move-result v20

    if-eqz v20, :cond_35

    .line 216
    if-nez v8, :cond_31

    move-object/from16 v20, v5

    move-object/from16 v45, v9

    move-object/from16 v5, v33

    goto :goto_33

    .line 217
    :cond_31
    move-object/from16 v20, v5

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->name()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v45, v9

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 218
    :goto_33
    if-nez v10, :cond_32

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v9, :cond_32

    move-object/from16 v9, v16

    goto :goto_34

    .line 219
    :cond_32
    move-object/from16 v9, v41

    :goto_34
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_33

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v4, :cond_33

    move-object/from16 v7, v16

    .line 220
    :cond_33
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;->NONE:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$MemoryReply;

    if-ne v8, v4, :cond_34

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    if-lez v4, :cond_34

    move-object/from16 v5, v16

    .line 221
    :cond_34
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v45

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v9, v20

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v44

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v99

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v40

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v39

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v34

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->format:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v4, v32

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    add-int/2addr v1, v2

    iget v2, v3, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$RejectedReplies;->endpoint:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v93

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v94

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v9, v97

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v95

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v10, v98

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v96

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 231
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    sub-long v1, v1, v17

    div-long v1, v1, v42

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 221
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLog;->record(Ljava/lang/String;)V

    .line 233
    :cond_35
    throw v19
.end method
