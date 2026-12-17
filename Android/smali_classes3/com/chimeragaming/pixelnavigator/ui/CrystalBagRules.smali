.class public final Lcom/chimeragaming/pixelnavigator/ui/CrystalBagRules;
.super Ljava/lang/Object;
.source "CrystalBagRules.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bagTop(I)I
    .locals 0

    .line 13
    mul-int/lit8 p0, p0, 0x10

    rsub-int/lit8 p0, p0, 0x58

    return p0
.end method

.method public static options(III)[Ljava/lang/String;
    .locals 9

    .line 7
    and-int/lit16 v0, p1, 0x80

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    and-int/lit8 p1, p1, 0x40

    if-nez p1, :cond_1

    move p1, v1

    goto :goto_1

    :cond_1
    move p1, v2

    :goto_1
    const/4 v3, 0x4

    shr-int/2addr p2, v3

    if-eqz p2, :cond_2

    move p2, v1

    goto :goto_2

    :cond_2
    move p2, v2

    .line 8
    :goto_2
    const-string v4, "GIVE"

    const-string v5, "USE"

    const/4 v6, 0x3

    const-string v7, "QUIT"

    const/4 v8, 0x2

    if-ne p0, v6, :cond_4

    if-eqz v0, :cond_3

    new-array p0, v8, [Ljava/lang/String;

    aput-object v5, p0, v2

    aput-object v7, p0, v1

    goto :goto_3

    :cond_3
    new-array p0, v6, [Ljava/lang/String;

    aput-object v5, p0, v2

    aput-object v4, p0, v1

    aput-object v7, p0, v8

    :goto_3
    return-object p0

    .line 9
    :cond_4
    const-string p0, "SEL"

    if-eqz v0, :cond_6

    if-eqz p1, :cond_5

    new-array p1, v6, [Ljava/lang/String;

    aput-object v5, p1, v2

    aput-object p0, p1, v1

    aput-object v7, p1, v8

    goto :goto_4

    :cond_5
    new-array p1, v8, [Ljava/lang/String;

    aput-object v5, p1, v2

    aput-object v7, p1, v1

    :goto_4
    return-object p1

    .line 10
    :cond_6
    const-string v0, "TOSS"

    if-eqz p2, :cond_8

    if-eqz p1, :cond_7

    const/4 p1, 0x5

    new-array p1, p1, [Ljava/lang/String;

    aput-object v5, p1, v2

    aput-object v4, p1, v1

    aput-object v0, p1, v8

    aput-object p0, p1, v6

    aput-object v7, p1, v3

    goto :goto_5

    :cond_7
    new-array p1, v3, [Ljava/lang/String;

    aput-object v5, p1, v2

    aput-object v4, p1, v1

    aput-object v0, p1, v8

    aput-object v7, p1, v6

    :goto_5
    return-object p1

    .line 11
    :cond_8
    if-eqz p1, :cond_9

    new-array p1, v3, [Ljava/lang/String;

    aput-object v4, p1, v2

    aput-object v0, p1, v1

    aput-object p0, p1, v8

    aput-object v7, p1, v6

    goto :goto_6

    :cond_9
    new-array p1, v6, [Ljava/lang/String;

    aput-object v4, p1, v2

    aput-object v0, p1, v1

    aput-object v7, p1, v8

    :goto_6
    return-object p1
.end method

.method static partyTop(I)I
    .locals 0

    .line 14
    mul-int/lit8 p0, p0, 0x10

    rsub-int p0, p0, 0x80

    return p0
.end method
