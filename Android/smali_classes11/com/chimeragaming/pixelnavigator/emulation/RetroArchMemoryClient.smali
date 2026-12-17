.class public final Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
.super Ljava/lang/Object;
.source "RetroArchMemoryClient.kt"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$Companion;,
        Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRetroArchMemoryClient.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RetroArchMemoryClient.kt\ncom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,232:1\n1863#2,2:233\n216#3,2:235\n1#4:237\n*S KotlinDebug\n*F\n+ 1 RetroArchMemoryClient.kt\ncom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient\n*L\n64#1:233,2\n79#1:235,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0005\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0008\u0018\u0000 02\u00060\u0001j\u0002`\u0002:\u0002/0B\u001b\u0012\u0008\u0008\u0002\u0010\u0003\u001a\u00020\u0004\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u0008\u0010\t\u001a\u00020\nH\u0002J\u0018\u0010\u0010\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0004J6\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00110\u00162\u0018\u0010\u0017\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00040\u00190\u00182\u0008\u0008\u0002\u0010\u001a\u001a\u00020\u0013J\u0010\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u001eH\u0002J.\u0010\u001f\u001a\u0004\u0018\u00010 2\u0006\u0010!\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u00042\u0012\u0010#\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00040\u0016H\u0002J\u0008\u0010$\u001a\u00020\u001cH\u0002J\u0010\u0010%\u001a\u00020\u00042\u0006\u0010&\u001a\u00020\'H\u0002J\u0016\u0010(\u001a\u00020)2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010*\u001a\u00020\u0011J\u0008\u0010+\u001a\u00020\u001cH\u0016J\u0008\u0010,\u001a\u00020\u001cH\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0018\u0010\u000c\u001a\n \u000e*\u0004\u0018\u00010\r0\rX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000fR\u000e\u0010-\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u00061"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "Ljava/lang/AutoCloseable;",
        "Lkotlin/AutoCloseable;",
        "port",
        "",
        "addressSpace",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;",
        "<init>",
        "(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;)V",
        "createSocket",
        "Ljava/net/DatagramSocket;",
        "socket",
        "host",
        "Ljava/net/InetAddress;",
        "kotlin.jvm.PlatformType",
        "Ljava/net/InetAddress;",
        "read",
        "",
        "address",
        "",
        "count",
        "readBatch",
        "",
        "requests",
        "",
        "Lkotlin/Pair;",
        "timeoutMs",
        "sendCommands",
        "",
        "commands",
        "",
        "parseReadResponse",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;",
        "data",
        "length",
        "expected",
        "discardQueuedPackets",
        "hex",
        "value",
        "",
        "write",
        "",
        "bytes",
        "close",
        "resetSocket",
        "drainBuffer",
        "readResponsePrefix",
        "ParsedRead",
        "Companion",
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
.field public static final BATCH_RESPONSE_TIMEOUT_MS:J = 0x64L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$Companion;

.field public static final DRAIN_TIMEOUT_MS:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_COMMAND_PACKET:I = 0x7d0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_DRAIN_PACKETS:I = 0x40
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_READ_BYTES:I = 0x4000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_UDP_PACKET:I = 0xffe3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final RESPONSE_TIMEOUT_MS:J = 0x2eeL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final addressSpace:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

.field private final drainBuffer:[B

.field private final host:Ljava/net/InetAddress;

.field private final port:I

.field private final readResponsePrefix:[B

.field private socket:Ljava/net/DatagramSocket;


# direct methods
.method public static synthetic $r8$lambda$cTi2XeBdVZsq8u0mBVSpNYjEf9c(B)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->write$lambda$5(B)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->Companion:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1, v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;)V
    .locals 2
    .param p1, "port"    # I
    .param p2, "addressSpace"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    const-string v0, "addressSpace"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->port:I

    .line 16
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->addressSpace:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    .line 25
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->createSocket()Ljava/net/DatagramSocket;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->socket:Ljava/net/DatagramSocket;

    .line 26
    const-string v0, "127.0.0.1"

    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->host:Ljava/net/InetAddress;

    .line 218
    const v0, 0xffe3

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->drainBuffer:[B

    .line 219
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->addressSpace:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->getReadCommand$app_debug()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v1, "getBytes(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readResponsePrefix:[B

    .line 14
    return-void
.end method

.method public synthetic constructor <init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 14
    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    .line 15
    const p1, 0xd83b

    .line 14
    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    .line 16
    sget-object p2, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->SYSTEM_MEMORY:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    .line 14
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;)V

    .line 17
    return-void
.end method

.method private final createSocket()Ljava/net/DatagramSocket;
    .locals 4

    .line 18
    new-instance v0, Ljava/net/DatagramSocket;

    invoke-direct {v0}, Ljava/net/DatagramSocket;-><init>()V

    move-object v1, v0

    .local v1, "$this$createSocket_u24lambda_u240":Ljava/net/DatagramSocket;
    const/4 v2, 0x0

    .line 19
    .local v2, "$i$a$-apply-RetroArchMemoryClient$createSocket$1":I
    const/16 v3, 0x2ee

    invoke-virtual {v1, v3}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    .line 23
    const/high16 v3, 0x100000

    invoke-virtual {v1, v3}, Ljava/net/DatagramSocket;->setReceiveBufferSize(I)V

    .line 24
    nop

    .line 18
    .end local v1    # "$this$createSocket_u24lambda_u240":Ljava/net/DatagramSocket;
    .end local v2    # "$i$a$-apply-RetroArchMemoryClient$createSocket$1":I
    nop

    .line 24
    return-object v0
.end method

.method private final discardQueuedPackets()V
    .locals 5

    .line 168
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->socket:Ljava/net/DatagramSocket;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    .line 169
    new-instance v0, Ljava/net/DatagramPacket;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->drainBuffer:[B

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->drainBuffer:[B

    array-length v2, v2

    invoke-direct {v0, v1, v2}, Ljava/net/DatagramPacket;-><init>([BI)V

    .line 170
    .local v0, "packet":Ljava/net/DatagramPacket;
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x40

    if-ge v1, v2, :cond_0

    move v2, v1

    .local v2, "it":I
    const/4 v3, 0x0

    .line 171
    .local v3, "$i$a$-repeat-RetroArchMemoryClient$discardQueuedPackets$1":I
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->drainBuffer:[B

    array-length v4, v4

    invoke-virtual {v0, v4}, Ljava/net/DatagramPacket;->setLength(I)V

    .line 172
    nop

    .line 173
    :try_start_0
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->socket:Ljava/net/DatagramSocket;

    invoke-virtual {v4, v0}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    .line 177
    nop

    .line 170
    .end local v2    # "it":I
    .end local v3    # "$i$a$-repeat-RetroArchMemoryClient$discardQueuedPackets$1":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 174
    .restart local v2    # "it":I
    .restart local v3    # "$i$a$-repeat-RetroArchMemoryClient$discardQueuedPackets$1":I
    :catch_0
    move-exception v1

    .line 175
    .local v1, "<unused var>":Ljava/net/SocketTimeoutException;
    return-void

    .line 178
    .end local v1    # "<unused var>":Ljava/net/SocketTimeoutException;
    .end local v2    # "it":I
    .end local v3    # "$i$a$-repeat-RetroArchMemoryClient$discardQueuedPackets$1":I
    :cond_0
    return-void
.end method

.method private final hex(B)I
    .locals 4
    .param p1, "value"    # B

    .line 180
    and-int/lit16 v0, p1, 0xff

    .line 181
    .local v0, "code":I
    const/16 v1, 0x30

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gt v1, v0, :cond_0

    const/16 v1, 0x3a

    if-ge v0, v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    if-eqz v1, :cond_1

    add-int/lit8 v1, v0, -0x30

    goto :goto_3

    .line 182
    :cond_1
    const/16 v1, 0x61

    if-gt v1, v0, :cond_2

    const/16 v1, 0x67

    if-ge v0, v1, :cond_2

    move v1, v2

    goto :goto_1

    :cond_2
    move v1, v3

    :goto_1
    if-eqz v1, :cond_3

    add-int/lit8 v1, v0, -0x61

    add-int/lit8 v1, v1, 0xa

    goto :goto_3

    .line 183
    :cond_3
    const/16 v1, 0x41

    if-gt v1, v0, :cond_4

    const/16 v1, 0x47

    if-ge v0, v1, :cond_4

    goto :goto_2

    :cond_4
    move v2, v3

    :goto_2
    if-eqz v2, :cond_5

    add-int/lit8 v1, v0, -0x41

    add-int/lit8 v1, v1, 0xa

    goto :goto_3

    .line 184
    :cond_5
    const/4 v1, -0x1

    .line 185
    .end local v0    # "code":I
    :goto_3
    return v1
.end method

.method private final parseReadResponse([BILjava/util/Map;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;
    .locals 12
    .param p1, "data"    # [B
    .param p2, "length"    # I
    .param p3, "expected"    # Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;"
        }
    .end annotation

    .line 118
    const/4 v0, 0x0

    .line 123
    .local v0, "index":I
    :goto_0
    if-ge v0, p2, :cond_0

    aget-byte v1, p1, v0

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->parseReadResponse$whitespace(B)Z

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 124
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readResponsePrefix:[B

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1
    const/4 v4, 0x0

    if-ge v3, v2, :cond_3

    aget-byte v5, v1, v3

    .line 125
    .local v5, "expectedByte":B
    if-ge v0, p2, :cond_2

    aget-byte v6, p1, v0

    if-eq v6, v5, :cond_1

    goto :goto_2

    .line 126
    :cond_1
    nop

    .end local v5    # "expectedByte":B
    add-int/lit8 v0, v0, 0x1

    .line 124
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 125
    .restart local v5    # "expectedByte":B
    :cond_2
    :goto_2
    return-object v4

    .line 128
    .end local v5    # "expectedByte":B
    :cond_3
    if-ge v0, p2, :cond_15

    aget-byte v1, p1, v0

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->parseReadResponse$whitespace(B)Z

    move-result v1

    if-nez v1, :cond_4

    goto/16 :goto_a

    .line 129
    :cond_4
    :goto_3
    if-ge v0, p2, :cond_5

    aget-byte v1, p1, v0

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->parseReadResponse$whitespace(B)Z

    move-result v1

    if-eqz v1, :cond_5

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 130
    :cond_5
    add-int/lit8 v1, v0, 0x1

    if-ge v1, p2, :cond_7

    aget-byte v1, p1, v0

    const/16 v2, 0x30

    if-ne v1, v2, :cond_7

    .line 131
    add-int/lit8 v1, v0, 0x1

    aget-byte v1, p1, v1

    const/16 v2, 0x78

    if-eq v1, v2, :cond_6

    add-int/lit8 v1, v0, 0x1

    aget-byte v1, p1, v1

    const/16 v2, 0x58

    if-ne v1, v2, :cond_7

    :cond_6
    add-int/lit8 v0, v0, 0x2

    .line 132
    :cond_7
    const-wide/16 v1, 0x0

    .line 133
    .local v1, "address":J
    const/4 v3, 0x0

    .line 134
    .local v3, "addressDigits":I
    :goto_4
    if-ge v0, p2, :cond_9

    aget-byte v5, p1, v0

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->parseReadResponse$whitespace(B)Z

    move-result v5

    if-nez v5, :cond_9

    .line 135
    aget-byte v5, p1, v0

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->hex(B)I

    move-result v5

    .line 136
    .local v5, "nibble":I
    if-gez v5, :cond_8

    return-object v4

    .line 137
    :cond_8
    const/4 v6, 0x4

    shl-long v6, v1, v6

    int-to-long v8, v5

    or-long v1, v6, v8

    .line 138
    add-int/lit8 v3, v3, 0x1

    .line 139
    nop

    .end local v5    # "nibble":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 141
    :cond_9
    const-wide v5, 0xffffffffL

    and-long/2addr v1, v5

    .line 142
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {p3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_14

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 143
    .local v5, "count":I
    if-nez v3, :cond_a

    return-object v4

    .line 144
    :cond_a
    :goto_5
    if-ge v0, p2, :cond_b

    aget-byte v6, p1, v0

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->parseReadResponse$whitespace(B)Z

    move-result v6

    if-eqz v6, :cond_b

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 145
    :cond_b
    if-ge v0, p2, :cond_c

    aget-byte v6, p1, v0

    const/16 v7, 0x2d

    if-ne v6, v7, :cond_c

    .line 146
    new-instance v6, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;

    invoke-direct {v6, v1, v2, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;-><init>(J[B)V

    return-object v6

    .line 148
    :cond_c
    new-array v6, v5, [B

    .line 149
    .local v6, "bytes":[B
    const/4 v7, 0x0

    .local v7, "byteIndex":I
    :goto_6
    if-ge v7, v5, :cond_13

    .line 150
    :goto_7
    if-ge v0, p2, :cond_d

    aget-byte v8, p1, v0

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->parseReadResponse$whitespace(B)Z

    move-result v8

    if-eqz v8, :cond_d

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 151
    :cond_d
    if-lt v0, p2, :cond_e

    return-object v4

    .line 152
    :cond_e
    const/4 v8, 0x0

    .line 153
    .local v8, "value":I
    const/4 v9, 0x0

    .line 154
    .local v9, "digits":I
    :goto_8
    if-ge v0, p2, :cond_11

    aget-byte v10, p1, v0

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->parseReadResponse$whitespace(B)Z

    move-result v10

    if-nez v10, :cond_11

    .line 155
    aget-byte v10, p1, v0

    invoke-direct {p0, v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->hex(B)I

    move-result v10

    .line 156
    .local v10, "nibble":I
    if-ltz v10, :cond_10

    const/4 v11, 0x2

    if-lt v9, v11, :cond_f

    goto :goto_9

    .line 157
    :cond_f
    shl-int/lit8 v11, v8, 0x4

    or-int v8, v11, v10

    .line 158
    add-int/lit8 v9, v9, 0x1

    .line 159
    nop

    .end local v10    # "nibble":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 156
    .restart local v10    # "nibble":I
    :cond_10
    :goto_9
    return-object v4

    .line 161
    .end local v10    # "nibble":I
    :cond_11
    if-nez v9, :cond_12

    return-object v4

    .line 162
    :cond_12
    int-to-byte v10, v8

    aput-byte v10, v6, v7

    .line 149
    .end local v8    # "value":I
    .end local v9    # "digits":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    .line 164
    .end local v7    # "byteIndex":I
    :cond_13
    new-instance v4, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;

    invoke-direct {v4, v1, v2, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;-><init>(J[B)V

    return-object v4

    .line 142
    .end local v5    # "count":I
    .end local v6    # "bytes":[B
    :cond_14
    return-object v4

    .line 128
    .end local v1    # "address":J
    .end local v3    # "addressDigits":I
    :cond_15
    :goto_a
    return-object v4
.end method

.method private static final parseReadResponse$whitespace(B)Z
    .locals 2
    .param p0, "value"    # B

    .line 120
    and-int/lit16 v0, p0, 0xff

    .line 121
    .local v0, "code":I
    const/16 v1, 0x20

    if-eq v0, v1, :cond_1

    const/16 v1, 0x9

    if-eq v0, v1, :cond_1

    const/16 v1, 0xa

    if-eq v0, v1, :cond_1

    const/16 v1, 0xd

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    return v1
.end method

.method public static synthetic readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;
    .locals 0

    .line 61
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    .line 62
    const-wide/16 p2, 0x64

    .line 61
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private final resetSocket()V
    .locals 1

    .line 213
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->socket:Ljava/net/DatagramSocket;

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    .line 214
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->createSocket()Ljava/net/DatagramSocket;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->socket:Ljava/net/DatagramSocket;

    .line 215
    return-void
.end method

.method private final sendCommands(Ljava/lang/CharSequence;)V
    .locals 6
    .param p1, "commands"    # Ljava/lang/CharSequence;

    .line 112
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v1, "getBytes(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    .local v0, "request":[B
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->socket:Ljava/net/DatagramSocket;

    new-instance v2, Ljava/net/DatagramPacket;

    array-length v3, v0

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->host:Ljava/net/InetAddress;

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->port:I

    invoke-direct {v2, v0, v3, v4, v5}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {v1, v2}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    .line 114
    return-void
.end method

.method private static final write$lambda$5(B)Ljava/lang/CharSequence;
    .locals 2
    .param p0, "it"    # B

    .line 192
    and-int/lit16 v0, p0, 0xff

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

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


# virtual methods
.method public close()V
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->socket:Ljava/net/DatagramSocket;

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    return-void
.end method

.method public final declared-synchronized read(JI)[B
    .locals 12
    .param p1, "address"    # J
    .param p3, "count"    # I

    monitor-enter p0

    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->read(Ljava/lang/Object;JI)[B
    move-result-object v0
    if-eqz v0, :native_read
    monitor-exit p0
    return-object v0
    :native_read

    .line 30
    if-gtz p3, :cond_0

    const/4 v0, 0x0

    :try_start_0
    new-array v0, v0, [B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 29
    .end local p0    # "this":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    .end local p1    # "address":J
    .end local p3    # "count":I
    :catchall_0
    move-exception p1

    goto/16 :goto_1

    .line 31
    .restart local p1    # "address":J
    .restart local p3    # "count":I
    :cond_0
    const/16 v0, 0x4000

    const/4 v1, 0x0

    if-le p3, v0, :cond_1

    monitor-exit p0

    return-object v1

    .line 32
    :cond_1
    :try_start_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->discardQueuedPackets()V

    .line 33
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->addressSpace:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->getReadCommand$app_debug()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x10

    invoke-static {v2}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v2

    invoke-static {p1, p2, v2}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 34
    .local v0, "command":Ljava/lang/String;
    sget-object v2, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    const-string v3, "getBytes(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    .local v2, "request":[B
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->socket:Ljava/net/DatagramSocket;

    new-instance v4, Ljava/net/DatagramPacket;

    array-length v5, v2

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->host:Ljava/net/InetAddress;

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->port:I

    invoke-direct {v4, v2, v5, v6, v7}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {v3, v4}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    .line 36
    mul-int/lit8 v3, p3, 0x3

    add-int/lit8 v3, v3, 0x40

    const/16 v4, 0x1000

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    new-array v3, v3, [B

    .line 37
    .local v3, "buffer":[B
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    const-wide/32 v6, 0x2cb41780

    add-long/2addr v4, v6

    .line 38
    .local v4, "deadline":J
    :goto_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    cmp-long v6, v6, v4

    if-gez v6, :cond_3

    .line 39
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    sub-long v6, v4, v6

    const-wide/32 v8, 0xf4240

    div-long/2addr v6, v8

    const-wide/16 v8, 0x1

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    long-to-int v6, v6

    .line 40
    .local v6, "remainingMs":I
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->socket:Ljava/net/DatagramSocket;

    invoke-virtual {v7, v6}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    .line 41
    new-instance v7, Ljava/net/DatagramPacket;

    array-length v8, v3

    invoke-direct {v7, v3, v8}, Ljava/net/DatagramPacket;-><init>([BI)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 42
    .local v7, "response":Ljava/net/DatagramPacket;
    nop

    .line 43
    :try_start_2
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->socket:Ljava/net/DatagramSocket;

    invoke-virtual {v8, v7}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V
    :try_end_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 48
    :try_start_3
    invoke-virtual {v7}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v8

    const-string v9, "getData(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/net/DatagramPacket;->getLength()I

    move-result v9

    const-wide v10, 0xffffffffL

    and-long/2addr v10, p1

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    invoke-static {v10}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v10

    invoke-direct {p0, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->parseReadResponse([BILjava/util/Map;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;

    move-result-object v8

    if-nez v8, :cond_2

    .line 49
    goto :goto_0

    .line 48
    :cond_2
    move-object v1, v8

    .line 50
    .local v1, "parsed":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->getBytes()[B

    move-result-object v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v8

    .line 44
    .end local v1    # "parsed":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;
    :catch_0
    move-exception v8

    .line 45
    .local v8, "<unused var>":Ljava/net/SocketTimeoutException;
    :try_start_4
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->resetSocket()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 46
    monitor-exit p0

    return-object v1

    .line 52
    .end local v6    # "remainingMs":I
    .end local v7    # "response":Ljava/net/DatagramPacket;
    .end local v8    # "<unused var>":Ljava/net/SocketTimeoutException;
    :cond_3
    :try_start_5
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->resetSocket()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 53
    monitor-exit p0

    return-object v1

    .line 29
    .end local v0    # "command":Ljava/lang/String;
    .end local v2    # "request":[B
    .end local v3    # "buffer":[B
    .end local v4    # "deadline":J
    .end local p1    # "address":J
    .end local p3    # "count":I
    :goto_1
    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw p1
.end method

.method public final declared-synchronized readBatch(Ljava/util/List;J)Ljava/util/Map;
    .locals 19
    .param p1, "requests"    # Ljava/util/List;
    .param p2, "timeoutMs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;>;J)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    monitor-enter p0

    :try_start_0
    const-string v0, "requests"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v3, v0

    .line 64
    .local v3, "expected":Ljava/util/LinkedHashMap;
    move-object v0, v2

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 233
    .local v4, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v8, 0x1

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v9, v6

    check-cast v9, Lkotlin/Pair;

    const/4 v10, 0x0

    .line 64
    .local v10, "$i$a$-forEach-RetroArchMemoryClient$readBatch$1":I
    invoke-virtual {v9}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    .local v11, "address":J
    invoke-virtual {v9}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    .line 65
    .local v9, "count":I
    if-gt v8, v9, :cond_0

    const/16 v13, 0x4001

    if-ge v9, v13, :cond_0

    move v7, v8

    goto :goto_1

    :cond_0
    const/4 v7, 0x0

    :goto_1
    if-eqz v7, :cond_1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    move-object v8, v3

    check-cast v8, Ljava/util/Map;

    const-wide v13, 0xffffffffL

    and-long/2addr v13, v11

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-interface {v8, v13, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .end local p0    # "this":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    :cond_1
    nop

    .line 233
    .end local v9    # "count":I
    .end local v10    # "$i$a$-forEach-RetroArchMemoryClient$readBatch$1":I
    .end local v11    # "address":J
    nop

    .end local v6    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 234
    :cond_2
    nop

    .line 67
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$forEach":I
    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 72
    :cond_3
    :try_start_1
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->discardQueuedPackets()V

    .line 78
    const/4 v0, 0x0

    .local v0, "packet":Ljava/lang/Object;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object v0, v4

    .line 79
    move-object v4, v3

    check-cast v4, Ljava/util/Map;

    .local v4, "$this$forEach$iv":Ljava/util/Map;
    const/4 v5, 0x0

    .line 235
    .local v5, "$i$f$forEach":I
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object v9, v0

    .end local v0    # "packet":Ljava/lang/Object;
    .local v9, "packet":Ljava/lang/Object;
    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .local v0, "element$iv":Ljava/util/Map$Entry;
    const/4 v10, 0x0

    .line 79
    .local v10, "$i$a$-forEach-RetroArchMemoryClient$readBatch$2":I
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    .restart local v11    # "address":J
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    .line 80
    .local v13, "count":I
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->addressSpace:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->getReadCommand$app_debug()Ljava/lang/String;

    move-result-object v14

    const/16 v15, 0x10

    invoke-static {v15}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v15

    invoke-static {v11, v12, v15}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v15

    const-string v7, "toString(...)"

    invoke-static {v15, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v14, " "

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v14, " "

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v14, "\n"

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 81
    .local v7, "command":Ljava/lang/String;
    move-object v14, v9

    check-cast v14, Ljava/lang/CharSequence;

    invoke-interface {v14}, Ljava/lang/CharSequence;->length()I

    move-result v14

    if-lez v14, :cond_4

    move v14, v8

    goto :goto_3

    :cond_4
    const/4 v14, 0x0

    :goto_3
    if-eqz v14, :cond_5

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->length()I

    move-result v14

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v15

    add-int/2addr v14, v15

    const/16 v15, 0x7d0

    if-le v14, v15, :cond_5

    .line 82
    move-object v14, v9

    check-cast v14, Ljava/lang/CharSequence;

    invoke-direct {v1, v14}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->sendCommands(Ljava/lang/CharSequence;)V

    .line 83
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move-object v9, v14

    .line 85
    :cond_5
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    .end local v7    # "command":Ljava/lang/String;
    nop

    .line 235
    .end local v10    # "$i$a$-forEach-RetroArchMemoryClient$readBatch$2":I
    .end local v11    # "address":J
    .end local v13    # "count":I
    nop

    .end local v0    # "element$iv":Ljava/util/Map$Entry;
    goto/16 :goto_2

    .line 236
    :cond_6
    nop

    .line 87
    .end local v4    # "$this$forEach$iv":Ljava/util/Map;
    .end local v5    # "$i$f$forEach":I
    move-object v0, v9

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_7

    move v7, v8

    goto :goto_4

    :cond_7
    const/4 v7, 0x0

    :goto_4
    if-eqz v7, :cond_8

    move-object v0, v9

    check-cast v0, Ljava/lang/CharSequence;

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->sendCommands(Ljava/lang/CharSequence;)V

    .line 89
    :cond_8
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v4, v0

    .line 90
    .local v4, "results":Ljava/util/LinkedHashMap;
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    move-object v5, v0

    .line 91
    .local v5, "completed":Ljava/util/HashSet;
    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const-string v6, "<get-values>(...)"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->maxOrNull(Ljava/lang/Iterable;)Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    :cond_9
    move v6, v8

    .line 92
    .local v6, "maxCount":I
    mul-int/lit8 v0, v6, 0x3

    add-int/lit8 v0, v0, 0x40

    const/16 v7, 0x1000

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const v7, 0xffe3

    invoke-static {v0, v7}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v0

    new-array v0, v0, [B

    move-object v7, v0

    .line 93
    .local v7, "buffer":[B
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    const-wide/32 v12, 0xf4240

    mul-long v14, p2, v12

    add-long/2addr v10, v14

    .line 94
    .local v10, "deadline":J
    :goto_5
    invoke-virtual {v5}, Ljava/util/HashSet;->size()I

    move-result v0

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->size()I

    move-result v8

    if-ge v0, v8, :cond_c

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v14

    cmp-long v0, v14, v10

    if-gez v0, :cond_c

    .line 95
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v14

    sub-long v14, v10, v14

    div-long/2addr v14, v12

    const-wide/16 v12, 0x1

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    long-to-int v8, v12

    .line 96
    .local v8, "remainingMs":I
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->socket:Ljava/net/DatagramSocket;

    invoke-virtual {v0, v8}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    .line 97
    new-instance v0, Ljava/net/DatagramPacket;

    array-length v12, v7

    invoke-direct {v0, v7, v12}, Ljava/net/DatagramPacket;-><init>([BI)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v12, v0

    .line 98
    .local v12, "response":Ljava/net/DatagramPacket;
    nop

    .line 99
    :try_start_2
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->socket:Ljava/net/DatagramSocket;

    invoke-virtual {v0, v12}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V
    :try_end_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 103
    :try_start_3
    invoke-virtual {v12}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v0

    const-string v13, "getData(...)"

    invoke-static {v0, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/net/DatagramPacket;->getLength()I

    move-result v13

    move-object v14, v3

    check-cast v14, Ljava/util/Map;

    invoke-direct {v1, v0, v13, v14}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->parseReadResponse([BILjava/util/Map;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;

    move-result-object v0

    if-nez v0, :cond_a

    const-wide/32 v12, 0xf4240

    goto :goto_5

    .line 104
    .local v0, "parsed":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;
    :cond_a
    move-object v13, v5

    check-cast v13, Ljava/util/Collection;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->getAddress()J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v13, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 105
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->getBytes()[B

    move-result-object v13

    if-eqz v13, :cond_b

    .line 237
    .local v13, "it":[B
    const/4 v14, 0x0

    .line 105
    .local v14, "$i$a$-let-RetroArchMemoryClient$readBatch$3":I
    move-object v15, v4

    check-cast v15, Ljava/util/Map;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->getAddress()J

    move-result-wide v16

    move-object/from16 v18, v0

    .end local v0    # "parsed":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;
    .local v18, "parsed":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v15, v0, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/32 v12, 0xf4240

    .end local v13    # "it":[B
    .end local v14    # "$i$a$-let-RetroArchMemoryClient$readBatch$3":I
    goto :goto_5

    .end local v18    # "parsed":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;
    .restart local v0    # "parsed":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;
    :cond_b
    move-object/from16 v18, v0

    .end local v0    # "parsed":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;
    .restart local v18    # "parsed":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;
    const-wide/32 v12, 0xf4240

    .end local v8    # "remainingMs":I
    .end local v12    # "response":Ljava/net/DatagramPacket;
    .end local v18    # "parsed":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;
    goto :goto_5

    .line 100
    .restart local v8    # "remainingMs":I
    .restart local v12    # "response":Ljava/net/DatagramPacket;
    :catch_0
    move-exception v0

    .line 101
    .local v0, "<unused var>":Ljava/net/SocketTimeoutException;
    nop

    .line 107
    .end local v0    # "<unused var>":Ljava/net/SocketTimeoutException;
    .end local v8    # "remainingMs":I
    .end local v12    # "response":Ljava/net/DatagramPacket;
    :cond_c
    invoke-virtual {v5}, Ljava/util/HashSet;->size()I

    move-result v0

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->size()I

    move-result v8

    if-ge v0, v8, :cond_d

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->resetSocket()V

    .line 108
    :cond_d
    move-object v0, v4

    check-cast v0, Ljava/util/Map;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    .line 62
    .end local v3    # "expected":Ljava/util/LinkedHashMap;
    .end local v4    # "results":Ljava/util/LinkedHashMap;
    .end local v5    # "completed":Ljava/util/HashSet;
    .end local v6    # "maxCount":I
    .end local v7    # "buffer":[B
    .end local v9    # "packet":Ljava/lang/Object;
    .end local v10    # "deadline":J
    .end local p1    # "requests":Ljava/util/List;
    .end local p2    # "timeoutMs":J
    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method public final declared-synchronized write(J[B)Z
    .locals 12
    .param p1, "address"    # J
    .param p3, "bytes"    # [B

    monitor-enter p0

    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->written(Ljava/lang/Object;J[B)V

    :try_start_0
    const-string v0, "bytes"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 189
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->addressSpace:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->SYSTEM_MEMORY:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    monitor-exit p0

    return v2

    .line 190
    :cond_0
    :try_start_1
    array-length v0, p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    :goto_0
    if-eqz v0, :cond_2

    monitor-exit p0

    return v1

    .line 191
    :cond_2
    :try_start_2
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->discardQueuedPackets()V

    .line 192
    const-string v0, " "

    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    new-instance v9, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$$ExternalSyntheticLambda0;

    invoke-direct {v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$$ExternalSyntheticLambda0;-><init>()V

    const/16 v10, 0x1e

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, p3

    invoke-static/range {v3 .. v11}, Lkotlin/collections/ArraysKt;->joinToString$default([BLjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 193
    .local v0, "values":Ljava/lang/String;
    const/16 v3, 0x10

    invoke-static {v3}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v3

    invoke-static {p1, p2, v3}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v3

    const-string v4, "toString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "WRITE_CORE_MEMORY "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 194
    .local v3, "command":Ljava/lang/String;
    sget-object v4, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    const-string v5, "getBytes(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 195
    .local v4, "request":[B
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->socket:Ljava/net/DatagramSocket;

    new-instance v6, Ljava/net/DatagramPacket;

    array-length v7, v4

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->host:Ljava/net/InetAddress;

    iget v9, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->port:I

    invoke-direct {v6, v4, v7, v8, v9}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {v5, v6}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    .line 196
    const/16 v5, 0x100

    new-array v5, v5, [B

    .line 197
    .local v5, "buffer":[B
    new-instance v6, Ljava/net/DatagramPacket;

    array-length v7, v5

    invoke-direct {v6, v5, v7}, Ljava/net/DatagramPacket;-><init>([BI)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 198
    .local v6, "response":Ljava/net/DatagramPacket;
    nop

    .line 199
    :try_start_3
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->socket:Ljava/net/DatagramSocket;

    const/16 v8, 0x2ee

    invoke-virtual {v7, v8}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    .line 200
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->socket:Ljava/net/DatagramSocket;

    invoke-virtual {v7, v6}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    .line 201
    invoke-virtual {v6}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v7

    const-string v8, "getData(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/net/DatagramPacket;->getLength()I

    move-result v8

    sget-object v9, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    new-instance v10, Ljava/lang/String;

    invoke-direct {v10, v7, v2, v8, v9}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 202
    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    new-instance v8, Lkotlin/text/Regex;

    const-string v9, "\\s+"

    invoke-direct {v8, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7, v2}, Lkotlin/text/Regex;->split(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object v7

    .line 201
    nop

    .line 203
    .local v7, "fields":Ljava/util/List;
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v8

    const-string v9, "WRITE_CORE_MEMORY"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->lastOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-eqz v8, :cond_5

    invoke-static {v8}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    array-length v9, p3

    if-nez v8, :cond_4

    :cond_3
    goto :goto_1

    :cond_4
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8
    :try_end_3
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-ne v8, v9, :cond_3

    move v8, v1

    goto :goto_2

    :goto_1
    move v8, v2

    goto :goto_2

    .end local p0    # "this":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    :cond_5
    move v8, v2

    :goto_2
    if-eqz v8, :cond_6

    move v2, v1

    goto :goto_3

    .line 204
    .end local v7    # "fields":Ljava/util/List;
    :catch_0
    move-exception v1

    .line 205
    .local v1, "<unused var>":Ljava/net/SocketTimeoutException;
    :try_start_4
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->resetSocket()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 206
    nop

    .line 198
    .end local v1    # "<unused var>":Ljava/net/SocketTimeoutException;
    :cond_6
    :goto_3
    monitor-exit p0

    return v2

    .line 188
    .end local v0    # "values":Ljava/lang/String;
    .end local v3    # "command":Ljava/lang/String;
    .end local v4    # "request":[B
    .end local v5    # "buffer":[B
    .end local v6    # "response":Ljava/net/DatagramPacket;
    .end local p1    # "address":J
    .end local p3    # "bytes":[B
    :catchall_0
    move-exception p1

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1
.end method
