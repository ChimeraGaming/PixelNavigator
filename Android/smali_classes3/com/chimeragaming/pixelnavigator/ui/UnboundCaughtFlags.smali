.class public final Lcom/chimeragaming/pixelnavigator/ui/UnboundCaughtFlags;
.super Ljava/lang/Object;
.source "UnboundCaughtFlags.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static half([B)I
    .locals 3

    .line 26
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    array-length v1, p0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr v0, p0

    :cond_0
    return v0
.end method

.method public static isCaught(Ljava/lang/Object;I)Z
    .locals 12

    .line 9
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-lt p1, v1, :cond_9

    const/16 v2, 0x415

    if-le p1, v2, :cond_0

    goto/16 :goto_3

    .line 11
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "read"

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 12
    const-wide/32 v3, 0x9a42306

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 13
    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundCaughtFlags;->half([B)I

    move-result v3

    const/16 v5, 0x176

    if-eq v3, v5, :cond_1

    return v0

    .line 14
    :cond_1
    int-to-long v5, p1

    const-wide/16 v7, 0x2

    mul-long/2addr v5, v7

    const-wide/32 v7, 0x9a41fea

    add-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p1, v3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 15
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundCaughtFlags;->half([B)I

    move-result p1

    .line 16
    if-lt p1, v1, :cond_8

    const/16 v3, 0x400

    if-le p1, v3, :cond_2

    goto/16 :goto_2

    .line 17
    :cond_2
    const-wide/32 v5, 0x3005008

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v5, 0x4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v3, v6}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 18
    if-eqz v3, :cond_7

    array-length v6, v3

    if-eq v6, v5, :cond_3

    goto :goto_1

    .line 19
    :cond_3
    aget-byte v5, v3, v0

    int-to-long v5, v5

    const-wide/16 v7, 0xff

    and-long/2addr v5, v7

    aget-byte v9, v3, v1

    int-to-long v9, v9

    and-long/2addr v9, v7

    const/16 v11, 0x8

    shl-long/2addr v9, v11

    or-long/2addr v5, v9

    aget-byte v4, v3, v4

    int-to-long v9, v4

    and-long/2addr v9, v7

    const/16 v4, 0x10

    shl-long/2addr v9, v4

    or-long v4, v5, v9

    const/4 v6, 0x3

    aget-byte v3, v3, v6

    int-to-long v9, v3

    and-long v6, v9, v7

    const/16 v3, 0x18

    shl-long/2addr v6, v3

    or-long v3, v4, v6

    .line 20
    const-wide/32 v5, 0x2000000

    cmp-long v5, v3, v5

    if-ltz v5, :cond_6

    const-wide/16 v5, 0xba0

    add-long/2addr v5, v3

    const-wide/32 v7, 0x2040000

    cmp-long v5, v5, v7

    if-lez v5, :cond_4

    goto :goto_0

    .line 21
    :cond_4
    sub-int/2addr p1, v1

    .line 22
    const-wide/16 v5, 0xb20

    add-long/2addr v3, v5

    div-int/lit8 v5, p1, 0x8

    int-to-long v5, v5

    add-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    .line 23
    if-eqz p0, :cond_5

    array-length v2, p0

    if-ne v2, v1, :cond_5

    aget-byte p0, p0, v0

    rem-int/2addr p1, v11
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    shl-int p1, v1, p1

    and-int/2addr p0, p1

    if-eqz p0, :cond_5

    move v0, v1

    :cond_5
    return v0

    .line 20
    :cond_6
    :goto_0
    return v0

    .line 18
    :cond_7
    :goto_1
    return v0

    .line 16
    :cond_8
    :goto_2
    return v0

    .line 24
    :catch_0
    move-exception p0

    return v0

    .line 9
    :cond_9
    :goto_3
    return v0
.end method
