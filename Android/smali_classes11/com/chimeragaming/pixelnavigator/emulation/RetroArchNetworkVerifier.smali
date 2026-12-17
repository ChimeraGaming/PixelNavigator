.class public final Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier;
.super Ljava/lang/Object;
.source "RetroArchNetworkVerifier.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;,
        Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0002\u000b\u000cB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0005J\u0006\u0010\t\u001a\u00020\nR\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier;",
        "",
        "<init>",
        "()V",
        "PORT",
        "",
        "verify",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result;",
        "timeoutMs",
        "quit",
        "",
        "Result",
        "Probe",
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
.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier;

.field public static final PORT:I = 0xd83b


# direct methods
.method public static synthetic $r8$lambda$D6Px-lQ5jmZ20fgU0M15PPfJt7E(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier;->verify$lambda$1(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$W-QFBo5hyD_NBrjgzZTnlkLmymQ(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier;->verify$lambda$2(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ogOslIUk_Q6DdrIS7e9_g-WCrJw(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier;->verify$lambda$0(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier;->INSTANCE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic verify$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier;IILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result;
    .locals 0

    .line 12
    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/16 p1, 0x384

    :cond_0
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier;->verify(I)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result;

    move-result-object p0

    return-object p0
.end method

.method private static final verify$lambda$0(Ljava/lang/String;)Z
    .locals 4
    .param p0, "response"    # Ljava/lang/String;

    const-string v0, "response"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    move-object v0, p0

    check-cast v0, Ljava/lang/CharSequence;

    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "\\s+"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->split(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object v0

    .line 18
    .local v0, "fields":Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x3

    if-lt v1, v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "READ_CORE_MEMORY"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "-1"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v2, 0x1

    :cond_0
    return v2
.end method

.method private static final verify$lambda$1(Ljava/lang/String;)Z
    .locals 4
    .param p0, "it"    # Ljava/lang/String;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    const/4 v0, 0x2

    const/4 v1, 0x0

    const-string v2, "GET_STATUS"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3, v0, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final verify$lambda$2(Ljava/lang/String;)Z
    .locals 4
    .param p0, "it"    # Ljava/lang/String;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    const/4 v0, 0x2

    const/4 v1, 0x0

    const-string v2, "VERSION"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3, v0, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public final quit()Z
    .locals 12

    .line 60
    nop

    .line 61
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "127.0.0.1"

    invoke-static {v1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1

    .line 62
    .local v1, "host":Ljava/net/InetAddress;
    new-instance v2, Ljava/net/DatagramSocket;

    invoke-direct {v2}, Ljava/net/DatagramSocket;-><init>()V

    check-cast v2, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v3, v2

    check-cast v3, Ljava/net/DatagramSocket;

    .local v3, "socket":Ljava/net/DatagramSocket;
    const/4 v4, 0x0

    .line 63
    .local v4, "$i$a$-use-RetroArchNetworkVerifier$quit$1":I
    const-string v5, "QUIT"

    sget-object v6, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    const-string v6, "getBytes(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    .local v5, "command":[B
    move v6, v0

    :goto_0
    const/4 v7, 0x3

    if-ge v6, v7, :cond_0

    move v7, v6

    .local v7, "it":I
    const/4 v8, 0x0

    .line 67
    .local v8, "$i$a$-repeat-RetroArchNetworkVerifier$quit$1$1":I
    new-instance v9, Ljava/net/DatagramPacket;

    array-length v10, v5

    const v11, 0xd83b

    invoke-direct {v9, v5, v10, v1, v11}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {v3, v9}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    .line 68
    const-wide/16 v9, 0x23

    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V

    .line 69
    nop

    .line 66
    .end local v7    # "it":I
    .end local v8    # "$i$a$-repeat-RetroArchNetworkVerifier$quit$1$1":I
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 70
    :cond_0
    nop

    .end local v3    # "socket":Ljava/net/DatagramSocket;
    .end local v4    # "$i$a$-use-RetroArchNetworkVerifier$quit$1":I
    .end local v5    # "command":[B
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 62
    const/4 v3, 0x0

    :try_start_2
    invoke-static {v2, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 71
    nop

    .end local v1    # "host":Ljava/net/InetAddress;
    const/4 v0, 0x1

    goto :goto_1

    .line 62
    .restart local v1    # "host":Ljava/net/InetAddress;
    :catchall_0
    move-exception v3

    .end local v1    # "host":Ljava/net/InetAddress;
    :try_start_3
    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v1    # "host":Ljava/net/InetAddress;
    :catchall_1
    move-exception v4

    :try_start_4
    invoke-static {v2, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 72
    .end local v1    # "host":Ljava/net/InetAddress;
    :catch_0
    move-exception v1

    .line 73
    .local v1, "<unused var>":Ljava/lang/Exception;
    nop

    .line 74
    .end local v1    # "<unused var>":Ljava/lang/Exception;
    :goto_1
    return v0
.end method

.method public final verify(I)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result;
    .locals 30
    .param p1, "timeoutMs"    # I

    .line 16
    const-string v1, ": "

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$$ExternalSyntheticLambda0;-><init>()V

    const-string v4, "READ_CORE_MEMORY 80000a0 16"

    const-string v5, "READ_CORE_MEMORY"

    invoke-direct {v2, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;-><init>(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    const/4 v3, 0x0

    aput-object v2, v0, v3

    .line 20
    new-instance v2, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$$ExternalSyntheticLambda1;-><init>()V

    const-string v5, "GET_STATUS"

    invoke-direct {v2, v5, v5, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;-><init>(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    const/4 v4, 0x1

    aput-object v2, v0, v4

    .line 16
    nop

    .line 21
    new-instance v2, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$$ExternalSyntheticLambda2;

    invoke-direct {v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$$ExternalSyntheticLambda2;-><init>()V

    const-string v5, "VERSION"

    invoke-direct {v2, v5, v5, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;-><init>(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    const/4 v4, 0x2

    aput-object v2, v0, v4

    .line 16
    nop

    .line 13
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 23
    .local v2, "probes":Ljava/util/List;
    nop

    .line 24
    :try_start_0
    const-string v0, "127.0.0.1"

    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    .line 23
    move-object v4, v0

    .line 28
    .local v4, "host":Ljava/net/InetAddress;
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v5, v0

    check-cast v5, Ljava/util/List;

    .line 29
    .local v5, "responses":Ljava/util/List;
    nop

    .line 30
    :try_start_1
    new-instance v0, Ljava/net/DatagramSocket;

    invoke-direct {v0}, Ljava/net/DatagramSocket;-><init>()V

    move-object v6, v0

    check-cast v6, Ljava/io/Closeable;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    :try_start_2
    move-object v0, v6

    check-cast v0, Ljava/net/DatagramSocket;

    move-object v7, v0

    .local v7, "socket":Ljava/net/DatagramSocket;
    const/4 v8, 0x0

    .line 31
    .local v8, "$i$a$-use-RetroArchNetworkVerifier$verify$1":I
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    div-int v0, p1, v0

    const/16 v9, 0xc8

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v7, v0}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    .line 32
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;

    move-object v11, v0

    .line 33
    .local v11, "probe":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;->getCommand()Ljava/lang/String;

    move-result-object v0

    sget-object v12, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v12}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v12, "getBytes(...)"

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v12, v0

    .line 34
    .local v12, "request":[B
    new-instance v0, Ljava/net/DatagramPacket;

    array-length v13, v12

    const v14, 0xd83b

    invoke-direct {v0, v12, v13, v4, v14}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {v7, v0}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    .line 35
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v13

    invoke-virtual {v7}, Ljava/net/DatagramSocket;->getSoTimeout()I

    move-result v0

    move-object/from16 v16, v11

    .end local v11    # "probe":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;
    .local v16, "probe":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;
    int-to-long v10, v0

    const-wide/32 v17, 0xf4240

    mul-long v10, v10, v17

    add-long/2addr v13, v10

    move-wide v10, v13

    .line 36
    .local v10, "deadline":J
    :goto_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v13

    cmp-long v0, v13, v10

    if-gez v0, :cond_1

    .line 37
    const/16 v0, 0x1000

    new-array v0, v0, [B

    move-object v13, v0

    .line 38
    .local v13, "bytes":[B
    new-instance v0, Ljava/net/DatagramPacket;

    array-length v14, v13

    invoke-direct {v0, v13, v14}, Ljava/net/DatagramPacket;-><init>([BI)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v14, v0

    .line 39
    .local v14, "response":Ljava/net/DatagramPacket;
    nop

    .line 40
    :try_start_3
    invoke-virtual {v7, v14}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V
    :try_end_3
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 44
    :try_start_4
    invoke-virtual {v14}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v0

    const-string v15, "getData(...)"

    invoke-static {v0, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v14}, Ljava/net/DatagramPacket;->getLength()I

    move-result v15

    sget-object v3, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    move-object/from16 v19, v2

    .end local v2    # "probes":Ljava/util/List;
    .local v19, "probes":Ljava/util/List;
    :try_start_5
    new-instance v2, Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object/from16 v20, v4

    const/4 v4, 0x0

    .end local v4    # "host":Ljava/net/InetAddress;
    .local v20, "host":Ljava/net/InetAddress;
    :try_start_6
    invoke-direct {v2, v0, v4, v15, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 45
    .local v0, "text":Ljava/lang/String;
    move-object v2, v5

    check-cast v2, Ljava/util/Collection;

    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;->getLabel()Ljava/lang/String;

    move-result-object v3

    const/16 v15, 0xa0

    invoke-static {v0, v15}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v15

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 46
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;->getAccepts()Lkotlin/jvm/functions/Function1;

    move-result-object v2

    invoke-interface {v2, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result$Verified;

    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;->getLabel()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result$Verified;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    check-cast v2, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .end local v0    # "text":Ljava/lang/String;
    .end local v7    # "socket":Ljava/net/DatagramSocket;
    .end local v8    # "$i$a$-use-RetroArchNetworkVerifier$verify$1":I
    .end local v10    # "deadline":J
    .end local v12    # "request":[B
    .end local v13    # "bytes":[B
    .end local v14    # "response":Ljava/net/DatagramPacket;
    .end local v16    # "probe":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;
    const/4 v0, 0x0

    :try_start_7
    invoke-static {v6, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    return-object v2

    .restart local v0    # "text":Ljava/lang/String;
    .restart local v7    # "socket":Ljava/net/DatagramSocket;
    .restart local v8    # "$i$a$-use-RetroArchNetworkVerifier$verify$1":I
    .restart local v10    # "deadline":J
    .restart local v12    # "request":[B
    .restart local v13    # "bytes":[B
    .restart local v14    # "response":Ljava/net/DatagramPacket;
    .restart local v16    # "probe":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;
    :cond_0
    move-object/from16 v2, v19

    move-object/from16 v4, v20

    const/4 v3, 0x0

    goto/16 :goto_1

    .line 30
    .end local v0    # "text":Ljava/lang/String;
    .end local v7    # "socket":Ljava/net/DatagramSocket;
    .end local v8    # "$i$a$-use-RetroArchNetworkVerifier$verify$1":I
    .end local v10    # "deadline":J
    .end local v12    # "request":[B
    .end local v13    # "bytes":[B
    .end local v14    # "response":Ljava/net/DatagramPacket;
    .end local v16    # "probe":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;
    .end local v20    # "host":Ljava/net/InetAddress;
    .restart local v4    # "host":Ljava/net/InetAddress;
    :catchall_0
    move-exception v0

    move-object/from16 v20, v4

    move-object v2, v0

    .end local v4    # "host":Ljava/net/InetAddress;
    .restart local v20    # "host":Ljava/net/InetAddress;
    goto/16 :goto_3

    .line 41
    .end local v19    # "probes":Ljava/util/List;
    .end local v20    # "host":Ljava/net/InetAddress;
    .restart local v2    # "probes":Ljava/util/List;
    .restart local v4    # "host":Ljava/net/InetAddress;
    .restart local v7    # "socket":Ljava/net/DatagramSocket;
    .restart local v8    # "$i$a$-use-RetroArchNetworkVerifier$verify$1":I
    .restart local v10    # "deadline":J
    .restart local v12    # "request":[B
    .restart local v13    # "bytes":[B
    .restart local v14    # "response":Ljava/net/DatagramPacket;
    .restart local v16    # "probe":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;
    :catch_0
    move-exception v0

    move-object/from16 v19, v2

    move-object/from16 v20, v4

    move-object v2, v0

    .end local v2    # "probes":Ljava/util/List;
    .end local v4    # "host":Ljava/net/InetAddress;
    .restart local v19    # "probes":Ljava/util/List;
    .restart local v20    # "host":Ljava/net/InetAddress;
    move-object v0, v2

    .line 42
    .local v0, "<unused var>":Ljava/net/SocketTimeoutException;
    move-object/from16 v2, v19

    move-object/from16 v4, v20

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 36
    .end local v0    # "<unused var>":Ljava/net/SocketTimeoutException;
    .end local v13    # "bytes":[B
    .end local v14    # "response":Ljava/net/DatagramPacket;
    .end local v19    # "probes":Ljava/util/List;
    .end local v20    # "host":Ljava/net/InetAddress;
    .restart local v2    # "probes":Ljava/util/List;
    .restart local v4    # "host":Ljava/net/InetAddress;
    :cond_1
    move-object/from16 v19, v2

    move-object/from16 v20, v4

    .end local v2    # "probes":Ljava/util/List;
    .end local v4    # "host":Ljava/net/InetAddress;
    .restart local v19    # "probes":Ljava/util/List;
    .restart local v20    # "host":Ljava/net/InetAddress;
    const/4 v3, 0x0

    goto/16 :goto_0

    .line 49
    .end local v10    # "deadline":J
    .end local v12    # "request":[B
    .end local v16    # "probe":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Probe;
    .end local v19    # "probes":Ljava/util/List;
    .end local v20    # "host":Ljava/net/InetAddress;
    .restart local v2    # "probes":Ljava/util/List;
    .restart local v4    # "host":Ljava/net/InetAddress;
    :cond_2
    move-object/from16 v19, v2

    move-object/from16 v20, v4

    .end local v2    # "probes":Ljava/util/List;
    .end local v4    # "host":Ljava/net/InetAddress;
    .restart local v19    # "probes":Ljava/util/List;
    .restart local v20    # "host":Ljava/net/InetAddress;
    :try_start_8
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result$Unavailable;

    .line 50
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "No UDP reply from 127.0.0.1:55355"

    goto :goto_2

    .line 51
    :cond_3
    move-object/from16 v21, v5

    check-cast v21, Ljava/lang/Iterable;

    const-string v2, " | "

    move-object/from16 v22, v2

    check-cast v22, Ljava/lang/CharSequence;

    const/16 v28, 0x3e

    const/16 v29, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    invoke-static/range {v21 .. v29}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RetroArch replied, but tracking commands were unavailable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 49
    :goto_2
    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result$Unavailable;-><init>(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 52
    nop

    .line 30
    .end local v7    # "socket":Ljava/net/DatagramSocket;
    .end local v8    # "$i$a$-use-RetroArchNetworkVerifier$verify$1":I
    const/4 v2, 0x0

    :try_start_9
    invoke-static {v6, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    check-cast v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v2, v0

    goto :goto_3

    .end local v19    # "probes":Ljava/util/List;
    .end local v20    # "host":Ljava/net/InetAddress;
    .restart local v2    # "probes":Ljava/util/List;
    .restart local v4    # "host":Ljava/net/InetAddress;
    :catchall_2
    move-exception v0

    move-object/from16 v19, v2

    move-object/from16 v20, v4

    move-object v2, v0

    .end local v2    # "probes":Ljava/util/List;
    .end local v4    # "host":Ljava/net/InetAddress;
    .end local v5    # "responses":Ljava/util/List;
    .end local p1    # "timeoutMs":I
    :goto_3
    :try_start_a
    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .restart local v5    # "responses":Ljava/util/List;
    .restart local v19    # "probes":Ljava/util/List;
    .restart local v20    # "host":Ljava/net/InetAddress;
    .restart local p1    # "timeoutMs":I
    :catchall_3
    move-exception v0

    move-object v3, v0

    :try_start_b
    invoke-static {v6, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v5    # "responses":Ljava/util/List;
    .end local v19    # "probes":Ljava/util/List;
    .end local v20    # "host":Ljava/net/InetAddress;
    .end local p1    # "timeoutMs":I
    throw v3
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_1

    .line 54
    .restart local v5    # "responses":Ljava/util/List;
    .restart local v19    # "probes":Ljava/util/List;
    .restart local v20    # "host":Ljava/net/InetAddress;
    .restart local p1    # "timeoutMs":I
    :catch_1
    move-exception v0

    goto :goto_4

    .end local v19    # "probes":Ljava/util/List;
    .end local v20    # "host":Ljava/net/InetAddress;
    .restart local v2    # "probes":Ljava/util/List;
    .restart local v4    # "host":Ljava/net/InetAddress;
    :catch_2
    move-exception v0

    move-object/from16 v19, v2

    move-object/from16 v20, v4

    .line 55
    .end local v2    # "probes":Ljava/util/List;
    .end local v4    # "host":Ljava/net/InetAddress;
    .local v0, "error":Ljava/lang/Exception;
    .restart local v19    # "probes":Ljava/util/List;
    .restart local v20    # "host":Ljava/net/InetAddress;
    :goto_4
    new-instance v2, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result$Unavailable;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_4

    const-string v4, "connection failed"

    :cond_4
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result$Unavailable;-><init>(Ljava/lang/String;)V

    move-object v1, v2

    check-cast v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result;

    move-object v0, v1

    .line 29
    .end local v0    # "error":Ljava/lang/Exception;
    :goto_5
    return-object v0

    .line 25
    .end local v5    # "responses":Ljava/util/List;
    .end local v19    # "probes":Ljava/util/List;
    .end local v20    # "host":Ljava/net/InetAddress;
    .restart local v2    # "probes":Ljava/util/List;
    :catch_3
    move-exception v0

    move-object/from16 v19, v2

    .line 26
    .end local v2    # "probes":Ljava/util/List;
    .restart local v0    # "error":Ljava/lang/Exception;
    .restart local v19    # "probes":Ljava/util/List;
    new-instance v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result$Unavailable;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not resolve local RetroArch endpoint: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result$Unavailable;-><init>(Ljava/lang/String;)V

    check-cast v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchNetworkVerifier$Result;

    return-object v1
.end method
