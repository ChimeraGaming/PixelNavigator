.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;
.super Ljava/lang/Object;
.source "TreJohtoGameInput.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;
    }
.end annotation


# static fields
.field public static final A:I = 0x1

.field public static final B:I = 0x2

.field private static final CODE:[I

.field public static final DOWN:I = 0x80

.field private static final GAME_CODE:[B

.field private static final HOOK:I = 0x203ff01

.field public static final L:I = 0x200

.field public static final LEFT:I = 0x20

.field private static final MAILBOX:J = 0x203ff40L

.field private static final MAIN:J = 0x30032e0L

.field private static final MASTER_BALL:[B

.field public static final R:I = 0x100

.field private static final RARE_CANDY:[B

.field public static final RIGHT:I = 0x10

.field private static final SCRATCH:J = 0x203ff00L

.field public static final SELECT:I = 0x4

.field public static final START:I = 0x8

.field public static final UP:I = 0x40


# instance fields
.field private closed:Z

.field private hookedCallback:J

.field private lastConsumedFrame:J

.field private final memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;

.field private originalCallback:I

.field private originalScratch:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 33
    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->GAME_CODE:[B

    .line 34
    const/16 v0, 0x10

    new-array v1, v0, [B

    fill-array-data v1, :array_1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->MASTER_BALL:[B

    .line 39
    new-array v0, v0, [B

    fill-array-data v0, :array_2

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->RARE_CANDY:[B

    .line 44
    const/16 v0, 0x14

    new-array v0, v0, [I

    fill-array-data v0, :array_3

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->CODE:[I

    return-void

    :array_0
    .array-data 1
        0x42t
        0x50t
        0x45t
        0x45t
    .end array-data

    :array_1
    .array-data 1
        -0x39t
        -0x2bt
        -0x19t
        -0x18t
        -0x27t
        -0x1at
        0x0t
        -0x44t
        -0x2bt
        -0x20t
        -0x20t
        -0x1t
        0x0t
        0x0t
        0x4t
        0x0t
    .end array-data

    :array_2
    .array-data 1
        -0x34t
        -0x2bt
        -0x1at
        -0x27t
        0x0t
        -0x43t
        -0x2bt
        -0x1et
        -0x28t
        -0x13t
        -0x1t
        0x0t
        0x0t
        0x0t
        0x65t
        0x0t
    .end array-data

    :array_3
    .array-data 4
        0xb4ff
        0x4809
        0x8801
        0x2900
        0xd009
        0x4a08
        0x8813
        0x430b
        0x8013
        0x4a07
        0x8813
        0x430b
        0x8013
        0x2100
        0x8001
        0x4b05
        0x469c
        0xbcff
        0x4760
        0x46c0
    .end array-data
.end method

.method public constructor <init>()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 59
    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 60
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "read"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 61
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-class v3, [B

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "write"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 62
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "close"

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    .line 63
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/util/List;

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "readBatch"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 64
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v8

    .line 65
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;

    move-object v3, v0

    move-object v4, p0

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;

    .line 84
    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;)V
    .locals 1

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    if-eqz p1, :cond_0

    .line 88
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;

    .line 89
    return-void

    .line 87
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Memory is required."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static cartridgePointer(I)Z
    .locals 6

    .line 123
    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    .line 124
    const-wide/16 v2, 0x1

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-eqz p0, :cond_0

    const-wide/32 v2, 0x8000001

    cmp-long p0, v0, v2

    if-ltz p0, :cond_0

    const-wide/32 v2, 0xa000000

    cmp-long p0, v0, v2

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static code(I)[B
    .locals 5

    .line 146
    const/16 v0, 0x38

    new-array v0, v0, [B

    .line 147
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->CODE:[I

    array-length v3, v3

    if-ge v2, v3, :cond_0

    .line 148
    mul-int/lit8 v3, v2, 0x2

    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->CODE:[I

    aget v4, v4, v2

    int-to-byte v4, v4

    aput-byte v4, v0, v3

    .line 149
    add-int/lit8 v3, v3, 0x1

    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->CODE:[I

    aget v4, v4, v2

    shr-int/lit8 v4, v4, 0x8

    int-to-byte v4, v4

    aput-byte v4, v0, v3

    .line 147
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 151
    :cond_0
    const v2, 0x203ff40

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word(I)[B

    move-result-object v2

    const/16 v3, 0x28

    const/4 v4, 0x4

    invoke-static {v2, v1, v0, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 152
    const v2, 0x300330e

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word(I)[B

    move-result-object v2

    const/16 v3, 0x2c

    invoke-static {v2, v1, v0, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 153
    const v2, 0x3003310

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word(I)[B

    move-result-object v2

    const/16 v3, 0x30

    invoke-static {v2, v1, v0, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 154
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word(I)[B

    move-result-object p0

    const/16 v2, 0x34

    invoke-static {p0, v1, v0, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 155
    return-object v0
.end method

.method private consumed(I)Z
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 195
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->half(I)[B

    move-result-object p1

    const-wide/32 v1, 0x203ff40

    invoke-interface {v0, v1, v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;->write(J[B)V

    .line 196
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    const-wide/32 v5, 0x17d78400

    add-long/2addr v3, v5

    .line 197
    :goto_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    cmp-long p1, v5, v3

    const/4 v0, 0x0

    if-gez p1, :cond_2

    .line 198
    iget-wide v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->hookedCallback:J

    const/4 p1, 0x3

    new-array p1, p1, [J

    aput-wide v1, p1, v0

    const/4 v7, 0x1

    const-wide/32 v8, 0x3003300

    aput-wide v8, p1, v7

    const/4 v10, 0x2

    aput-wide v5, p1, v10

    const/4 v5, 0x4

    filled-new-array {v10, v5, v5}, [I

    move-result-object v5

    invoke-direct {p0, p1, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->snapshot([J[I)Ljava/util/Map;

    move-result-object p1

    .line 201
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->half([B)I

    move-result v5

    if-nez v5, :cond_0

    .line 202
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word([B)I

    move-result p1

    int-to-long v0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->lastConsumedFrame:J

    .line 203
    return v7

    .line 205
    :cond_0
    iget-wide v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->hookedCallback:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word([B)I

    move-result p1

    const v5, 0x203ff01

    if-eq p1, v5, :cond_1

    return v0

    .line 206
    :cond_1
    const-wide/16 v5, 0x2

    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    .line 207
    goto :goto_0

    .line 208
    :cond_2
    return v0
.end method

.method private static half([B)I
    .locals 2

    .line 115
    const/4 v0, 0x0

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static half(I)[B
    .locals 3

    .line 119
    int-to-byte v0, p0

    shr-int/lit8 p0, p0, 0x8

    int-to-byte p0, p0

    const/4 v1, 0x2

    new-array v1, v1, [B

    const/4 v2, 0x0

    aput-byte v0, v1, v2

    const/4 v0, 0x1

    aput-byte p0, v1, v0

    return-object v1
.end method

.method private install()V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 159
    const/4 v0, 0x6

    new-array v1, v0, [J

    fill-array-data v1, :array_0

    .line 161
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    .line 162
    invoke-direct {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->snapshot([J[I)Ljava/util/Map;

    move-result-object v0

    .line 163
    const-wide/32 v1, 0x80000ac

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->GAME_CODE:[B

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 164
    const-wide/32 v1, 0x80001c4

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word([B)I

    move-result v1

    const v2, 0x8c834f0

    if-ne v1, v2, :cond_9

    .line 165
    const-wide/32 v1, 0x8c835a0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->MASTER_BALL:[B

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 166
    const-wide/32 v1, 0x8c8464c

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->RARE_CANDY:[B

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 168
    const-wide/32 v1, 0x30032e0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 169
    const/4 v4, 0x0

    const/4 v5, 0x4

    invoke-static {v3, v4, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word([B)I

    move-result v6

    .line 170
    const/16 v7, 0x8

    invoke-static {v3, v5, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word([B)I

    move-result v8

    .line 171
    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->cartridgePointer(I)Z

    move-result v9

    if-eqz v9, :cond_0

    move v9, v4

    goto :goto_0

    :cond_0
    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->cartridgePointer(I)Z

    move-result v9

    if-eqz v9, :cond_1

    move v9, v5

    goto :goto_0

    :cond_1
    const/4 v9, -0x1

    .line 172
    :goto_0
    if-ltz v9, :cond_8

    .line 173
    int-to-long v10, v9

    add-long/2addr v10, v1

    .line 174
    if-nez v9, :cond_2

    goto :goto_1

    :cond_2
    move v6, v8

    .line 175
    :goto_1
    const-wide/32 v8, 0x203ff00

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v0, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 176
    array-length v12, v0

    :goto_2
    if-ge v4, v12, :cond_4

    aget-byte v13, v0, v4

    if-nez v13, :cond_3

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 177
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Game input scratch memory is in use."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 178
    :cond_4
    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->code(I)[B

    move-result-object v4

    .line 179
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->originalScratch:[B

    .line 180
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;

    invoke-interface {v0, v8, v9, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;->write(J[B)V

    .line 181
    const/4 v0, 0x2

    new-array v0, v0, [J

    fill-array-data v0, :array_2

    array-length v12, v4

    filled-new-array {v7, v12}, [I

    move-result-object v7

    invoke-direct {p0, v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->snapshot([J[I)Ljava/util/Map;

    move-result-object v0

    .line 183
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    invoke-static {v7, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 185
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v3, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 187
    iput-wide v10, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->hookedCallback:J

    .line 188
    iput v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->originalCallback:I

    .line 189
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;

    const v1, 0x203ff01

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word(I)[B

    move-result-object v2

    invoke-interface {v0, v10, v11, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;->write(J[B)V

    .line 190
    invoke-direct {p0, v10, v11, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->read(JI)[B

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word([B)I

    move-result v0

    if-ne v0, v1, :cond_5

    .line 192
    return-void

    .line 191
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Game input hook did not start."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 186
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Game callback changed before input."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 184
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Game input hook did not load."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 172
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Game input callback is unavailable."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 167
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This TRE cartridge layout is unavailable."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :array_0
    .array-data 8
        0x80000ac
        0x80001c4
        0x8c835a0
        0x8c8464c
        0x30032e0
        0x203ff00
    .end array-data

    :array_1
    .array-data 4
        0x4
        0x4
        0x10
        0x10
        0x8
        0x80
    .end array-data

    :array_2
    .array-data 8
        0x30032e0
        0x203ff00
    .end array-data
.end method

.method private read(JI)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 92
    nop

    .line 93
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_2

    .line 95
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;

    invoke-interface {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;->read(JI)[B

    move-result-object v0

    .line 96
    if-eqz v0, :cond_0

    array-length v2, v0

    if-ne v2, p3, :cond_0

    return-object v0

    .line 97
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Game input read was incomplete."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 98
    :catch_0
    move-exception v0

    :goto_1
    nop

    .line 99
    const/4 v2, 0x2

    if-ge v1, v2, :cond_1

    const-wide/16 v2, 0x2

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 93
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 101
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Game input read failed."

    invoke-direct {p1, p2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private readyForNextFrame()Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 212
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0x11e1a300

    add-long/2addr v0, v2

    .line 213
    :goto_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    cmp-long v2, v2, v0

    const/4 v3, 0x0

    if-gez v2, :cond_2

    .line 214
    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->hookedCallback:J

    const/4 v2, 0x2

    new-array v2, v2, [J

    const-wide/32 v6, 0x3003300

    aput-wide v6, v2, v3

    const/4 v8, 0x1

    aput-wide v4, v2, v8

    const/4 v4, 0x4

    filled-new-array {v4, v4}, [I

    move-result-object v4

    invoke-direct {p0, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->snapshot([J[I)Ljava/util/Map;

    move-result-object v2

    .line 216
    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->hookedCallback:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word([B)I

    move-result v4

    const v5, 0x203ff01

    if-eq v4, v5, :cond_0

    return v3

    .line 217
    :cond_0
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word([B)I

    move-result v2

    int-to-long v2, v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    .line 218
    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->lastConsumedFrame:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1

    return v8

    .line 219
    :cond_1
    const-wide/16 v2, 0x2

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 220
    goto :goto_0

    .line 221
    :cond_2
    return v3
.end method

.method private restore()V
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 225
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->originalScratch:[B

    if-nez v0, :cond_0

    return-void

    .line 226
    :cond_0
    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->hookedCallback:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_1

    const/4 v6, 0x1

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    .line 227
    :goto_0
    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->hookedCallback:J

    cmp-long v0, v7, v4

    const/4 v7, 0x2

    const/4 v8, 0x3

    const/4 v9, 0x0

    const-wide/16 v10, 0x2

    const/4 v12, 0x4

    if-eqz v0, :cond_7

    .line 228
    iget-wide v13, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->hookedCallback:J

    invoke-direct {v1, v13, v14, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->read(JI)[B

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word([B)I

    move-result v0

    .line 229
    const v13, 0x203ff01

    if-ne v0, v13, :cond_7

    .line 230
    nop

    .line 231
    move-object v15, v9

    const/4 v14, 0x0

    :goto_1
    if-ge v14, v8, :cond_5

    .line 232
    :try_start_0
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;

    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->hookedCallback:J

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->originalCallback:I

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word(I)[B

    move-result-object v4

    invoke-interface {v0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;->write(J[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 233
    goto :goto_2

    :catch_0
    move-exception v0

    move-object v15, v0

    .line 234
    :goto_2
    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->hookedCallback:J

    invoke-direct {v1, v2, v3, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->read(JI)[B

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word([B)I

    move-result v0

    .line 235
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->originalCallback:I

    if-ne v0, v2, :cond_2

    goto :goto_3

    .line 236
    :cond_2
    if-eq v0, v13, :cond_3

    goto :goto_3

    .line 237
    :cond_3
    if-ge v14, v7, :cond_4

    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V

    .line 231
    :cond_4
    add-int/lit8 v14, v14, 0x1

    const-wide/16 v4, 0x0

    goto :goto_1

    .line 239
    :cond_5
    :goto_3
    if-eq v0, v13, :cond_6

    goto :goto_4

    .line 240
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Game input callback did not restore."

    invoke-direct {v0, v2, v15}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 245
    :cond_7
    :goto_4
    if-eqz v6, :cond_b

    .line 246
    const-wide/32 v2, 0x3003300

    invoke-direct {v1, v2, v3, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->read(JI)[B

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word([B)I

    move-result v0

    int-to-long v4, v0

    const-wide v13, 0xffffffffL

    and-long/2addr v4, v13

    .line 247
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v16

    const-wide/32 v18, 0x11e1a300

    add-long v16, v16, v18

    .line 248
    nop

    .line 249
    :goto_5
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v18

    cmp-long v0, v18, v16

    if-gez v0, :cond_9

    .line 250
    invoke-direct {v1, v2, v3, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->read(JI)[B

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->word([B)I

    move-result v0

    int-to-long v2, v0

    and-long/2addr v2, v13

    .line 251
    sub-long/2addr v2, v4

    and-long/2addr v2, v13

    cmp-long v0, v2, v10

    if-ltz v0, :cond_8

    .line 252
    nop

    .line 253
    const/4 v0, 0x1

    goto :goto_6

    .line 255
    :cond_8
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V

    .line 256
    const-wide/32 v2, 0x3003300

    goto :goto_5

    .line 249
    :cond_9
    const/4 v0, 0x0

    .line 257
    :goto_6
    if-eqz v0, :cond_a

    goto :goto_7

    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Waiting for game frames before input cleanup."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 259
    :cond_b
    :goto_7
    nop

    .line 260
    nop

    .line 261
    const/4 v2, 0x0

    :goto_8
    if-ge v2, v8, :cond_e

    .line 262
    const-wide/32 v3, 0x203ff00

    :try_start_1
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->originalScratch:[B

    invoke-interface {v0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;->write(J[B)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_9

    .line 263
    :catch_1
    move-exception v0

    :goto_9
    nop

    .line 264
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->originalScratch:[B

    array-length v0, v0

    invoke-direct {v1, v3, v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->read(JI)[B

    move-result-object v0

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->originalScratch:[B

    invoke-static {v0, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 265
    nop

    .line 266
    const/4 v2, 0x1

    goto :goto_a

    .line 268
    :cond_c
    if-ge v2, v7, :cond_d

    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V

    .line 261
    :cond_d
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_e
    const/4 v2, 0x0

    .line 270
    :goto_a
    if-eqz v2, :cond_f

    .line 272
    iput-object v9, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->originalScratch:[B

    .line 273
    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->hookedCallback:J

    .line 274
    return-void

    .line 271
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Game input scratch memory did not restore."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private snapshot([J[I)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([J[I)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 128
    nop

    .line 129
    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_6

    .line 131
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;

    invoke-interface {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;->readBatch([J[I)Ljava/util/Map;

    move-result-object v0

    .line 132
    if-eqz v0, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    move v3, v1

    .line 133
    :goto_1
    if-eqz v3, :cond_3

    move v4, v1

    :goto_2
    array-length v5, p1

    if-ge v4, v5, :cond_3

    .line 134
    aget-wide v5, p1, v4

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    .line 135
    if-eqz v5, :cond_2

    array-length v5, v5

    aget v6, p2, v4

    if-eq v5, v6, :cond_1

    goto :goto_3

    .line 133
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 135
    :cond_2
    :goto_3
    move v3, v1

    .line 137
    :cond_3
    if-eqz v3, :cond_4

    return-object v0

    .line 138
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v3, "Game input snapshot was incomplete."

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    .line 139
    :catch_0
    move-exception v0

    :goto_4
    nop

    .line 140
    const/4 v3, 0x2

    if-ge v2, v3, :cond_5

    const-wide/16 v3, 0x2

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 129
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 142
    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Game input snapshot failed."

    invoke-direct {p1, p2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static word([B)I
    .locals 2

    .line 105
    const/4 v0, 0x0

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    const/4 v1, 0x3

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static word(I)[B
    .locals 5

    .line 110
    int-to-byte v0, p0

    shr-int/lit8 v1, p0, 0x8

    int-to-byte v1, v1

    shr-int/lit8 v2, p0, 0x10

    int-to-byte v2, v2

    shr-int/lit8 p0, p0, 0x18

    int-to-byte p0, p0

    const/4 v3, 0x4

    new-array v3, v3, [B

    const/4 v4, 0x0

    aput-byte v0, v3, v4

    const/4 v0, 0x1

    aput-byte v1, v3, v0

    const/4 v0, 0x2

    aput-byte v2, v3, v0

    const/4 v0, 0x3

    aput-byte p0, v3, v0

    return-object v3
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 314
    :try_start_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    .line 315
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->restore()V

    .line 316
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;

    invoke-interface {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput$Memory;->close()V

    .line 317
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->closed:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 318
    monitor-exit p0

    return-void

    .line 313
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized press(I)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 278
    :try_start_0
    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->pressSequence([I)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    .line 278
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public varargs declared-synchronized pressSequence([I)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 283
    :try_start_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->closed:Z

    if-nez v0, :cond_8

    .line 284
    if-eqz p1, :cond_7

    array-length v0, p1

    if-eqz v0, :cond_7

    array-length v0, p1

    const/16 v1, 0x10

    if-gt v0, v1, :cond_7

    .line 286
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    if-ge v2, v0, :cond_1

    aget v4, p1, v2

    .line 287
    if-lt v4, v3, :cond_0

    const/16 v5, 0x200

    if-gt v4, v5, :cond_0

    invoke-static {v4}, Ljava/lang/Integer;->bitCount(I)I

    move-result v4

    if-ne v4, v3, :cond_0

    .line 286
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 288
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Each input must be one GBA button."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 290
    :cond_1
    nop

    .line 291
    nop

    .line 293
    :try_start_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->install()V

    .line 294
    move v0, v1

    :goto_1
    array-length v2, p1

    if-ge v0, v2, :cond_5

    .line 295
    if-lez v0, :cond_2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->readyForNextFrame()Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_2
    aget v2, p1, v0

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->consumed(I)Z

    move-result v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_4

    .line 296
    :cond_3
    nop

    .line 297
    goto :goto_2

    .line 294
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_5
    move v1, v3

    .line 303
    :goto_2
    :try_start_2
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->restore()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 307
    const/4 p1, 0x0

    move v3, v1

    goto :goto_4

    .line 304
    :catch_0
    move-exception p1

    .line 305
    nop

    .line 306
    nop

    .line 308
    move v3, v1

    goto :goto_4

    .line 303
    :catchall_0
    move-exception p1

    :try_start_3
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->restore()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 307
    goto :goto_3

    .line 304
    :catch_1
    move-exception v0

    .line 305
    nop

    .line 306
    nop

    .line 308
    :goto_3
    :try_start_4
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 300
    :catch_2
    move-exception p1

    .line 301
    nop

    .line 303
    :try_start_5
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->restore()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 307
    goto :goto_4

    .line 304
    :catch_3
    move-exception v0

    .line 305
    :try_start_6
    invoke-virtual {p1, v0}, Ljava/lang/Exception;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 308
    nop

    .line 309
    :goto_4
    if-nez p1, :cond_6

    .line 310
    monitor-exit p0

    return v3

    .line 309
    :cond_6
    :try_start_7
    throw p1

    .line 285
    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "One to sixteen GBA buttons are required."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 283
    :cond_8
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Game input has closed."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 282
    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method
